#!/usr/bin/env python3
"""Build86 regression check (BUILD-ATTEMPT.md 6.254): timezone dir + localtime in var ramfs.

Build85 hardware video (WA_1797577537364.mp4) failed at tzinit[19] with
EROFS (30) in force_system_dataset() because /private/var/db/timezone was
missing from the writable /private/var ramfs skeleton, causing union
lookup to fall through to the read-only APFS root vnode.

FAILS on build85, PASSES on build86.
"""
from __future__ import annotations

import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
KERNEL_MACHO = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"


def main() -> int:
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert int(build) >= 86, f"BUILD_NUMBER {build} < 86"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, f"chenfeng-build={build} missing in board.toml"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text().splitlines()
    assert "chenfeng-timezone86.patch" in series, "chenfeng-timezone86.patch missing in series"
    patch = (ROOT / "chenfeng/patches/xnu-12377/chenfeng-timezone86.patch").read_text()
    for needle in [
        'peridot_kernel_mkdir("/private/var/db/timezone")',
        'peridot_kernel_symlink(',
        '"/private/var/db/timezone/localtime"',
        '"/var/db/timezone/zoneinfo/America/Los_Angeles"',
        "chenfeng: tz86 mk=%d sym=%d",
        "chenfeng-cryptex-mount",
    ]:
        assert needle in patch, f"missing {needle!r} in chenfeng-timezone86.patch"
    if KERNEL_MACHO.exists():
        raw = KERNEL_MACHO.read_bytes()
        for sym in [b"/private/var/db/timezone\x00", b"chenfeng: tz86 mk="]:
            assert sym in raw, f"built kernel.macho missing {sym!r}"
    print(f"check-timezone86 PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
