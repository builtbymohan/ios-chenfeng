#!/usr/bin/env python3
"""Add a DYLD window to a Chenfeng SHNGROOT userdata image (build 76).

The DYLD window holds a user-built APFS image (dyld.img, ~5 GB) containing
the dyld shared cache, built on a Mac with newfs_apfs from the SystemOS
cryptex cache files. The kernel (probe 55, build 76+) publishes the DYLD
window as /dev/nu2, and the probe20 kernel probe mounts it so dyld sees
the cache.

SHNGROOT manifest (see workspace-files/unixnu/scripts/unixnu/userdata.py):
  4096-byte header: "SHNGROOT", u32 version, u32 count, u64 image_bytes,
  then `count` 128-byte entries
  {char name[32], u64 offset, u64 size, u32 block_size, u32 flags,
   u8 sha256[32], 40 reserved}, and at byte 4064 the SHA-256 of bytes
  0..4063. A window has block_size 512 and flags 1 (read-only block
  device). At most 4 windows. Windows are 1 MiB aligned; the image size
  is the end of the last window, rounded up to 1 MiB.

Usage (run on the VPS, Ubuntu, python3 — no extra packages):
  # Show the windows in an image (read-only, never writes):
  ./add-dyld-window.py verify userdata-root.img

  # Append dyld.img as a new "DYLD" window (writes a NEW file by default):
  ./add-dyld-window.py add userdata-root.img dyld.img --output userdata-root-dyld.img

  # Show what `add` would do without writing anything:
  ./add-dyld-window.py add userdata-root.img dyld.img --dry-run

  # Modify the image in place (creates userdata-root.img.bak first):
  ./add-dyld-window.py add userdata-root.img dyld.img --in-place

  # Replace an existing DYLD window instead of refusing:
  ./add-dyld-window.py add userdata-root.img dyld.img --output out.img --force

After adding the window, flash the new image (RAM-only boot test first):
  fastboot flash userdata userdata-root-dyld.img
and test the probe20 kernel with:
  fastboot boot boot.img.ramdisk66-build76

Safety:
  - Never modifies the framework's userdata.py; this script is standalone.
  - Refuses to run if the image is not a valid SHNGROOT v1 image, if a
    DYLD window already exists (unless --force), if there are already 4
    windows, or if the DYLD content is empty.
  - Always re-reads and verifies the manifest (including the header
    SHA-256) after writing, and prints the new window list.
  - The dyld.img file itself is never committed to the repo; only this
    script and the kernel probe that mounts the window are tracked.
"""

import hashlib
import os
import struct
import sys
from pathlib import Path

MIB = 1 << 20
HEADER_SIZE = 4096
ENTRY_SIZE = 128
MAX_WINDOWS = 4
# struct '<32sQQII32s40s' : name[32], offset u64, size u64, block u32, flags u32, sha256[32], reserved[40]
ENTRY_STRUCT = struct.Struct("<32sQQII32s40s")


def align_up(value, alignment):
    return (value + alignment - 1) // alignment * alignment


def read_manifest(image_path):
    """Read and validate a SHNGROOT manifest. Returns (version, entries, image_bytes)."""
    with open(image_path, "rb") as handle:
        header = handle.read(HEADER_SIZE)
    if len(header) != HEADER_SIZE:
        raise ValueError(f"{image_path}: file is shorter than the 4096-byte manifest")
    if header[0:8] != b"SHNGROOT":
        raise ValueError(f"{image_path}: not a SHNGROOT image (bad magic)")
    version, count, image_bytes = struct.unpack_from("<IIQ", header, 8)
    if version != 1:
        raise ValueError(f"{image_path}: unsupported manifest version {version} (expected 1)")
    if count > MAX_WINDOWS:
        raise ValueError(f"{image_path}: manifest count {count} exceeds the {MAX_WINDOWS}-window limit")
    if hashlib.sha256(bytes(header[:4064])).digest() != header[4064:4096]:
        raise ValueError(f"{image_path}: manifest header SHA-256 mismatch (corrupt header)")
    entries = []
    for index in range(count):
        name, offset, size, block, flags, digest, _reserved = ENTRY_STRUCT.unpack_from(
            header, 24 + ENTRY_SIZE * index
        )
        entries.append(
            {
                "name": name.split(b"\x00", 1)[0].decode("ascii", "replace"),
                "offset": offset,
                "size": size,
                "block_size": block,
                "flags": flags,
                "sha256": digest,
            }
        )
    return version, entries, image_bytes


