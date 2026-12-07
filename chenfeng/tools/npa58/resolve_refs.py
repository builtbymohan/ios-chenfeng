import re, sys
# Parse llvm-objdump -d output: track adrp per register, resolve add #imm and ldr literal
lines = open(sys.argv[1]).read().splitlines()
# state: reg -> (page_base, insn_addr)
regs = {}
targets = {}  # va -> list of (addr, insn)
insn_re = re.compile(r'^\s*([0-9a-f]+):\s+([0-9a-f ]+)\t(\S+)\s*(.*)$')
for ln in lines:
    m = insn_re.match(ln)
    if not m: continue
    addr = int(m.group(1), 16)
    mn = m.group(3)
    ops = m.group(4)
    if mn == 'adrp':
        # adrp xd, 0xPAGE
        rm = re.match(r'(x\d+),\s*0x([0-9a-f]+)', ops)
        if rm:
            regs[rm.group(1)] = int(rm.group(2), 16)
    elif mn in ('add', 'sub') and '#' in ops:
        rm = re.match(r'(x\d+),\s*(x\d+),\s*#0x([0-9a-f]+)', ops)
        if rm and rm.group(2) in regs:
            va = regs[rm.group(2)] + int(rm.group(3), 16)
            targets.setdefault(va, []).append((addr, ln.strip()))
            regs[rm.group(1)] = va
    elif mn == 'ldr' and ops.startswith('x'):
        # ldr xd, 0xADDR (literal)
        rm = re.match(r'(x\d+),\s*0x([0-9a-f]+)', ops)
        if rm:
            va = int(rm.group(2), 16)
            targets.setdefault(va, []).append((addr, ln.strip()))
    elif mn == 'mov' and re.match(r'x\d+,\s*x\d+', ops):
        rm = re.match(r'(x\d+),\s*(x\d+)', ops)
        if rm and rm.group(2) in regs:
            regs[rm.group(1)] = regs[rm.group(2)]
    # clear regs on ret/bl? keep simple: clear on branch to unknown; ignore

for va in [0xef1f, 0xdc0b, 0x11018, 0xef2c, 0xef0a, 0xdb5d, 0xdb90]:
    print(f"=== VA {hex(va)} ===")
    for a, l in targets.get(va, []):
        print(f"  {hex(a)}: {l}")
