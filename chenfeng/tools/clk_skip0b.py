#!/usr/bin/env python3
"""Build 23 ClockDxe: skip Loop-4 entry 0 ONLY (entry 1 runs its 0xa514).
Base: build-22 move EFI (stub at 0x1e900, skip<=1 logic, resdef intact).
Change: word 12 `cmp x21, #1` -> `cbz x21, skip`; word 13 `b.ls skip`
-> NOP. The DebugPrint stays for all entries.
Verifies resdef intact, call site still bl 0x1e900, 0xa5a0 stock, and
diff vs stock confined to the new stub + call site."""
import struct, hashlib, sys

BASE = 'Mu-Silicium/Binaries/chenfeng/QcomPkg/Drivers/ClockDxe/ClockDxe.patched.efi'
STOCK = 'chenfeng/drivers-stock-backup/ClockDxe.patched.efi.stock'
OUT = 'chenfeng/tools/ClockDxe.skip0b.efi'
MOVE_SHA = 'f506b54de9336b95d98757b728540c89859d6b0c10ef5aff91a9b9b51625f47c'
STUB = 0x1e900
CALLSITE = 0xa6bc
SKIP_OFF = 0x40          # skip label at stub+0x40 (word 16)

d = bytearray(open(BASE, 'rb').read())
assert hashlib.sha256(d).hexdigest() == MOVE_SHA, 'base is not build-22 move EFI'
assert len(d) == 217088

# preconditions
w12, w13 = struct.unpack_from('<II', d, STUB + 0x30)
assert w12 == 0xf10006bf, f'word12 not cmp x21,#1: {w12:#x}'
assert w13 == 0x54000069, f'word13 not b.ls skip: {w13:#x}'
assert struct.unpack_from('<Q', d, 0x1e790)[0] == 0x10a74, 'resdef hdr changed'
assert struct.unpack_from('<Q', d, 0x1e798)[0] == 0xb42, 'resdef hdr changed'
assert struct.unpack_from('<Q', d, 0x1e790 + 0x10)[0] == 0, 'resdef create_client_fcn not NULL'
assert struct.unpack_from('<Q', d, 0x1e790 + 0x20)[0] == 0, 'resdef create_client_ex_fcn not NULL'
assert struct.unpack_from('<I', d, CALLSITE)[0] == 0x94005091, 'call site not bl 0x1e900'
assert d[0xa5a0:0xa5a0+8] == bytes.fromhex('fd7bbda9f65701a9'), '0xa5a0 not stock'

# cbz x21, skip: pc=STUB+0x30, target=STUB+0x40 -> imm19 = (0x10//4) = 4
cbz = 0xB4000000 | (4 << 5) | 21
assert cbz == 0xB4000095
struct.pack_into('<I', d, STUB + 0x30, cbz)
struct.pack_into('<I', d, STUB + 0x34, 0xD503201F)   # NOP
open(OUT, 'wb').write(d)
print(f'wrote {OUT} sha256 {hashlib.sha256(d).hexdigest()}')

# diff vs stock must be exactly the new stub (76B) + callsite (4B)
stock = open(STOCK, 'rb').read()
diffs = [i for i, (a, b) in enumerate(zip(stock, d)) if a != b]
print(f'diff bytes: {len(diffs)}, range {min(diffs):#x}..{max(diffs):#x}')
assert all(STUB <= i < STUB + 76 or CALLSITE <= i < CALLSITE + 4 for i in diffs), \
    'diff outside stub+callsite!'
assert not any(0x1e7a0 <= i < 0x1e7a0 + 76 for i in diffs), 'old stub region touched!'
print('OK: diff confined to new stub (0x1e900) + call site; resdef region untouched.')
