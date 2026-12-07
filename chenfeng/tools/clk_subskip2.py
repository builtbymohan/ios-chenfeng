#!/usr/bin/env python3
"""Build 25 ClockDxe: skip sub[2] (cam_cc_drv_ahb_clk) inside 0xa514.
Base: build-24 clksub EFI (sub-instrumentation, entry 0 runs).
Changes vs clksub:
 1. stubA (0x1e94c) gains a w22==2 branch: prints "   clk sub %d skip"
    and jumps to the 0xa514 loop-continue (0xa578) with w0=0, skipping BOTH
    the 0x4688 resolve (which hangs for sub[2]) and the 0x3edc action.
    Otherwise stubA prints fmtA and calls 0x4688 as before.
 2. stubB moves 0x1e98c -> 0x1e9bc (stubA grew by the skip path); the
    0xa574 call site is repointed to the new stubB. stubB is otherwise
    unchanged (prints fmtB, calls 0x3edc).
 3. New format string fmtSkip at 0x1ea21.
Layout (232 bytes, 0x1e94c-0x1ea34, inside the verified-free trailing zero
run): stubA 0x1e94c (112 B, skip2 at 0x1e994), stubB 0x1e9bc (64 B),
fmtA 0x1e9fc (17 B), fmtB 0x1ea0d (20 B), fmtSkip 0x1ea21 (19 B).
The assembler's numeric `bl`/`b` operands are PC-relative placeholders
(proven in build 24), so all six are patched here with enc_bl/enc_b.
NpaDxe stock, SPMI stock, 0xa5a0 stock, Loop-4 prints kept, entry 0 runs."""
import struct, hashlib

BASE = 'chenfeng/tools/ClockDxe.clksub.efi'
STOCK = 'chenfeng/drivers-stock-backup/ClockDxe.patched.efi.stock'
STUBBIN = 'chenfeng/tools/clk_subskip2_stubs.bin'
OUT = 'chenfeng/tools/ClockDxe.clksubskip2.efi'
CLKSUB_SHA = 'b2abb21f525ce8d125405914860379b7fd339e9d3ee730a5e6073553a9bebcdc'
STUBA, SKIP2, STUBB = 0x1e94c, 0x1e994, 0x1e9bc
FMTA, FMTB, FMTSKIP = 0x1e9fc, 0x1ea0d, 0x1ea21
STUB_END = 0x1ea34
CALL4688, CALL3EDC = 0xa560, 0xa574
SKIPCBZ = 0x1e930
DEBUGPRINT, FN4688, FN3EDC, LOOPCONT = 0x3820, 0x4688, 0x3edc, 0xa578

def enc_bl(pc, target):
    off = target - pc
    assert off % 4 == 0, (pc, target)
    imm = off // 4
    assert -(1 << 25) <= imm < (1 << 25), imm
    return 0x94000000 | (imm & 0x3FFFFFF)

def enc_b(pc, target):
    off = target - pc
    assert off % 4 == 0, (pc, target)
    imm = off // 4
    assert -(1 << 25) <= imm < (1 << 25), imm
    return 0x14000000 | (imm & 0x3FFFFFF)

base = bytearray(open(BASE, 'rb').read())
assert hashlib.sha256(base).hexdigest() == CLKSUB_SHA, 'base is not build-24 clksub EFI'
assert len(base) == 217088
stock = open(STOCK, 'rb').read()

