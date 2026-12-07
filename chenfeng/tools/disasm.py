#!/usr/bin/env python3
"""Disassemble a raw byte range of an .efi file (file offsets == addresses
here, .text is mapped 1:1 after the PE headers) with capstone AArch64.
Usage: disasm.py <file> <start_hex> <end_hex>  (e.g. disasm.py f.efi 0xaea0 0xaf40)
Prints address, bytes, mnemonic; resolves bl/b/b.cond targets."""
import sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN

f, start, end = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
data = open(f, 'rb').read()[start:end]
md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
md.detail = True
for ins in md.disasm(data, start):
    line = f'{ins.address:08x}: {ins.bytes.hex():<10} {ins.mnemonic:8} {ins.op_str}'
    # resolve branch targets
    if ins.mnemonic in ('bl', 'b', 'b.eq', 'b.ne', 'b.ge', 'b.lt', 'b.gt',
                        'b.le', 'b.hi', 'b.lo', 'b.cs', 'b.cc', 'b.mi',
                        'b.pl', 'b.vs', 'b.vc', 'cbz', 'cbnz', 'tbz', 'tbnz'):
        try:
            tgt = int(ins.op_str.split()[0].lstrip('#'), 0)
            line += f'   ; -> {tgt:#x} (offset {tgt - ins.address:+#x})'
        except Exception:
            pass
    print(line)
