#!/usr/bin/env python3
"""Build82 check (6.250): scrub rd= on sysctl copy, never PE_boot_args.
Build81 wrote PE_boot_args() (boot_args->CommandLine, read-only static
region) in place and faulted ESR 0x9600004f before launchd.
FAIL81 / PASS82."""
import pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parents[2]
def scrub(args):
    return " ".join(t for t in args.split()
                    if not t.startswith("rd=") and t != "-restore")
def main():
    build = (ROOT/"chenfeng/BUILD_NUMBER").read_text().strip()
    board = (ROOT/"chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board
    assert '"-restore"' not in board and '"rd=md0"' in board
    series = (ROOT/"chenfeng/patches/xnu-12377/series").read_text()
    assert "chenfeng-normal-boot82.patch" in series
    assert "chenfeng-normal-boot81.patch" not in series
    assert not (ROOT/"chenfeng/patches/xnu-12377/chenfeng-normal-boot81.patch").exists()
    patch = (ROOT/"chenfeng/patches/xnu-12377/chenfeng-normal-boot82.patch").read_text()
    for s in ["normal-boot82 scrubbed", 'strncmp(chenfengTok, "rd=", 3)',
              '"-restore"', "sysctl_sysctl_bootargs",
              "strlcpy(buf, PE_boot_args(), BOOT_LINE_LENGTH)",
              "char *chenfengRd = buf"]:
        assert s in patch, s
    # the build81 fault: writing through PE_boot_args() pointer
    assert "chenfengArgs = PE_boot_args()" not in patch
    assert "load_init_program" not in patch.split("diff --git")[1]
    assert scrub("-v rd=md0 chenfeng-build=82 -restore x=1") == "-v chenfeng-build=82 x=1"
    assert scrub("rd=md0") == ""
    print(f"check-normal-boot82 PASSED (build {build})")
    return 0
if __name__ == "__main__":
    sys.exit(main())
