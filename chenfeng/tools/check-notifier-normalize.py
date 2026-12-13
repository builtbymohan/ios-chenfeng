#!/usr/bin/env python3
"""Regression check for chenfeng-notifier-ptrauth normalize origin test.

Build32 panicked at Sandbox registration: the +/-128 MB proximity
window in chenfeng_normalize_callback misclassified the Sandbox
matching-notification handler (0x9f7dc10, ~10 MB from native code,
signed IA discriminator 0x61de) as native zero-signed and
auth-and-resigned it with discriminator 0. The fix classifies by the
native kernel member's exact __TEXT/__TEXT_EXEC ranges parsed from
_mh_execute_header. This check replays that classification against a
built kernel.macho: kext handlers must fall outside the native
ranges (stored raw), native trampolines inside (auth-and-resigned).

Usage: check-notifier-normalize.py <kernel.macho>
"""
import struct
import sys

# Known addresses from the build31/build32 phone panics (unslid VA low bits).
SANDBOX_HANDLER = 0x9F7DC10  # kext, discriminator-signed: must be OUTSIDE
NATIVE_SETNOTIFICATION = 0xA96B17C  # native IOService::setNotification: INSIDE


def parse_header(data, off):
    magic, _, _, filetype, ncmds, _, _, _ = struct.unpack(
        "<IIIIIIII", data[off:off + 32])
    assert magic == 0xFEEDFACF, hex(magic)
    cmds = []
    p = off + 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack("<II", data[p:p + 8])
        cmds.append((cmd, p, cmdsize))
        p += cmdsize
    return filetype, cmds


def segment_ranges(data, off):
    _, cmds = parse_header(data, off)
    ranges = {}
    for cmd, p, _ in cmds:
        if cmd == 0x19:  # LC_SEGMENT_64
            seg = data[p + 8:p + 24].split(b"\0")[0].decode()
            vmaddr, vmsize = struct.unpack("<QQ", data[p + 24:p + 40])
            ranges[seg] = (vmaddr, vmsize)
    return ranges


def native_ranges(data):
    # Collection header at fileoff 0 (MH_FILESET) or member header.
    filetype, cmds = parse_header(data, 0)
    if filetype == 12:  # MH_FILESET: find com.apple.kernel entry
        for cmd, p, _ in cmds:
            if cmd == 0x80000035:  # LC_FILESET_ENTRY
                vmaddr, fileoff, idoff = struct.unpack(
                    "<QQI", data[p + 8:p + 28])
                entry_id = data[p + idoff:].split(b"\0")[0]
                if entry_id == b"com.apple.kernel":
                    segs = segment_ranges(data, fileoff)
                    break
        else:
            raise SystemExit("com.apple.kernel fileset entry not found")
    else:
        segs = segment_ranges(data, 0)
    out = []
    for name in ("__TEXT", "__TEXT_EXEC"):
        if name in segs and segs[name][1]:
            lo = segs[name][0] & 0xFFFFFFFF
            out.append((name, lo, lo + segs[name][1]))
    return out


def main():
    data = open(sys.argv[1], "rb").read()
    ranges = native_ranges(data)
    for name, lo, hi in ranges:
        print(f"native {name}: {lo:#x}..{hi:#x}")

    def inside(addr):
        return any(lo <= addr < hi for _, lo, hi in ranges)

    ok = True
    if inside(SANDBOX_HANDLER):
        print(f"FAIL: Sandbox handler {SANDBOX_HANDLER:#x} inside native "
              "ranges -> would be auth-and-resigned with discriminator 0 "
              "(build32 regression)")
        ok = False
    else:
        print(f"ok: Sandbox handler {SANDBOX_HANDLER:#x} outside native "
              "ranges -> stored raw, invoked with discriminator 0x61de")
    if not inside(NATIVE_SETNOTIFICATION):
        print(f"FAIL: native setNotification {NATIVE_SETNOTIFICATION:#x} "
              "outside native ranges -> native zero-signed handlers "
              "would not be resigned")
        ok = False
    else:
        print(f"ok: native setNotification {NATIVE_SETNOTIFICATION:#x} "
              "inside native ranges -> auth-and-resigned once")
    print("NOTIFIER NORMALIZE CHECK", "PASSED" if ok else "FAILED")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
