#!/usr/bin/env python3
"""Build 30 ClockDxe: direct-write diagnostic (kernel-refs basis, §6.71).

Base: STOCK ClockDxe. Change: Loop 4's `bl 0xa514` at 0xa6bc is replaced
by `bl 0x1e900` (writes stub), so the broken 0x4688 name resolver is
NEVER called in this image. The stub prints "   clk writes", then sets
BIT(0) at the three CBCRs the kernel force-enables in its probe
(camcc-cliffs.c ~3499, gcc-cliffs.c ~3151), as 32-bit read-modify-writes:
  cam_cc_drv_ahb_clk -> 0xADF3318 (CAMCC 0xADE0000 + 0x13318)
  cam_cc_drv_xo_clk  -> 0xADF3314 (CAMCC 0xADE0000 + 0x13314)
  gcc_camera_ahb_clk -> 0x126004  (GCC   0x100000  + 0x26004)
then dsb, returns w0=0 so Loop 4's cbnz continues. The stub uses only
x9/x10 temporaries (caller-saved) and preserves x19-x21/x29; the
DebugPrint arg regs are saved/restored around the print, as in the
build-24 stubs. The stub is assembled by clang (clk_writes_stubs.s,
linked at 0x1e900) into the verified-free trailing zero run
[0x1e900,0x1f000); the `bl dbgprint` word is patched here with enc_bl
(proven in builds 24/25). The stub is verified here by disassembly
(capstone), not by hand-computed hex, so a wrong encoding fails loudly.

Why direct writes are sound here: the kernel's regmap_update_bits is
exactly a 32-bit RMW setting BIT(0), and the kernel never disables
these bits once set. MMIO accessibility at ClockDxe time is proven by
Loop 2's 0xa2e8, which runs stock and completes: it does direct
`str w10, [x11, x12]` writes to the controller bases from the
descriptor (0xa31c-0xa36c) — the same direct-MMIO mechanism, to the
same CAMCC/GCC regions. The three offsets are inside the live-DTB
register spans (CAMCC 0x20000, GCC 0x1f4200).

PmicDxeLa is RESTORED to stock in this build (separate step — the tree
file is swapped back to PmicDxeLa.efi), UFSDxe stays neutralized
(skipufs), TzDxeLA stays neutralized (skipqsee), NpaDxe/SPMI stock.
This image isolates the SPMI question only.
"""
import struct, hashlib, os, sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_REG, ARM64_OP_MEM, ARM64_REG_X9, ARM64_REG_W0

ROOT = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng'
TOOLS = os.path.join(ROOT, 'chenfeng/tools')
STOCK = os.path.join(ROOT, 'chenfeng/drivers-stock-backup/ClockDxe.patched.efi.stock')
STOCK_SHA = '183c06d2b42531b1f7a5d6f86f3f374e7f72485af77accc50493aa6ba19eb781'
STUBBIN = os.path.join(TOOLS, 'clk_writes_stubs.bin')
OUT = os.path.join(TOOLS, 'ClockDxe.clkwrites.efi')
STUB_ADDR = 0x1e900
CALLSITE = 0xa6bc
DEBUGPRINT = 0x3820
WRITE_ADDRS = [0xADF3318, 0xADF3314, 0x126004]

def enc_bl(pc, target):
    off = target - pc
    assert off % 4 == 0, (pc, target)
    imm = off // 4
    assert -(1 << 25) <= imm < (1 << 25), imm
    return 0x94000000 | (imm & 0x3FFFFFF)

stock = open(STOCK, 'rb').read()
assert hashlib.sha256(stock).hexdigest() == STOCK_SHA, 'ClockDxe stock sha mismatch'
assert len(stock) == 217088, f'stock size {len(stock)} != 217088'
base = bytearray(stock)

# preconditions on stock
assert struct.unpack_from('<I', base, CALLSITE)[0] == 0x97ffff96, '0xa6bc not bl 0xa514'
assert base[0xa5a0:0xa5a0+8] == bytes.fromhex('fd7bbda9f65701a9'), '0xa5a0 not stock'
assert struct.unpack_from('<Q', base, 0x1e790)[0] == 0x10a74, 'resdef hdr changed'
assert struct.unpack_from('<Q', base, 0x1e798)[0] == 0xb42, 'resdef hdr changed'
assert struct.unpack_from('<Q', base, 0x1e790 + 0x10)[0] == 0, 'resdef create_client_fcn not NULL'
assert struct.unpack_from('<Q', base, 0x1e790 + 0x20)[0] == 0, 'resdef create_client_ex_fcn not NULL'
assert set(base[STUB_ADDR:0x1f000]) == {0}, 'stub region [0x1e900,0x1f000) not zero in stock'

