#!/usr/bin/env python3
"""chenfeng build47 check (BUILD-ATTEMPT.md 6.215).

Asserts the Image4 magazine NVRAM-write thread_call inline fix and
its diagnostics are in the built kernel. Build46 hung after gate
open: launchd in the ignition_blob flag poll, Image4::start stalled
before the flag setter (prime suspect: magazine NVRAM-write
thread_call poll, first executed in build46).

Usage: check-image4-nvram-tc.py [kernel.macho]
Default: workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho
relative to the repo root (this file lives in chenfeng/tools/).
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: Image4 NVRAM thread_call inline",
    b"chenfeng: Image4 NVRAM thread_call inline done",
    b"chenfeng: Image4 NVRAM thread_call dispatched",
    b"chenfeng: waitForMatchingService",
    b"chenfeng: Image4 selector34 (digest loop)",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing diagnostic string: {s!r}"
    print("check-image4-nvram-tc PASSED")


if __name__ == "__main__":
    main()
