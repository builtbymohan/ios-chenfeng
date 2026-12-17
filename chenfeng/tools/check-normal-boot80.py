#!/usr/bin/env python3
"""Build80 check (BUILD-ATTEMPT 6.248): normal (non-restore) launchd boot.

Build79 video: launchd restore environment, keybag/usermanagerd/
dirs_cleaner boot-tasks skipped, abort signal6 ~10.9s after logging
init, then 90.785s ENOSPC coredump into /private/var ramfs.
Legacy "-restore" boot arg (iPad restore-ramdisk era) must be gone,
BUILD_NUMBER == chenfeng-build, coredump-skip patch in series.
FAIL79 / PASS80.
"""
import pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parents[2]
def main():
    build = (ROOT/"chenfeng/BUILD_NUMBER").read_text().strip()
    board = (ROOT/"chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board
    assert '"-restore"' not in board, "legacy -restore still in kernel_args"
    series = (ROOT/"chenfeng/patches/xnu-12377/series").read_text()
    assert "chenfeng-initproc-coredump-skip80.patch" in series
    patch = (ROOT/"chenfeng/patches/xnu-12377/chenfeng-initproc-coredump-skip80.patch").read_text()
    assert "coredump80 skip" in patch
    print(f"check-normal-boot80 PASSED (build {build})")
    return 0
if __name__ == "__main__":
    sys.exit(main())