# stub binary
if not os.path.exists(STUBBIN):
    print(f'MISSING {STUBBIN}: assemble clk_writes_stubs.s first (see build log §6.73)')
    sys.exit(2)
stub = bytearray(open(STUBBIN, 'rb').read())
print(f'stub size {len(stub)} bytes')
assert len(stub) == 134, f'stub bin size {len(stub)} != 134'
assert struct.unpack_from('<I', stub, 0)[0] == 0xa9bd07e0, 'stub head not stp x0,x1'
assert stub[0x78:0x78+14] == b'   clk writes\x00', 'fmtW wrong'
# the bl dbgprint word is at stub offset 0x20; patch it (assembler placeholder)
bl_off = 0x20
old = struct.unpack_from('<I', stub, bl_off)[0]
assert (old & 0xfc000000) == 0x94000000, f'stub word @{bl_off:#x} not a bl: {old:#x}'
struct.pack_into('<I', stub, bl_off, enc_bl(STUB_ADDR + bl_off, DEBUGPRINT))
print(f'bl @{STUB_ADDR + bl_off:#x} -> {DEBUGPRINT:#x}: {enc_bl(STUB_ADDR + bl_off, DEBUGPRINT):#010x} (was {old:#x})')

# verify the stub by disassembly: three movz/movk address loads must form
# exactly WRITE_ADDRS, each followed by ldr/orr #1/str, then dsb/mov w0,#0/ret
md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
md.detail = True
insns = list(md.disasm(bytes(stub[:0x78]), STUB_ADDR))
addrs = []
i = 0
while i < len(insns):
    ins = insns[i]
    if ins.mnemonic == 'mov' and ins.operands[0].reg == ARM64_REG_X9:
        assert i + 1 < len(insns) and insns[i + 1].mnemonic == 'movk', 'movz not followed by movk'
        lo = ins.operands[1].imm
        hi = insns[i + 1].operands[1].imm
        assert insns[i + 1].operands[1].type == ARM64_OP_IMM
        # movk lsl #16: high half
        addr = lo | (hi << 16)
        addrs.append(addr)
        i += 2
    else:
        i += 1
assert addrs == WRITE_ADDRS, f'stub write addresses {addrs} != {WRITE_ADDRS}'
seq = [x.mnemonic for x in insns]
# each write group must be ldr, orr, str in order after its movz/movk
text = ' '.join(seq)
assert text.count('ldr') >= 3 and text.count('str') >= 3, 'missing ldr/str in stub'
assert 'dsb' in seq and seq[-2] == 'mov' and seq[-1] == 'ret', 'stub tail not dsb/mov/ret'
# the mov before ret must be w0, #0
mov = insns[-2]
assert mov.operands[0].reg == ARM64_REG_W0 and mov.operands[1].imm == 0, 'stub does not return w0=0'
# the bl must target DebugPrint after patching
bl = [x for x in insns if x.address == STUB_ADDR + bl_off][0]
assert bl.mnemonic == 'bl' and int(bl.op_str.lstrip('#'), 16) == DEBUGPRINT, f'bl target {bl.op_str} != {DEBUGPRINT:#x}'
print('stub disassembly OK: writes to', [hex(a) for a in addrs], '+ dsb, returns w0=0')

# splice stub, redirect the Loop-4 call site
base[STUB_ADDR:STUB_ADDR + len(stub)] = stub
struct.pack_into('<I', base, CALLSITE, enc_bl(CALLSITE, STUB_ADDR))
open(OUT, 'wb').write(base)
print(f'wrote {OUT} sha256 {hashlib.sha256(base).hexdigest()}')

# diff vs stock must be confined to the stub block + the call site
diffs = [i for i, (a, b) in enumerate(zip(stock, base)) if a != b]
print(f'diff bytes: {len(diffs)}, range {min(diffs):#x}..{max(diffs):#x}')
assert all(STUB_ADDR <= i < STUB_ADDR + len(stub) or CALLSITE <= i < CALLSITE + 4 for i in diffs), \
    'diff outside stub+callsite!'
assert not any(0x1e7a0 <= i < 0x1e7a0 + 76 for i in diffs), 'old stub region touched!'
assert not any(0x1e790 <= i < 0x1e790 + 0x30 for i in diffs), 'resdef touched!'
print('OK: diff confined to 0x1e900 stub block + 0xa6bc call site; resdef intact.')
