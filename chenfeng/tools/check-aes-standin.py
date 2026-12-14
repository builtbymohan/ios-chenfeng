#!/usr/bin/env python3
"""chenfeng build45 check (BUILD-ATTEMPT.md 6.213).

Asserts the IOAESAccelerator stand-in diagnostics are in the built
kernel. Build44 hung at libignition because AppleImage4::start
finalize waits unboundedly for IOAESAccelerator, which has no
provider in the closure (AppleS8000AES absent, NativeAES not linked).

Usage: check-aes-standin.py [kernel.macho]
Default: workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho
relative to the repo root (this file lives in chenfeng/tools/).
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: IOAESAccelerator stand-in registered",
    b"ChenfengAESStandin",
    b"chenfeng: NativeAES class present, no AES stand-in",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing stand-in string: {s!r}"
    print("check-aes-standin PASSED")


if __name__ == "__main__":
    main()