def print_manifest(image_path, version, entries, image_bytes):
    print(f"{image_path}: SHNGROOT v{version}, {len(entries)} window(s), image_bytes={image_bytes} ({image_bytes:#x})")
    for entry in entries:
        print(
            f"  {entry['name']:<10} off={entry['offset']:#x} "
            f"size={entry['size']} ({entry['size'] / 2**30:.2f} GiB) "
            f"block={entry['block_size']} flags={entry['flags']} "
            f"sha256={entry['sha256'].hex()[:16]}..."
        )


def build_header(version, entries, image_bytes):
    """Build a fresh 4096-byte manifest header for the given entries."""
    if len(entries) > MAX_WINDOWS:
        raise ValueError(f"manifest would hold {len(entries)} windows, max is {MAX_WINDOWS}")
    header = bytearray(HEADER_SIZE)
    header[0:8] = b"SHNGROOT"
    struct.pack_into("<IIQ", header, 8, version, len(entries), image_bytes)
    for index, entry in enumerate(entries):
        ENTRY_STRUCT.pack_into(
            header,
            24 + ENTRY_SIZE * index,
            entry["name"].encode("ascii"),
            entry["offset"],
            entry["size"],
            entry["block_size"],
            entry["flags"],
            entry["sha256"],
            bytes(40),
        )
    header[4064:4096] = hashlib.sha256(bytes(header[:4064])).digest()
    return bytes(header)


def cmd_verify(image_path):
    version, entries, image_bytes = read_manifest(image_path)
    print_manifest(image_path, version, entries, image_bytes)
    file_size = os.path.getsize(image_path)
    if file_size != image_bytes:
        print(f"WARNING: file size {file_size} != manifest image_bytes {image_bytes}")
    else:
        print("manifest OK (header SHA-256 valid, file size matches image_bytes)")
    return 0


