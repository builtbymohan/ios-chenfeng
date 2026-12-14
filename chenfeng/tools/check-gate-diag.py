#!/usr/bin/env python3
"""chenfeng build44 check (BUILD-ATTEMPT.md 6.212).

Asserts the lck_mtx gate diagnostics are in the built kernel and the
com.apple.security.Image4 IOKit personality survived prelink emit
(it was dropped as a non-root dependency in builds <=43, so
Image4::start could never match IOPlatformDevice 'defaults').

Usage: check-gate-diag.py [kernel.macho]
Default: workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho
relative to the repo root (this file lives in chenfeng/tools/).
"""
import pathlib
import plistlib
import struct
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: gate try_close gate=%p ret=%d",
    b"chenfeng: gate close gate=%p",
    b"chenfeng: gate open gate=%p",
    b"chenfeng: gate steal gate=%p",
    b"chenfeng: gate wait enter gate=%p",
    b"chenfeng: gate wait return gate=%p",
]


def prelink_entries(data):
    # Minimal Mach-O 64 segment walk to find __PRELINK_INFO,__info.
    magic, = struct.unpack_from("<I", data, 0)
    assert magic == 0xfeedfacf, hex(magic)
    ncmds, = struct.unpack_from("<I", data, 16)
    off = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", data, off)
        if cmd == 0x19:  # LC_SEGMENT_64
            segname = data[off + 8:off + 24].split(b"\0")[0]
            nsects, = struct.unpack_from("<I", data, off + 64)
            for i in range(nsects):
                soff = off + 72 + 80 * i
                sectname = data[soff:soff + 16].split(b"\0")[0]
                if segname == b"__PRELINK_INFO" and sectname == b"__info":
                    size, fileoff = struct.unpack_from("<QQ", data, soff + 40)
                    xml = data[fileoff:fileoff + size].split(b"\0")[0]
                    return plistlib.loads(xml)["_PrelinkInfoDictionary"]
        off += cmdsize
    raise AssertionError("__PRELINK_INFO,__info not found")


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing diagnostic string: {s!r}"
    entries = {e["CFBundleIdentifier"]: e for e in prelink_entries(data)}
    for bid in ("com.apple.security.AppleImage4", "com.apple.security.Image4"):
        assert bid in entries, f"{bid} not in prelink closure"
        pers = entries[bid].get("IOKitPersonalities")
        assert isinstance(pers, dict) and pers, f"{bid} personality dropped"
        print(f"{bid}: personalities {sorted(pers)}")
    print("check-gate-diag PASSED")


if __name__ == "__main__":
    main()
