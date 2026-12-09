#!/usr/bin/env python3
"""Build 24 ClockDxe: instrument inside 0xa514 to find the hanging sub-entry
of entry 0 (cam_cesta). Base: build-23 skip0b EFI (stub at 0x1e900).
Changes:
 1. 0x1e930 `cbz x21, skip` -> NOP: entry 0 RUNS its 0xa514 (diagnostic).
 2. 0xa560 `bl 0x4688` -> `bl stubA` (0x1e94c): prints "   clk sub %d %x"
    (sub-index w22, name-string ptr) then calls 0x4688.
 3. 0xa574 `bl 0x3edc` -> `bl stubB` (0x1e98c): prints "   clk sub %d ok %x"
    (sub-index w22, resolved clock id) then calls 0x3edc.
Stubs + format strings are assembled by clang (clk_sub_stubs.s, linked at
0x1e94c, 165 bytes) into the verified-free trailing zero run 0x1e94c-0x1f000
(all zeros in stock, no .data pointer into [0x1e900,0x1f000), max code
adrp+add target into the 0x1E000 page is 0x1e237). The assembler's numeric
`bl` operands are PC-relative, so the four bl words are patched here with
enc_bl. NpaDxe stock, SPMI stock, 0xa5a0 stock, Loop-4 prints kept."""
import struct, hashlib

BASE = 'chenfeng/tools/ClockDxe.skip0b.efi'
STOCK = 'chenfeng/drivers-stock-backup/ClockDxe.patched.efi.stock'
STUBBIN = 'chenfeng/tools/clk_sub_stubs.bin'
OUT = 'chenfeng/tools/ClockDxe.clksub.efi'
SKIP0B_SHA = 'f345abc7c5f2d8e66c219756cc7a484e0b9dc44043fd6933db0c2abfd0516b93'
STUBA, STUBB = 0x1e94c, 0x1e98c
FMTA, FMTB = 0x1e9cc, 0x1e9dd
CALL4688, CALL3EDC = 0xa560, 0xa574
SKIPCBZ = 0x1e930
DEBUGPRINT, FN4688, FN3EDC = 0x3820, 0x4688, 0x3edc

def enc_bl(pc, target):
    off = target - pc
    assert off % 4 == 0, (pc, target)
    imm = off // 4
    assert -(1 << 25) <= imm < (1 << 25), imm
    return 0x94000000 | (imm & 0x3FFFFFF)

base = bytearray(open(BASE, 'rb').read())
assert hashlib.sha256(base).hexdigest() == SKIP0B_SHA, 'base is not build-23 skip0b EFI'
assert len(base) == 217088
stock = open(STOCK, 'rb').read()

# preconditions on base
assert struct.unpack_from('<I', base, CALL4688)[0] == 0x97ffe84a, '0xa560 not bl 0x4688'
assert struct.unpack_from('<I', base, CALL3EDC)[0] == 0x97ffe65a, '0xa574 not bl 0x3edc'
assert struct.unpack_from('<I', base, SKIPCBZ)[0] == 0xB4000095, '0x1e930 not cbz'
assert struct.unpack_from('<I', base, SKIPCBZ + 4)[0] == 0xD503201F, '0x1e934 not nop'
assert struct.unpack_from('<I', base, 0xa6bc)[0] == 0x94005091, 'call site not bl 0x1e900'
assert base[0xa5a0:0xa5a0+8] == bytes.fromhex('fd7bbda9f65701a9'), '0xa5a0 not stock'
assert struct.unpack_from('<Q', base, 0x1e790)[0] == 0x10a74, 'resdef hdr changed'
assert struct.unpack_from('<Q', base, 0x1e798)[0] == 0xb42, 'resdef hdr changed'
assert struct.unpack_from('<Q', base, 0x1e790 + 0x10)[0] == 0, 'resdef create_client_fcn not NULL'
assert struct.unpack_from('<Q', base, 0x1e790 + 0x20)[0] == 0, 'resdef create_client_ex_fcn not NULL'
assert set(base[STUBA:0x1f000]) == {0}, 'stub region not zero in base'

# stub binary: 165 bytes, starts with stp, ends with fmtB NUL
stub = bytearray(open(STUBBIN, 'rb').read())
assert len(stub) == 165, f'stub bin size {len(stub)} != 165'
assert struct.unpack_from('<I', stub, 0)[0] == 0xa9bd07e0, 'stubA head not stp'
assert struct.unpack_from('<I', stub, 0x40)[0] == 0xa9bd07e0, 'stubB head not stp'
assert stub[0x80:0x80+17] == b'   clk sub %d %x\x00', 'fmtA wrong'
assert stub[0x91:0x91+20] == b'   clk sub %d ok %x\x00', 'fmtB wrong'
# patch the four bl words (assembler emitted PC-relative placeholders)
for off, target in ((0x28, DEBUGPRINT), (0x38, FN4688), (0x68, DEBUGPRINT), (0x78, FN3EDC)):
    pc = STUBA + off
    old = struct.unpack_from('<I', stub, off)[0]
    assert (old & 0xfc000000) == 0x94000000, f'stub word @{off:#x} not a bl: {old:#x}'
    struct.pack_into('<I', stub, off, enc_bl(pc, target))
    print(f'bl @{pc:#x} -> {target:#x}: {enc_bl(pc, target):#010x} (was {old:#010x})')

# splice stub binary, NOP the Loop-4 skip, redirect the two 0xa514 call sites
base[STUBA:STUBA + len(stub)] = stub
struct.pack_into('<I', base, SKIPCBZ, 0xD503201F)          # cbz -> NOP: entry 0 runs
struct.pack_into('<I', base, CALL4688, enc_bl(CALL4688, STUBA))
struct.pack_into('<I', base, CALL3EDC, enc_bl(CALL3EDC, STUBB))
open(OUT, 'wb').write(base)
print(f'wrote {OUT} sha256 {hashlib.sha256(base).hexdigest()}')

# diff vs stock must be confined to the 0x1e900 stub block + the three call sites
# (0xa560, 0xa574 inside 0xa514, and the Loop-4 call site 0xa6bc -> bl 0x1e900
# inherited from skip0b)
diffs = [i for i, (a, b) in enumerate(zip(stock, base)) if a != b]
print(f'diff bytes: {len(diffs)}, range {min(diffs):#x}..{max(diffs):#x}')
assert all(0x1e900 <= i < 0x1e9f1 or CALL4688 <= i < CALL4688 + 4 or
            CALL3EDC <= i < CALL3EDC + 4 or 0xa6bc <= i < 0xa6bc + 4 for i in diffs), \
    'diff outside stub+callsites!'
assert not any(0x1e7a0 <= i < 0x1e7a0 + 76 for i in diffs), 'old stub region touched!'
assert not any(0x1e790 <= i < 0x1e790 + 0x30 for i in diffs), 'resdef touched!'
print('OK: diff confined to 0x1e900 stub block + 0xa560/0xa574/0xa6bc call sites; resdef intact.')
