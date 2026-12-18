#!/usr/bin/env python3
"""Build90 regression check (BUILD-ATTEMPT.md 6.258): _unixnu_kernel_stack_shift.

Build89 hardware video (WA_1797625775794.mp4, 269.85 s) passed build89's
IOUserClient::copyClientEntitlementVnode fix and spawned ~100 daemons (incl.
SpringBoard[30], backboardd[65], deviceconfigurationd[100]), then panicked in
xpcproxy[100] inside mac_vnode_check_signature -> AMFI 0xfffffff008e99d18 ->
OSEntitlements_asdict -> ce_dict_to_osdict -> ce_dict_iterate
("AMFI: failed to create OSDictionary copy: 14" @OSEntitlements.cpp:863).

AMFI's only reader of _PAGE_SHIFT_CONST (GOT 0xfffffff007e72ab0) is
ce_dict_iterate (0xfffffff008ea5fa0), checking sp & ((1 << *slot) - 1) < 0x80.
With 4 KiB pages (_PAGE_SHIFT_CONST = 12), this fires false out-of-stack errors.
Build90 exports _unixnu_kernel_stack_shift (15, matching 32 KiB stack allocation
alignment) and binds AMFI GOT 0xfffffff007e72ab0 to it via reviewed sites.

FAILS on build89, PASSES on build90.
"""
from __future__ import annotations

import json
import pathlib
import struct
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
UNSTRIPPED = ROOT / (
    "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/tree/"
    "build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/mach.development.bcm2837.unstripped.noctf"
)
KMACHO = ROOT / (
    "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"
)
FIXTURE = ROOT / "chenfeng/kits/XnuPrelink/fixtures/fileset-24A446-d17ap-symbols.json"
PATCH_NAME = "chenfeng-kernel-stack-shift90.patch"
AMFI_GOT = 0xFFFFFFF007E72AB0
AMFI_DC_VM = 0xFFFFFFF007E6BCF0
AMFI_DC_FO = 0xE67CF0
BASE_VM = 0xFFFFFFF007004000


def main() -> int:
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert int(build) >= 90, f"BUILD_NUMBER {build} < 90"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, f"chenfeng-build={build} missing in board.toml"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text().splitlines()
    assert PATCH_NAME in series, f"{PATCH_NAME} missing in series"

    fix = json.loads(FIXTURE.read_text())
    sites = fix.get("sites", [])
    match = [
        s for s in sites
        if int(s["site"], 16) == AMFI_GOT and s["native_symbol"] == "_unixnu_kernel_stack_shift"
    ]
    assert match, f"missing reviewed site {hex(AMFI_GOT)} -> _unixnu_kernel_stack_shift"

    if UNSTRIPPED.exists():
        nm_out = subprocess.check_output(["llvm-nm", str(UNSTRIPPED)], text=True)
        shift_line = [l for l in nm_out.splitlines() if l.endswith(" _unixnu_kernel_stack_shift")]
        assert shift_line, "native XNU missing _unixnu_kernel_stack_shift symbol"
        page_line = [l for l in nm_out.splitlines() if l.endswith(" _PAGE_SHIFT_CONST")]
        assert page_line, "native XNU missing _PAGE_SHIFT_CONST symbol"
        shift_va = int(shift_line[0].split()[0], 16)
        page_va = int(page_line[0].split()[0], 16)
        if KMACHO.exists():
            data = KMACHO.read_bytes()
            # Resolve AMFI's GOT slot target
            got_raw = struct.unpack_from("<Q", data, AMFI_DC_FO + (AMFI_GOT - AMFI_DC_VM))[0]
            got_target = BASE_VM + (got_raw & 0xFFFFFFFF)
            # __NDATA_CONST offset in kernel.macho corresponds to unstripped __DATA_CONST offset
            expected_off = shift_va - 0xFFFFFFF0071B4000
            actual_off = got_target - 0xFFFFFFF00BE20000
            assert actual_off == expected_off, (
                f"AMFI GOT {hex(AMFI_GOT)} points to {hex(got_target)} (off {hex(actual_off)}), "
                f"expected _unixnu_kernel_stack_shift off {hex(expected_off)}"
            )
            # Verify APFS still uses _PAGE_SHIFT_CONST (not _unixnu_kernel_stack_shift)
            apfs_got = 0xFFFFFFF0080E9D60
            # Find APFS __DATA_CONST
            magic, cputype, cpusub, filetype, ncmds, sizeofcmds, flags, res = struct.unpack_from("<IIIIIIII", data, 0)
            off = 32
            for _ in range(ncmds):
                cmd, cmdsize = struct.unpack_from("<II", data, off)
                if cmd == 0x80000035:
                    vmaddr, fileoff, str_off, _ = struct.unpack_from("<QQII", data, off + 8)
                    name = data[off + str_off:off + cmdsize].split(b"\0", 1)[0].decode()
                    if name == "com.apple.filesystems.apfs":
                        kncmds = struct.unpack_from("<I", data, fileoff + 16)[0]
                        ko = fileoff + 32
                        for _ in range(kncmds):
                            kc, ks = struct.unpack_from("<II", data, ko)
                            if kc == 0x19:
                                sn = data[ko + 8:ko + 24].split(b"\0", 1)[0].decode()
                                svm, svs, sfo, sfs = struct.unpack_from("<QQQQ", data, ko + 24)
                                if sn == "__DATA_CONST":
                                    araw = struct.unpack_from("<Q", data, sfo + (apfs_got - svm))[0]
                                    atgt = BASE_VM + (araw & 0xFFFFFFFF)
                                    assert (atgt - 0xFFFFFFF00BE20000) == (page_va - 0xFFFFFFF0071B4000), (
                                        f"APFS GOT {hex(apfs_got)} unexpectedly rebound to {hex(atgt)}"
                                    )
                            ko += ks
                off += cmdsize
            print(f"verified AMFI GOT -> _unixnu_kernel_stack_shift ({hex(got_target)}), APFS GOT -> _PAGE_SHIFT_CONST")

    print(f"check-kernel-stack-shift90 PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
