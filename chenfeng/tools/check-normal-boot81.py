#!/usr/bin/env python3
"""Build81 check (6.249): rd=md0 scrubbed before launchd.
Build80: Restore environment still started without -restore;
rd=md0 in kern.bootargs is the remaining trigger. Patch must scrub
rd=* and -restore in load_init_program, gated, with diag print.
FAIL80 / PASS81."""
import pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parents[2]
def main():
    build = (ROOT/"chenfeng/BUILD_NUMBER").read_text().strip()
    board = (ROOT/"chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board
    assert '"-restore"' not in board
    series = (ROOT/"chenfeng/patches/xnu-12377/series").read_text()
    assert "chenfeng-normal-boot81.patch" in series
    patch = (ROOT/"chenfeng/patches/xnu-12377/chenfeng-normal-boot81.patch").read_text()
    for s in ["normal-boot81 scrubbed", 'strncmp(chenfengTok, "rd=", 3)',
              '"-restore"', "PE_boot_args()", "load_init_program"]:
        assert s in patch, s
    print(f"check-normal-boot81 PASSED (build {build})")
    return 0
if __name__ == "__main__":
    sys.exit(main())