# preconditions on base (clksub state)
assert struct.unpack_from('<I', base, CALL4688)[0] == enc_bl(CALL4688, STUBA), '0xa560 not bl stubA'
assert struct.unpack_from('<I', base, CALL3EDC)[0] == enc_bl(CALL3EDC, 0x1e98c), '0xa574 not bl old stubB'
assert struct.unpack_from('<I', base, SKIPCBZ)[0] == 0xD503201F, '0x1e930 not NOP (entry 0 must run)'
assert struct.unpack_from('<I', base, 0xa6bc)[0] == 0x94005091, 'call site not bl 0x1e900'
assert base[0xa5a0:0xa5a0+8] == bytes.fromhex('fd7bbda9f65701a9'), '0xa5a0 not stock'
assert struct.unpack_from('<Q', base, 0x1e790)[0] == 0x10a74, 'resdef hdr changed'
assert struct.unpack_from('<Q', base, 0x1e798)[0] == 0xb42, 'resdef hdr changed'
assert struct.unpack_from('<Q', base, 0x1e790 + 0x10)[0] == 0, 'resdef create_client_fcn not NULL'
assert struct.unpack_from('<Q', base, 0x1e790 + 0x20)[0] == 0, 'resdef create_client_ex_fcn not NULL'
assert set(base[STUBA + 165:STUB_END]) == {0}, 'stub extension region not zero in base'

# stub binary: 232 bytes
stub = bytearray(open(STUBBIN, 'rb').read())
assert len(stub) == 232, f'stub bin size {len(stub)} != 232'
assert struct.unpack_from('<I', stub, 0)[0] == 0xa9bd07e0, 'stubA head not stp'
assert struct.unpack_from('<I', stub, SKIP2 - STUBA)[0] == 0x528028a0, 'skip2 head not mov w0,#0x145'
assert struct.unpack_from('<I', stub, STUBB - STUBA)[0] == 0xa9bd07e0, 'stubB head not stp'
assert stub[FMTA - STUBA:FMTA - STUBA + 17] == b'   clk sub %d %x\x00', 'fmtA wrong'
assert stub[FMTB - STUBA:FMTB - STUBA + 20] == b'   clk sub %d ok %x\x00', 'fmtB wrong'
assert stub[FMTSKIP - STUBA:FMTSKIP - STUBA + 19] == b'   clk sub %d skip\x00', 'fmtSkip wrong'
# patch the five bl words + the skip branch (assembler emitted placeholders)
for off, target, enc in (
        (0x30, DEBUGPRINT, enc_bl), (0x40, FN4688, enc_bl),
        (0x60, DEBUGPRINT, enc_bl), (0x6c, LOOPCONT, enc_b),
        (0x98, DEBUGPRINT, enc_bl), (0xa8, FN3EDC, enc_bl)):
    pc = STUBA + off
    old = struct.unpack_from('<I', stub, off)[0]
    assert (old & 0xfc000000) == 0x94000000 or (old & 0x7c000000) == 0x14000000, \
        f'stub word @{off:#x} not a bl/b: {old:#x}'
    struct.pack_into('<I', stub, off, enc(pc, target))
    print(f'{"bl" if enc is enc_bl else "b "} @{pc:#x} -> {target:#x}: {enc(pc, target):#010x} (was {old:#010x})')

# splice stub binary, repoint the 0x3edc call site to the moved stubB
base[STUBA:STUBA + len(stub)] = stub
struct.pack_into('<I', base, CALL3EDC, enc_bl(CALL3EDC, STUBB))
open(OUT, 'wb').write(base)
print(f'wrote {OUT} sha256 {hashlib.sha256(base).hexdigest()}')

# diff vs stock must be confined to the 0x1e900 stub block + the three call sites
diffs = [i for i, (a, b) in enumerate(zip(stock, base)) if a != b]
print(f'diff bytes: {len(diffs)}, range {min(diffs):#x}..{max(diffs):#x}')
assert all(0x1e900 <= i < STUB_END or CALL4688 <= i < CALL4688 + 4 or
            CALL3EDC <= i < CALL3EDC + 4 or 0xa6bc <= i < 0xa6bc + 4 for i in diffs), \
    'diff outside stub+callsites!'
assert not any(0x1e7a0 <= i < 0x1e7a0 + 76 for i in diffs), 'old stub region touched!'
assert not any(0x1e790 <= i < 0x1e790 + 0x30 for i in diffs), 'resdef touched!'
print('OK: diff confined to 0x1e900 stub block + 0xa560/0xa574/0xa6bc call sites; resdef intact.')
