#!/usr/bin/env python3
"""chenfeng build85 regression check (BUILD-ATTEMPT.md 6.253).

Build84 hardware video (WA_1797573314856.mp4):
1. keybagd[12] hit MKBDeviceSupportsEnhancedAPFS() -> dt=-8, bootarg=0,
   logged MKB_INIT: FATAL KEYBAG ERROR: failed to load system bag, and
   called nvram/IOKit where Sandbox denied/logged mac_iokit_check_get_property.
2. Sandbox formatted ' value:"%s"' via stub 0xfffffff009f8a734 (GOT
   0xfffffff0080d9138), which XnuPrelink had bound to _sbuf_vprintf instead
   of _sbuf_printf, causing ___doprnt to dereference va_list x2=0 (far=0x0).

Asserts:
(1) Fixture maps 0xfffffff00a74a430 -> _sbuf_printf and
    0xfffffff00a74a33c -> _sbuf_vprintf.
(2) chenfeng/board.toml carries -apfs_shared_datavolume and chenfeng-build=N.
(3) When kernel.map.json/kernel.macho exist, Sandbox stub 0xfffffff009f8a734
    resolves to relocated native _sbuf_printf (not _sbuf_vprintf).

FAILS on build84 fixture/kernel/board, PASSES on build85.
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
    "0xfffffff00a74a430": "_sbuf_printf",
    "0xfffffff00a74a33c": "_sbuf_vprintf",
}
SANDBOX_SBUF_PRINTF_STUB = 0xFFFFFFF009F8A734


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


def _resolve_stub_target(km: bytes, sva: int) -> int | None:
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
            expected_va = int(kmap["functions"]["0xfffffff00a74a430"]["native"], 16) + delta
            actual_va = _resolve_stub_target(km, SANDBOX_SBUF_PRINTF_STUB)
            assert actual_va == expected_va, (
                f"Sandbox stub 0x{SANDBOX_SBUF_PRINTF_STUB:x} -> 0x{actual_va:x}, expected _sbuf_printf 0x{expected_va:x}"
            )

    board = (ROOT / "chenfeng/board.toml").read_text()
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert int(build) >= 85, build
    assert f"chenfeng-build={build}" in board, f"chenfeng-build != {build} in board.toml"
    assert "-apfs_shared_datavolume" in board, "missing -apfs_shared_datavolume in board.toml"
    print(f"check-sbuf-printf85 PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
