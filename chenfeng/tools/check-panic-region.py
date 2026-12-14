#!/usr/bin/env python3
"""chenfeng build52 check (BUILD-ATTEMPT.md 6.220).

Asserts the panic-region fix is in the built kernel: DT pram lookup
failure falls through to the panic-base/panic-size boot-arg fallback,
panic-path consumers are NULL-guarded, and board.toml passes the
panic region (pram 0xe6440000, 0x40000) matching chenfeng-build.

Usage: check-panic-region.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: panic region base=%p size=%u",
    b"chenfeng: no panic region (DT pram + panic-base/panic-size absent)",
    b"chenfeng: no panic region, skipping panic header/stackshot",
    b"panic-base",
    b"panic-size",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing string: {s!r}"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert "panic-base=3863216128" in board, "panic-base (0xe6440000) not in board kernel_args"
    assert "panic-size=262144" in board, "panic-size (0x40000) not in board kernel_args"
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert f"chenfeng-build={build}" in board, "chenfeng-build != BUILD_NUMBER"
    print(f"check-panic-region PASSED (build {build})")


if __name__ == "__main__":
    main()
