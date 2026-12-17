#!/usr/bin/env python3
"""Build83 check (6.251): keybags dir + no-effaceable-storage ADT.
Build82 MKB_INIT ENOENT /private/var/keybags/systembag.kb, FATAL
KEYBAG dt=-8 panic. FAIL82 / PASS83."""
import pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parents[2]
def main():
    build = (ROOT/"chenfeng/BUILD_NUMBER").read_text().strip()
    board = (ROOT/"chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board
    assert "[adt.defaults.u32]" in board
    assert "no-effaceable-storage = 1" in board
    series = (ROOT/"chenfeng/patches/xnu-12377/series").read_text()
    assert "chenfeng-keybag83.patch" in series
    patch = (ROOT/"chenfeng/patches/xnu-12377/chenfeng-keybag83.patch").read_text()
    for s in ['peridot_kernel_mkdir("/private/var/keybags")',
              "keybag83 mk=", "chenfeng-cryptex-mount"]:
        assert s in patch, s
    # no fabricated key material / systembag file contents
    assert "systembag.kb" not in patch.split("diff --git")[1]
    print(f"check-keybag83 PASSED (build {build})")
    return 0
if __name__ == "__main__":
    sys.exit(main())
