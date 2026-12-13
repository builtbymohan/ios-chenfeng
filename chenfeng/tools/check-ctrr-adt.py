#!/usr/bin/env python3
"""Assert /chosen/kernel-ctrr-to-be-enabled=0 really reaches the payload ADT.

Build34 added the property to the repo OS profile but the payload was
built from the framework checkout's stale profile copy, so the ADT
never contained it and the boot panicked identically to build33
(BUILD-ATTEMPT.md 6.203). The kernel also carries the property name as
a string literal, so a plain substring search of the image proves
nothing: this checks for an ADT-shaped entry (name padded to a
32-byte field, then size u32 == 4, then value u32 == 0) in the
payload, plus the repo profile entry and the kernel-side default
patch in the series.

Usage: check-ctrr-adt.py <payload.img> [repo-root]
"""
import struct
import sys
from pathlib import Path

NAME = b"kernel-ctrr-to-be-enabled"


def adt_entry_offsets(data: bytes):
    """Offsets of ADT-shaped entries for NAME with size 4 / value 0."""
    hits = []
    start = 0
    while True:
        i = data.find(NAME, start)
        if i < 0:
            return hits
        # ADT property: 32-byte NUL-padded name field, size, value.
        field_end = i + 32
        if field_end + 8 <= len(data):
            name_field = data[i:field_end]
            size, value = struct.unpack_from("<II", data, field_end)
            if name_field == NAME + b"\x00" * (32 - len(NAME)) and size == 4 and value == 0:
                hits.append(i)
        start = i + 1


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    payload = Path(sys.argv[1])
    repo = Path(sys.argv[2]) if len(sys.argv) > 2 else Path(__file__).resolve().parents[2]
    failures = []

    data = payload.read_bytes()
    hits = adt_entry_offsets(data)
    if hits:
        print(f"[ok] payload ADT contains kernel-ctrr-to-be-enabled=0 (u32) at {hits}")
    else:
        failures.append(
            "payload ADT has no kernel-ctrr-to-be-enabled=0 u32 entry "
            "(kernel string literal alone does not count) -- was the OS "
            "profile synced into the framework checkout before building?"
        )

    profile = repo / "chenfeng/profiles/os/ios-27.0.1-24A446/profile.toml"
    if '"kernel-ctrr-to-be-enabled" = 0' in profile.read_text():
        print("[ok] repo profile carries kernel-ctrr-to-be-enabled = 0")
    else:
        failures.append(f"repo profile {profile} lacks kernel-ctrr-to-be-enabled = 0")

    series = repo / "chenfeng/patches/xnu-12377/series"
    patch = repo / "chenfeng/patches/xnu-12377/chenfeng-unsafe-kernel-text-default.patch"
    if "chenfeng-unsafe-kernel-text-default.patch" in series.read_text() and patch.exists():
        print("[ok] kernel-side unsafe-kernel-text default patch in series")
    else:
        failures.append("chenfeng-unsafe-kernel-text-default.patch missing from series or disk")

    for failure in failures:
        print(f"[FAIL] {failure}")
    if failures:
        return 1
    print("CTRR ADT CHECK PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
