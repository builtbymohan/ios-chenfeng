#!/usr/bin/env python3
"""Build 30: assemble the ClockDxe direct-write stub WITHOUT clang.

The toolchain (llvm-18/clang-18) was wiped by a VM restart and the
sibling UFS agent currently holds the apt lock installing it, so the
stub is hand-assembled here from explicit AArch64 encodings and then
verified by disassembly (capstone) before clk_writes.py splices it.
The prologue/epilogue words are copied verbatim from the proven
build-24 stub (clk_sub_stubs.bin: same stp/str/mov/adrp/ldr/ldp
sequence, same DebugPrint convention); only the `add x2, x2, :lo12:`
differs (fmtW lives at a different offset in the same page).

Layout (136 bytes, linked at 0x1e900):
  0x00 stp x0,x1,[sp,#-0x30]!   0x04 str x2,[sp,#0x10]
  0x08 str x30,[sp,#0x18]      0x0c mov w0,#0x145
  0x10 movk w0,#0x200,lsl#16   0x14 mov w1,#1
  0x18 adrp x2,fmtW            0x1c add x2,x2,#0x978
  0x20 bl dbgprint (placeholder, patched by clk_writes.py)
  0x24 ldr x2,[sp,#0x10]       0x28 ldr x30,[sp,#0x18]
  0x2c ldp x0,x1,[sp],#0x30
  0x30..0x6b three RMW groups (movz/movk/ldr/orr/str each)
  0x6c dsb sy  0x70 mov w0,#0  0x74 ret
  0x78 fmtW "   clk writes\0" (16 bytes)
"""
import struct, os
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN
from capstone.arm64 import ARM64_REG_X9

ROOT = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng'
TOOLS = os.path.join(ROOT, 'chenfeng/tools')
SUB24 = os.path.join(TOOLS, 'clk_sub_stubs.bin')
OUT = os.path.join(TOOLS, 'clk_writes_stubs.bin')
STUB_ADDR = 0x1e900

def movz_64(rd, imm16, hw=0):
    return 0xD2800000 | (hw << 21) | (imm16 << 5) | rd

def movk_64(rd, imm16, hw):
    return 0xF2800000 | (hw << 21) | (imm16 << 5) | rd

def ldr_w(rt, rn):
    return 0xB9400000 | (rn << 5) | rt

def str_w(rt, rn):
    return 0xB9000000 | (rn << 5) | rt

def orr_w_imm1(rd, rn):
    # orr w<d>, w<n>, #1 : immr=0, imms=0
    return 0x32000000 | (rn << 5) | rd

sub24 = open(SUB24, 'rb').read()
assert len(sub24) == 165, f'clk_sub_stubs.bin size {len(sub24)} != 165'
# prologue/epilogue words copied from the proven build-24 stubA.
# stubA layout (16 insns, 0x40 bytes): stp 0x00, str x2 0x04, str x30 0x08,
# mov w0 0x0c, movk w0 0x10, mov w1 0x14, adrp 0x18, add 0x1c,
# mov w3 0x20, ldr x4 0x24, bl dbgprint 0x28, ldr x2 0x2c, ldr x30 0x30,
# ldp 0x34, bl fn 0x38, ret 0x3c. (The mov w3/ldr x4 varargs are NOT
# copied — this stub's format string takes no varargs.)
stp = struct.unpack_from('<I', sub24, 0x00)[0]
str_x2 = struct.unpack_from('<I', sub24, 0x04)[0]
str_x30 = struct.unpack_from('<I', sub24, 0x08)[0]
mov_w0 = struct.unpack_from('<I', sub24, 0x0c)[0]
movk_w0 = struct.unpack_from('<I', sub24, 0x10)[0]
mov_w1 = struct.unpack_from('<I', sub24, 0x14)[0]
adrp = struct.unpack_from('<I', sub24, 0x18)[0]
ldr_x2 = struct.unpack_from('<I', sub24, 0x2c)[0]
ldr_x30 = struct.unpack_from('<I', sub24, 0x30)[0]
ldp = struct.unpack_from('<I', sub24, 0x34)[0]
# sanity: these must be the expected instructions
assert stp == 0xa9bd07e0, f'stp word {stp:#x}'
assert mov_w0 == 0x528028a0, f'mov w0,#0x145 word {mov_w0:#x}'
assert adrp == 0x90000002, f'adrp word {adrp:#x} (must be adrp x2,#0)'

words = []
words += [stp, str_x2, str_x30, mov_w0, movk_w0, mov_w1, adrp]
# add x2, x2, #0x978 (fmtW lo12): ADD imm 64-bit, imm12=0x978, Rn=2, Rd=2
words.append(0x91000000 | (0x978 << 10) | (2 << 5) | 2)
words.append(0x94000000)  # bl dbgprint placeholder
words += [ldr_x2, ldr_x30, ldp]
for addr in (0xADF3318, 0xADF3314, 0x126004):
    lo, hi = addr & 0xFFFF, (addr >> 16) & 0xFFFF
    words.append(movz_64(9, lo, 0))
    words.append(movk_64(9, hi, 1))
    words.append(ldr_w(10, 9))
    words.append(orr_w_imm1(10, 10))
    words.append(str_w(10, 9))
words.append(0xd5033f9f)  # dsb sy
words.append(0x52800000)  # mov w0, #0
words.append(0xd65f03c0)  # ret
blob = bytearray(b''.join(struct.pack('<I', w) for w in words))
assert len(blob) == 0x78, f'code size {len(blob):#x} != 0x78'
blob += b'   clk writes\x00'  # 13 chars + NUL = 14 bytes
assert len(blob) == 134, f'stub size {len(blob)} != 134'
open(OUT, 'wb').write(blob)

# verify by disassembly (capstone prints MOVZ as 'mov', MOVK as 'movk')
md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
md.detail = True
insns = list(md.disasm(bytes(blob[:0x78]), STUB_ADDR))
print('disassembly:')
for ins in insns:
    print(f'  {ins.address:#x}: {ins.mnemonic:8s} {ins.op_str}')
# semantic checks
addrs = []
i = 0
while i < len(insns):
    ins = insns[i]
    # movz x9, #imm (capstone mnemonic 'mov'); next must be movk x9, #imm, lsl #16
    if ins.mnemonic == 'mov' and ins.operands[0].reg == ARM64_REG_X9:
        lo = int(ins.op_str.split(',')[1].strip().lstrip('#'), 0)
        nxt = insns[i + 1]
        assert nxt.mnemonic == 'movk', 'movz not followed by movk'
        hi = int(nxt.op_str.split(',')[1].strip().lstrip('#'), 0)
        addrs.append(lo | (hi << 16))
        i += 2
    else:
        i += 1
assert addrs == [0xADF3318, 0xADF3314, 0x126004], f'write addrs {addrs}'
seq = [x.mnemonic for x in insns]
assert seq[8] == 'bl', 'bl not at offset 0x20'
assert seq[-3:] == ['dsb', 'mov', 'ret'], f'tail {seq[-3:]}'
assert insns[-2].op_str == 'w0, #0', 'return is not mov w0,#0'
print(f'OK: wrote {OUT}, {len(blob)} bytes, writes to {[hex(a) for a in addrs]}')
