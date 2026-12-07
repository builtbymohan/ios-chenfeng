#!/usr/bin/env python3
"""Build 22 ClockDxe: move the Loop-4 DebugPrint/skip stub from 0x1e7a0
(inside the NPA resdef at 0x1e790 -- the cause of the npanocheck wild call)
to 0x1e900 (trailing zero run, past the resdef, no .data pointer or code
adrp into it), restoring stock zeros at 0x1e7a0-0x1e7ec.
Starts from STOCK ClockDxe so the resdef is restored by construction.
Recomputes the three PC-relative stub instructions + the call-site BL.
Verifies by diff vs stock and by objdump disassembly."""
import struct, sys

STOCK = 'drivers-stock-backup/ClockDxe.patched.efi.stock'
CUR   = 'tools/fd21work/ClockDxe.patched.efi'   # skip01, stub at 0x1e7a0
OUT   = 'tools/ClockDxe.move.efi'
OLD_STUB = 0x1e7a0
NEW_STUB = 0x1e900
CALLSITE = 0xa6bc
FMT = 0x12568          # "   Invalid clock id:  %d"
DEBUGPRINT = 0x3820
REALFN = 0xa514

def enc_bl(pc, target):
    off = target - pc
    assert off % 4 == 0, (pc, target)
    imm = off // 4
    assert -(1 << 25) <= imm < (1 << 25), imm
    return 0x94000000 | (imm & 0x3FFFFFF)

def enc_b(pc, target):
    off = target - pc
    assert off % 4 == 0
    imm = off // 4
    assert -(1 << 25) <= imm < (1 << 25)
    return 0x14000000 | (imm & 0x3FFFFFF)

def enc_adrp(pc, target, rd):
    page = target & ~0xFFF
    pcpage = pc & ~0xFFF
    imm = (page - pcpage) // 0x1000
    assert -(1 << 20) <= imm < (1 << 20), imm
    immlo = imm & 0x3
    immhi = (imm >> 2) & 0x7FFFF
    return 0x90000000 | (immlo << 29) | (immhi << 5) | rd

stock = bytearray(open(STOCK, 'rb').read())
cur = open(CUR, 'rb').read()
assert len(stock) == len(cur) == 217088

# 1. stock must be zeros at the old stub (resdef fn fields) and at the new stub
assert stock[OLD_STUB:OLD_STUB + 76] == b'\x00' * 76, 'old stub not zero in stock'
assert stock[NEW_STUB:NEW_STUB + 76] == b'\x00' * 76, 'new stub not zero in stock'
# resdef fields: +0x00=0x10a74, +0x08=0xb42, fns NULL
assert struct.unpack_from('<Q', stock, 0x1e790)[0] == 0x10a74
assert struct.unpack_from('<Q', stock, 0x1e798)[0] == 0xb42

# 2. extract the 19 stub words from the current (skip01) file
words = list(struct.unpack_from('<19I', cur, OLD_STUB))
# sanity: word 0 is stp, word 18 is ret
assert words[0] == 0xa9be7bfd and words[18] == 0xd65f03c0, [hex(words[0]), hex(words[18])]
# word 6 (adrp) / 9 (bl) / 15 (b) are the PC-relative ones; 13 is b.ls (internal)
new = words[:]
# adrp x2, fmt page -- at NEW_STUB+0x18
new[6] = enc_adrp(NEW_STUB + 0x18, FMT, 2)
# bl DebugPrint -- at NEW_STUB+0x24
new[9] = enc_bl(NEW_STUB + 0x24, DEBUGPRINT)
# b REALFN -- at NEW_STUB+0x3c
new[15] = enc_b(NEW_STUB + 0x3c, REALFN)
# b.ls (word 13) is internal to the stub; offset unchanged, keep as-is
assert new[13] == 0x54000069
print(f'adrp old {words[6]:#010x} -> new {new[6]:#010x} (same page, expect identical)')
print(f'bl   old {words[9]:#010x} -> new {new[9]:#010x}')
print(f'b    old {words[15]:#010x} -> new {new[15]:#010x}')

# 3. write the stub at NEW_STUB into the stock image (old stub stays zero)
struct.pack_into('<19I', stock, NEW_STUB, *new)
# 4. call site: bl NEW_STUB
old_cs = struct.unpack_from('<I', stock, CALLSITE)[0]
assert old_cs == 0x97ffff96, f'call site not stock bl 0xa514: {old_cs:#x}'
struct.pack_into('<I', stock, CALLSITE, enc_bl(CALLSITE, NEW_STUB))
print(f'callsite {old_cs:#010x} -> bl 0x{NEW_STUB:x}: {enc_bl(CALLSITE, NEW_STUB):#010x}')

open(OUT, 'wb').write(stock)
# 5. diff vs stock must be exactly the new stub (76B, minus zero bytes) + callsite (4B)
diffs = [i for i, (a, b) in enumerate(zip(open(STOCK,'rb').read(), stock)) if a != b]
lo, hi = min(diffs), max(diffs)
print(f'diff bytes: {len(diffs)}, range {lo:#x}..{hi:#x}')
assert all(NEW_STUB <= i < NEW_STUB + 76 or i in range(CALLSITE, CALLSITE + 4) for i in diffs), \
    'diff outside stub+callsite!'
assert not any(OLD_STUB <= i < OLD_STUB + 76 for i in diffs), 'old stub region touched!'
print('OK: diff confined to new stub + call site; old stub region untouched (stock zeros).')
print('wrote', OUT)