def cmd_add(image_path, dyld_path, output_path, in_place, dry_run, force):
    version, entries, image_bytes = read_manifest(image_path)
    print_manifest(image_path, version, entries, image_bytes)
    existing = [e for e in entries if e["name"] == "DYLD"]
    if existing and not force:
        print("ERROR: a DYLD window already exists; re-run with --force to replace it")
        return 1
    if not existing and len(entries) >= MAX_WINDOWS:
        print(f"ERROR: manifest already holds {len(entries)} windows (max {MAX_WINDOWS})")
        return 1
    dyld_size = os.path.getsize(dyld_path)
    if dyld_size <= 0:
        print(f"ERROR: {dyld_path} is empty")
        return 1
    dyld_offset = align_up(image_bytes, MIB)
    new_image_bytes = align_up(dyld_offset + dyld_size, MIB)
    print(f"DYLD: {dyld_path} {dyld_size} bytes ({dyld_size / 2**30:.2f} GiB)")
    print(f"DYLD window: offset={dyld_offset:#x} size={dyld_size} new image_bytes={new_image_bytes} ({new_image_bytes:#x})")
    if dry_run:
        print("dry run: nothing written")
        return 0
    # Hash the DYLD content (streamed, the file is ~5 GB).
    digest = hashlib.sha256()
    with open(dyld_path, "rb") as handle:
        while True:
            chunk = handle.read(8 * MIB)
            if not chunk:
                break
            digest.update(chunk)
    new_entry = {
        "name": "DYLD",
        "offset": dyld_offset,
        "size": dyld_size,
        "block_size": 512,
        "flags": 1,
        "sha256": digest.digest(),
    }
    new_entries = [e for e in entries if e["name"] != "DYLD"] + [new_entry]
    new_header = build_header(version, new_entries, new_image_bytes)
    if in_place:
        target = Path(image_path)
        backup = Path(str(image_path) + ".bak")
        print(f"backing up {image_path} -> {backup}")
        # Copy the whole image to the backup (the image is ~9 GB; use a
        # sparse-aware copy so the backup does not double disk usage for
        # the zero padding — cp --sparse=always does this).
        import subprocess

        if backup.exists():
            backup.unlink()
        subprocess.run(["cp", "--sparse=always", str(image_path), str(backup)], check=True)
    else:
        target = Path(output_path)
        if target.exists():
            print(f"ERROR: {target} already exists; delete it or pick another --output")
            return 1
        import subprocess

        subprocess.run(["cp", "--sparse=always", str(image_path), str(target)], check=True)
    # Append the DYLD content at its offset, then write the new manifest.
    with open(target, "r+b") as handle:
        handle.truncate(new_image_bytes)
        handle.seek(dyld_offset)
        with open(dyld_path, "rb") as source:
            while True:
                chunk = source.read(8 * MIB)
                if not chunk:
                    break
                handle.write(chunk)
        handle.seek(0)
        handle.write(new_header)
        handle.flush()
        os.fsync(handle.fileno())
    print(f"wrote {target} ({new_image_bytes} bytes)")
    # Verify by re-reading the manifest from the written file.
    version2, entries2, image_bytes2 = read_manifest(target)
    print_manifest(target, version2, entries2, image_bytes2)
    dyld_entries = [e for e in entries2 if e["name"] == "DYLD"]
    if len(dyld_entries) != 1 or dyld_entries[0]["sha256"] != digest.digest():
        print("ERROR: verification failed — DYLD entry missing or hash mismatch")
        return 1
    print("verified: DYLD window present, header SHA-256 valid")
    print(f"flash it yourself with: fastboot flash userdata {target}")
    return 0


def main(argv):
    if len(argv) < 2 or argv[1] not in ("verify", "add", "--help", "-h"):
        print(__doc__)
        return 2
    if argv[1] in ("--help", "-h"):
        print(__doc__)
        return 0
    if argv[1] == "verify":
        if len(argv) != 3:
            print("usage: add-dyld-window.py verify <userdata.img>")
            return 2
        return cmd_verify(argv[2])
    # add
    args = argv[2:]
    if len(args) < 2:
        print("usage: add-dyld-window.py add <userdata.img> <dyld.img> [--output <out.img>] [--in-place] [--dry-run] [--force]")
        return 2
    image_path, dyld_path = args[0], args[1]
    output_path = None
    in_place = False
    dry_run = False
    force = False
    index = 2
    while index < len(args):
        if args[index] == "--output" and index + 1 < len(args):
            output_path = args[index + 1]
            index += 2
        elif args[index] == "--in-place":
            in_place = True
            index += 1
        elif args[index] == "--dry-run":
            dry_run = True
            index += 1
        elif args[index] == "--force":
            force = True
            index += 1
        else:
            print(f"unknown argument: {args[index]}")
            return 2
    if in_place and output_path:
        print("ERROR: --in-place and --output are mutually exclusive")
        return 2
    if not in_place and not output_path and not dry_run:
        print("ERROR: pick --output <out.img> (writes a new file) or --in-place (backs up and modifies)")
        return 2
    if not Path(image_path).is_file():
        print(f"ERROR: {image_path} is not a file")
        return 2
    if not Path(dyld_path).is_file():
        print(f"ERROR: {dyld_path} is not a file")
        return 2
    return cmd_add(image_path, dyld_path, output_path, in_place, dry_run, force)


if __name__ == "__main__":
    sys.exit(main(sys.argv))
