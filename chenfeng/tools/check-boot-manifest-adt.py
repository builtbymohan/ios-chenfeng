#!/usr/bin/env python3
"""Assert /chosen/boot-manifest-hash (48 zero bytes) reaches payload ADT.

Build45: AES stand-in worked, gate opened, Image4::start ran, then
panic "Image4: unable to initialize magazine: 7" -- magazine init
unconditionally updates the boot manifest hash from
/chosen/boot-manifest-hash (48-byte capacity) and returns error 7
when the property is absent (BUILD-ATTEMPT.md 6.214). The repo OS
profile now publishes the d17ap template's 48-zero-byte placeholder.
A substring search proves nothing (kernel/SFR carry the name as a
string literal): this checks for an ADT-shaped entry (name padded to
a 32-byte field, size u32 == 48, 48 zero bytes) in the payload, plus
the repo profile entry.

Usage: check-boot-manifest-adt.py <payload.img> [repo-root]
"""
import struct
import sys
from pathlib import Path

NAME = b"boot-manifest-hash"


def adt_entry_offsets(data: bytes):
    hits = []
    start = 0
    while True:
        i = data.find(NAME, start)
        if i < 0:
            return hits
        field_end = i + 32
        if field_end + 4 + 48 <= len(data):
            name_field = data[i:field_end]
            (size,) = struct.unpack_from("<I", data, field_end)
            value = data[field_end + 4:field_end + 4 + 48]
            if (name_field == NAME + b"\x00" * (32 - len(NAME))
                    and size == 48 and value == bytes(48)):
                hits.append(i)
        start = i + 1


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    payload = Path(sys.argv[1])
    repo = Path(sys.argv[2]) if len(sys.argv) > 2 else Path(__file__).resolve().parents[2]
    failures = []

    hits = adt_entry_offsets(payload.read_bytes())
    if hits:
        print(f"[ok] payload ADT contains boot-manifest-hash=48 zero bytes at {hits}")
    else:
        failures.append(
            "payload ADT has no boot-manifest-hash 48-zero-byte entry "
            "(string literal alone does not count) -- was the OS profile "
            "synced into the framework checkout before building?"
        )

    profile = repo / "chenfeng/profiles/os/ios-27.0.1-24A446/profile.toml"
    if '"boot-manifest-hash" = "' + "0" * 96 + '"' in profile.read_text():
        print("[ok] repo profile carries boot-manifest-hash 48 zero bytes")
    else:
        failures.append(f"repo profile {profile} lacks boot-manifest-hash zero placeholder")

    for failure in failures:
        print(f"[FAIL] {failure}")
    if failures:
        return 1
    print("BOOT MANIFEST ADT CHECK PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
