#!/usr/bin/env python3
"""Build84 check (6.252): empty systembag.kb file. FAIL83/PASS84."""
import pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parents[2]
def main():
    build = (ROOT/"chenfeng/BUILD_NUMBER").read_text().strip()
    assert int(build) >= 84, build
    board = (ROOT/"chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board
    series = (ROOT/"chenfeng/patches/xnu-12377/series").read_text()
    assert "chenfeng-keybag84.patch" in series
    patch = (ROOT/"chenfeng/patches/xnu-12377/chenfeng-keybag84.patch").read_text()
    for s in ["peridot_kernel_create_empty_file",
              '"/private/var/keybags/systembag.kb"',
              "keybag84 file=", "va_mode, 0600", "VREG"]:
        assert s in patch, s
    print(f"check-keybag84 PASSED (build {build})")
    return 0
if __name__ == "__main__":
    sys.exit(main())
