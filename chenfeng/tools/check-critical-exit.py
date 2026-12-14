#!/usr/bin/env python3
"""chenfeng build53 check (BUILD-ATTEMPT.md 6.221).

Asserts the critical-exit fix is in the built kernel: fatal-signal /
critical-exit identity prints along the postsig -> exit_with_reason
-> proc_prepareexit panic path, and board.toml passes
panic_on_crash_disabled=1 (non-init critical daemon crash no longer
panics bring-up) matching chenfeng-build.

Usage: check-critical-exit.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: fatal signal %d to %s[%d]",
    b"chenfeng: postsig fatal %s[%d]",
    b"chenfeng: exit_with_reason %s[%d]",
    b"chenfeng: critical exit %s[%d]",
    b"chenfeng: critical exit PANIC %s[%d]",
    b"chenfeng: panic-on-crash suppressed for %s[%d]",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing string: {s!r}"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert '"panic_on_crash_disabled=1"' in board, "panic_on_crash_disabled=1 not in board kernel_args"
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert f"chenfeng-build={build}" in board, "chenfeng-build != BUILD_NUMBER"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text()
    assert "chenfeng-critical-exit-diag.patch" in series, "patch not in series"
    print(f"check-critical-exit PASSED (build {build})")


if __name__ == "__main__":
    main()
