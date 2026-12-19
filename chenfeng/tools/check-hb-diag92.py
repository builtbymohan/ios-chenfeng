#!/usr/bin/env python3
"""Check chenfeng build92 kernel heartbeat & key-daemon exit diagnostics (§6.260).

FAILS on build91, PASSES on build92.
"""
from __future__ import annotations

import pathlib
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
PATCH_NAME = "chenfeng-hb-diag92.patch"


def main() -> int:
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert int(build) >= 92, f"BUILD_NUMBER {build} < 92"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, f"chenfeng-build={build} missing in board.toml"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text().splitlines()
    assert PATCH_NAME in series, f"{PATCH_NAME} missing in series"

    if UNSTRIPPED.exists():
        nm_out = subprocess.check_output(["llvm-nm", str(UNSTRIPPED)], text=True)
        for sym in (" _cf92_exec_cnt", " _cf92_real_exec_cnt", " _cf92_exit_cnt", " _cf92_hb_tick"):
            assert any(l.endswith(sym) for l in nm_out.splitlines()), f"missing {sym.strip()}"
    if KMACHO.exists():
        data = KMACHO.read_bytes()
        for needle in (b"chenfeng: hb92 t=", b"chenfeng: hb92x lex=", b"chenfeng: hb92 armed", b"chenfeng: exit92 "):
            assert needle in data, f"missing {needle!r} in kernel.macho"

    print(f"check-hb-diag92 PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
