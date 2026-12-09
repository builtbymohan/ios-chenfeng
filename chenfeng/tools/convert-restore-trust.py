#!/usr/bin/env python3
"""Convert the IPSW RestoreTrustCache (v1) to v2 and bundle it with the
StaticTrustCache for the payload --trust-cache.

Verified 2026-12-05 against board.toml's pin: the bundle of
  StaticTrustCache (044-76040-038, v2, 2478 entries) +
  converted RestoreTrustCache (044-75545-038, v1, 267 entries)
hashes to 32462f52946f5f53953c1fa0a679241eddb1226c9ecdfd318f9bea24836d860d.

Conversion (confirmed by that pin, and by XNU osfmk/kern/trustcache.h):
  v1 entry = cdhash[20] + hash_type u8 (2) + flags u8 (0)   (22 bytes)
  v2 entry = cdhash[20] + hash_type u8 (2) + flags u8 (0) + u16 0 (24 bytes)
i.e. each v1 entry is zero-extended by 2 bytes; the module UUID and
count are kept, version is bumped 1 -> 2. Entries stay sorted by cdhash.

Usage:
  python3 convert-restore-trust.py <ipsw-dir> <out-bundle>
where <ipsw-dir> holds the extracted 044-76040-038 and 044-75545-038
.dmg.trustcache files (see unixnu/out/ipsw/21H461/).
"""
import hashlib
import struct
import sys
from pathlib import Path


def der(data, at):
    tag, size = data[at:at + 2]
    at += 2
    if size & 128:
        n = size & 127
        size = int.from_bytes(data[at:at + n], 'big')
        at += n
    if at + size > len(data):
        raise SystemExit('DER exceeds input')
    return tag, data[at:at + size], at + size


def im4p_payload(path):
    data = Path(path).read_bytes()
    tag, seq, end = der(data, 0)
    fields, at = [], 0
    while at < len(seq):
        kind, value, at = der(seq, at)
        fields.append((kind, value))
    if fields[0][1] != b'IM4P':
        raise SystemExit(f'{path}: not an IM4P')
    return fields[3][1]


def v2_module(data):
    version, = struct.unpack_from('<I', data)
    count, = struct.unpack_from('<I', data, 20)
    if version != 2 or len(data) != 24 + count * 24:
        raise SystemExit('not an exact version-2 trust module')
    return data, count


def convert_v1_to_v2(data):
    version, uuid, count = struct.unpack_from('<I16sI', data, 0)
    if version != 1 or len(data) != 24 + count * 22:
        raise SystemExit('not an exact version-1 trust module')
    entries = [data[24 + i * 22:24 + (i + 1) * 22] for i in range(count)]
    if not all(e[20:] == b'\x02\x00' for e in entries):
        raise SystemExit('unexpected v1 entry trailer (expected hash_type 2, flags 0)')
    return struct.pack('<I16sI', 2, uuid, count) + b''.join(
        e[:20] + bytes([2, 0, 0, 0]) for e in entries), count


def main():
    ipsw_dir, out = Path(sys.argv[1]), Path(sys.argv[2])
    static, static_count = v2_module(im4p_payload(
        ipsw_dir / '044-76040-038.dmg.trustcache'))
    converted, conv_count = convert_v1_to_v2(im4p_payload(
        ipsw_dir / '044-75545-038.dmg.trustcache'))
    modules = [static, converted]
    header = 4 + 4 * len(modules)
    offsets, cursor = [], header
    for module in modules:
        offsets.append(cursor)
        cursor += len(module)
    bundle = struct.pack(f'<{1 + len(modules)}I', len(modules), *offsets) + b''.join(modules)
    out.write_bytes(bundle)
    print(f'{out}: {len(bundle)} bytes, modules [{static_count}, {conv_count}], '
          f'sha256 {hashlib.sha256(bundle).hexdigest()}')


if __name__ == '__main__':
    main()
