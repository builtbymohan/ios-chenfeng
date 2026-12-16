#!/usr/bin/env python3
"""chenfeng build75 regression check (BUILD-ATTEMPT.md 6.243).

Build74 loaded all 4 iOS 27.0.1 (24A446) trust caches and passed AMFI
signature validation on launchd/dyld/dyld_shared_cache_arm64e, then
panicked in mmap -> mac_file_check_mmap -> AMFI (0x08e90ee4) ->
csblob_find_blob_bytes(0, 0x86f94317a637, 11, 0xfade8181).

Root cause: fileset-24A446-d17ap-symbols.json bound 0xfffffff00a6c9508
(84 B, tail-calling ubc_cs_blob_get(vp,-1,-1,offset) directly) to
_csfg_get_identity instead of _csfg_get_csblob. AMFI GOT slot
0xfffffff007e725f0 / stub 0xfffffff008eb53f8 therefore returned a
const char * identity pointer (x22 in DATA heap) when AMFI expected
struct cs_blob *, causing NULL csb_mem_kaddr dereference.

Asserts:
(1) Fixture maps 0xfffffff00a6c9508 -> _csfg_get_csblob and
    0xfffffff00a6c9674 -> _csfg_get_identity.
(2) kernel.map.json binds 0xfffffff00a6c9508 -> _csfg_get_csblob.
(3) In kernel.macho, AMFI stub 0xfffffff008eb53f8 resolves to the
    relocated native address of _csfg_get_csblob, not _csfg_get_identity.
(4) chenfeng-build equals BUILD_NUMBER.

FAILS on build74 kernel.map.json/kernel.macho, PASSES on build75.
"""

from __future__ import annotations

import json
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
FIXTURE = ROOT / "chenfeng/kits/XnuPrelink/fixtures/fileset-24A446-d17ap-symbols.json"
KERNEL_DIR = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel"
TREE_UNSTRIPPED = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/tree/build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/mach.development.bcm2837.unstripped"

EXPECTED = {
    "0xfffffff00a6c9508": "_csfg_get_csblob",
    "0xfffffff00a6c9674": "_csfg_get_identity",
    "0xfffffff00a6c93f8": "_csfg_get_teamid",
}
AMFI_CSFG_GET_CSBLOB_STUB = 0xFFFFFFF008EB53F8


def _parse_segs(raw: bytes) -> list[tuple[str, int, int, int, int]]:
    ncmds = struct.unpack_from("<I", raw, 16)[0]
    off = 32
    segs: list[tuple[str, int, int, int, int]] = []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<2I", raw, off)
        if cmd == 0x19:
            name = raw[off + 8 : off + 24].split(b"\x00", 1)[0].decode()
            vm, vms, foff, fsz = struct.unpack_from("<4Q", raw, off + 24)
            segs.append((name, vm, vms, foff, fsz))
        off += cmdsize
    return segs


def _va_to_off(segs: list[tuple[str, int, int, int, int]], va: int) -> int | None:
    for _, vm, _, foff, fsz in segs:
        if vm <= va < vm + fsz:
            return foff + (va - vm)
    return None


def _off_to_va(segs: list[tuple[str, int, int, int, int]], qoff: int) -> int | None:
    for _, vm, _, foff, fsz in segs:
        if foff <= qoff < foff + fsz:
            return vm + (qoff - foff)
    return None


def _resolve_amfi_stub_target(km: bytes, sva: int) -> int | None:
    segs = _parse_segs(km)
    foff = _va_to_off(segs, sva)
    assert foff is not None, f"stub 0x{sva:x} outside kernel segments"
    i0, i1, _, _ = struct.unpack_from("<4I", km, foff)
    immlo = (i0 >> 29) & 3
    immhi = (i0 >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & 0x100000:
        imm -= 0x200000
    got_va = ((sva & ~0xFFF) + (imm << 12)) + ((i1 >> 10) & 0xFFF)
    got_off = _va_to_off(segs, got_va)
    assert got_off is not None, f"GOT 0x{got_va:x} outside kernel segments"
    val = struct.unpack_from("<Q", km, got_off)[0]
    return _off_to_va(segs, val & 0xFFFFFFFF)


def _native_text_exec_vm(km: bytes) -> int:
    ncmds = struct.unpack_from("<I", km, 16)[0]
    off = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<2I", km, off)
        if cmd == 0x80000035:  # LC_FILESET_ENTRY
            fileoff, entry_id_off = struct.unpack_from("<QI", km, off + 16)
            entry_id = km[off + entry_id_off : km.find(b"\x00", off + entry_id_off)].decode()
            if entry_id == "com.apple.kernel":
                m_ncmds = struct.unpack_from("<I", km, fileoff + 16)[0]
                m_off = fileoff + 32
                for _ in range(m_ncmds):
                    m_cmd, m_sz = struct.unpack_from("<2I", km, m_off)
                    if m_cmd == 0x19:
                        nm = km[m_off + 8 : m_off + 24].split(b"\x00", 1)[0].decode()
                        if nm == "__TEXT_EXEC":
                            return struct.unpack_from("<Q", km, m_off + 24)[0]
                    m_off += m_sz
        off += cmdsize
    raise RuntimeError("com.apple.kernel __TEXT_EXEC not found in fileset")


def main() -> int:
    fixture = json.loads(FIXTURE.read_text())
    by_original = {e.get("original"): e for e in fixture["functions"]}
    for original, symbol in EXPECTED.items():
        entry = by_original.get(original)
        assert entry, f"fixture missing {original}"
        assert entry.get("native_symbol") == symbol, (
            f"fixture {original} binds {entry.get('native_symbol')}, want {symbol}"
        )

    map_path = KERNEL_DIR / "kernel.map.json"
    km_path = KERNEL_DIR / "kernel.macho"
    if map_path.exists():
        kmap = json.loads(map_path.read_text())
        for original, symbol in EXPECTED.items():
            bound = kmap["functions"].get(original)
            assert bound and bound.get("name") == symbol, (
                f"kernel.map.json {original} binds {bound}, want {symbol}"
            )
        if km_path.exists() and TREE_UNSTRIPPED.exists():
            km = km_path.read_bytes()
            unstr_segs = _parse_segs(TREE_UNSTRIPPED.read_bytes())
            nat_tx = _native_text_exec_vm(km)
            unstr_tx = next(vm for nm, vm, *_ in unstr_segs if nm == "__TEXT_EXEC")
            delta = nat_tx - unstr_tx
            expected_va = int(kmap["functions"]["0xfffffff00a6c9508"]["native"], 16) + delta
            actual_va = _resolve_amfi_stub_target(km, AMFI_CSFG_GET_CSBLOB_STUB)
            assert actual_va == expected_va, (
                f"AMFI stub 0x{AMFI_CSFG_GET_CSBLOB_STUB:x} -> 0x{actual_va:x}, expected _csfg_get_csblob 0x{expected_va:x}"
            )

    board = (ROOT / "chenfeng/board.toml").read_text()
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert f"chenfeng-build={build}" in board, f"chenfeng-build != {build} in board.toml"
    print(f"check-csfg-binds PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
