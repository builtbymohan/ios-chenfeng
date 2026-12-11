#!/usr/bin/env python3
"""Print APFS container/volume identity from a raw container, a GPT disk
image, or a SHNGROOT userdata image (each window).

Pure Python, read-only. Used to fill the iPhone14,5 profile [root]
volume UUIDs from the actual IPSW disk images (BUILD-ATTEMPT.md
6.175) instead of copying another device's values, and to verify a
built userdata image's windows.

Usage:
  apfs-volume-info.py <image> [<image> ...]

For every APFS container found it prints the container UUID, block
size/count, and for each volume in the container superblock's
nx_fs_oid list: fs_index, volume name, volume UUID, role, and file /
directory counts. The volume superblock is resolved through the
container object map (omap B-tree), so the values are the live ones,
not a stale checkpoint copy.
"""

import struct
import sys
import uuid

BLOCK = 4096
APFS_GPT_TYPE = bytes.fromhex("ef57347c0000aa11aa1100306543ecac")


def u32(buf, off):
    return struct.unpack_from("<I", buf, off)[0]


def u64(buf, off):
    return struct.unpack_from("<Q", buf, off)[0]


class Container:
    def __init__(self, handle, base, label):
        self.handle = handle
        self.base = base
        self.label = label
        sb = self.block(0)
        if sb[0x20:0x24] != b"NXSB":
            raise ValueError(f"{label}: no NXSB at container start")
        self.block_size = u32(sb, 0x24)
        self.block_count = u64(sb, 0x28)
        self.uuid = str(uuid.UUID(bytes=sb[0x48:0x58])).upper()
        self.next_xid = u64(sb, 0x60)
        # nx_spaceman_oid 0x98, nx_omap_oid 0xa0, nx_reaper_oid 0xa8,
        # nx_test_type 0xb0, nx_max_file_systems 0xb4, nx_fs_oid[] 0xb8
        self.omap_oid = u64(sb, 0xA0)
        self.max_fs = u32(sb, 0xB4)
        self.fs_oids = []
        for i in range(min(self.max_fs, 100)):
            oid = u64(sb, 0xB8 + 8 * i)
            if oid:
                self.fs_oids.append(oid)

    def block(self, number):
        self.handle.seek(self.base + number * BLOCK)
        data = self.handle.read(BLOCK)
        if len(data) != BLOCK:
            raise ValueError(f"{self.label}: short read at block {number}")
        return data

    def omap_lookup(self, oid):
        """Resolve a virtual oid to its physical block via the container omap."""
        omap = self.block(self.omap_oid)
        tree_root = u64(omap, 0x30)
        return self._btree_search(tree_root, oid, self.next_xid - 1)

    def _btree_entries(self, node):
        """Yield (key_bytes, value_bytes) from an APFS B-tree node block."""
        flags, level, nkeys = struct.unpack_from("<HHI", node, 0x20)
        table_off, table_len = struct.unpack_from("<HH", node, 0x28)
        toc = 0x38 + table_off
        key_area = toc + table_len
        fixed = flags & 0x4  # BTNODE_FIXED_KV_SIZE
        # Root nodes carry a 40-byte btree_info after the value area.
        value_end = BLOCK - 40 if flags & 0x1 else BLOCK  # BTNODE_ROOT
        entries = []
        for i in range(nkeys):
            if fixed:
                koff, voff = struct.unpack_from("<HH", node, toc + 4 * i)
                klen = vlen = None
            else:
                koff, klen, voff, vlen = struct.unpack_from("<HHHH", node, toc + 8 * i)
            entries.append((koff, klen, voff, vlen))
        return level, entries, key_area, value_end

    def _btree_search(self, block_number, oid, max_xid):
        node = self.block(block_number)
        level, entries, key_area, value_end = self._btree_entries(node)
        best = None
        for koff, klen, voff, vlen in entries:
            key = node[key_area + koff:key_area + koff + 16]
            key_oid, key_xid = struct.unpack_from("<QQ", key)
            if key_oid != oid or key_xid > max_xid:
                continue
            if best is None or key_xid > best[0]:
                best = (key_xid, voff, vlen)
        if level > 0:
            # Internal node: values are child block numbers. Pick the
            # last entry whose key is <= (oid, max_xid); if none, the
            # first child. (Omap keys sort by oid then xid.)
            child = None
            for koff, klen, voff, vlen in entries:
                key = node[key_area + koff:key_area + koff + 16]
                key_oid, key_xid = struct.unpack_from("<QQ", key)
                if (key_oid, key_xid) <= (oid, max_xid):
                    child = u64(node, value_end - voff)
                elif child is None:
                    child = u64(node, value_end - voff)
                    break
                else:
                    break
            if child is None:
                raise ValueError(f"{self.label}: omap has no child for oid {oid:#x}")
            return self._btree_search(child, oid, max_xid)
        if best is None:
            raise ValueError(f"{self.label}: oid {oid:#x} not in container omap")
        _, voff, _ = best
        # omap_val: u32 flags, u32 size, i64 paddr
        flags, size, paddr = struct.unpack_from("<IIq", node, value_end - voff)
        return paddr

    def volumes(self):
        result = []
        for oid in self.fs_oids:
            paddr = self.omap_lookup(oid)
            sb = self.block(paddr)
            if sb[0x20:0x24] != b"APSB":
                raise ValueError(f"{self.label}: volume oid {oid:#x} at block {paddr} is not APSB")
            name = sb[0x2C0:0x3C0].split(b"\0", 1)[0].decode("utf-8", "replace")
            result.append({
                "oid": oid,
                "block": paddr,
                "fs_index": u32(sb, 0x24),
                "name": name,
                "uuid": str(uuid.UUID(bytes=sb[0xF0:0x100])).upper(),
                "role": struct.unpack_from("<H", sb, 0x3C4)[0],
                "num_files": u64(sb, 0xB8),
                "num_directories": u64(sb, 0xC0),
                "num_symlinks": u64(sb, 0xC8),
                "num_snapshots": u64(sb, 0xD8),
                "alloc_count": u64(sb, 0x58),
            })
        return result


def containers_in(handle, path):
    """Yield (base_offset, label) for each APFS container in the file."""
    handle.seek(0)
    head = handle.read(BLOCK)
    if head[:8] == b"SHNGROOT":
        count = u32(head, 12)
        for i in range(count):
            entry = head[24 + 128 * i:24 + 128 * (i + 1)]
            name = entry[:32].split(b"\0", 1)[0].decode("ascii", "replace")
            offset, size = struct.unpack_from("<QQ", entry, 32)
            yield offset, f"{path} window {name} (+{offset:#x}, {size} bytes)"
        return
    if head[512:520] == b"EFI PART":
        entries_lba = u64(head, 512 + 72)
        count = u32(head, 512 + 80)
        entry_size = u32(head, 512 + 84)
        handle.seek(entries_lba * 512)
        entries = handle.read(count * entry_size)
        for i in range(count):
            entry = entries[i * entry_size:(i + 1) * entry_size]
            if entry[:16] == APFS_GPT_TYPE:
                first = u64(entry, 32)
                yield first * 512, f"{path} GPT APFS partition (+{first * 512:#x})"
        return
    yield 0, path


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    for path in argv[1:]:
        with open(path, "rb") as handle:
            for base, label in containers_in(handle, path):
                container = Container(handle, base, label)
                print(f"{label}:")
                print(f"  container uuid={container.uuid} block_size={container.block_size} "
                      f"blocks={container.block_count} bytes={container.block_size * container.block_count}")
                for vol in container.volumes():
                    print(f"  volume fs_index={vol['fs_index']} name={vol['name']!r} uuid={vol['uuid']} "
                          f"role={vol['role']} files={vol['num_files']} dirs={vol['num_directories']} "
                          f"symlinks={vol['num_symlinks']} snapshots={vol['num_snapshots']} "
                          f"alloc_blocks={vol['alloc_count']}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
