#!/usr/bin/env python3
"""Build 29 UFS narrow patch (replaces the UFSDxe entry skip with peridot's
SCSI START STOP UNIT patch, ported by pattern + fuzzy function match).

Research: RESEARCH-UPSTREAM.md §2.1/§2.3 + §10 rec 1a. Peridot/bale_b fixed
our exact UFS symptom (sense 02/04/02, "logical unit not ready,
initializing command required") by replacing a TEST UNIT READY probe with
SCSI START STOP UNIT (start, active) at the `cmp w20, #208` gate.

Verified on this VM (disassembly, capstone):
- Chenfeng stock UFSDxe (sha a0edb392, 147,456 B) has the same structure
  as peridot's, shifted +0x80: `cmp w20, #0xd0` at 0xaed8, then
  0xaee0 `bl 0xc924` + 0xaee4 `cbnz w0, 0xae94`.
- The replaced function chenfeng 0xc924 is instruction-identical to
  peridot 0xb874 (modulo PC-relative immediates): it builds a CDB with
  byte 0 = 0x00 (TEST UNIT READY) — the probe that returns NOT READY
  while the LUN is initializing. That is the call the patch removes.
- The START UNIT function chenfeng 0xca50 is instruction-identical to
  peridot 0xb9a0 (same 0x10c-byte size, same prologue, same
  `mov w8, #0x1b` (SCSI START STOP UNIT opcode), same `lsl w9, w19, #4`
  putting the caller's w1 into CDB byte 4 (power condition), same
  error handling with w1 = 0x27c/0x27d/0x27e). It is called in stock at
  0xaf14 after `mov w1, #1` behind the second `cmp w20, #0xd0` gate —
  the same call-site shape as peridot's 0xa394 `bl 0xb9a0`.

Patch (8 bytes at 0xaee0, mirroring peridot's patched 0xa360 exactly):
  stock:  0xaee0 `bl 0xc924` (91 06 00 94) + 0xaee4 `cbnz w0, 0xae94` (80 fd ff 35)
  patched: 0xaee0 `mov x1, #1` (21 00 80 d2) + 0xaee4 `bl 0xca50` (db 06 00 94)
  (bl encoding: (0xca50-0xaee4)>>2 = 0x6db; 0x940006db.) The cbnz is gone,
  as in peridot: the START UNIT result is unchecked and execution falls
  through to `mov x0, x19; bl ...` at 0xaee8. After the patch there are
  two call sites to 0xca50 (0xaee4 and the stock 0xaf14), as in peridot.

Kept as-is (user standing policy: skip hanging drivers, reach BDS first):
- ClockDxe: build-26 skipclkpmic (Loop 4 neutralized, `bl 0xa514` -> mov w0,#0).
- PmicDxeLa: build-26 skipclkpmic (entry neutralized).
- TzDxeLA: build-28 skipqsee (entry neutralized; Keymaster re-test later).
- NpaDxe / SPMI: stock.
"""
import hashlib, shutil, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

ROOT = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng'
TOOLS = os.path.join(ROOT, 'chenfeng/tools')
TREE = os.path.join(ROOT, 'Mu-Silicium/Binaries/chenfeng')

CLOCK_TREE = os.path.join(TREE, 'QcomPkg/Drivers/ClockDxe/ClockDxe.patched.efi')
CLOCK_SHA = 'd8a9f849cdfb08377974c8eb8f6680d199ff0c4731fdbb1363287f6c76215b80'
PMIC_TREE = os.path.join(TREE, 'QcomPkg/Drivers/PmicDxe/PmicDxeLa.patched.efi')
PMIC_SHA = 'dba32448874ae2778571f4ebe3ec454004b05e58432c51df30eae226b3a68838'
TZ_TREE = os.path.join(TREE, 'QcomPkg/Drivers/TzDxe/TzDxeLA.patched.efi')
TZ_SHA = 'c0d41142287c2b47bfcd1dfc81674b497cc7d8a673ba77757664b7395a4a35a0'
UFS_STOCK = os.path.join(TREE, 'QcomPkg/Drivers/UFSDxe/UFSDxe.efi')
UFS_STOCK_SHA = 'a0edb392828ee717e6bb54c65aa959714aff5ec45e346e53779c02635c7494ea'
UFS_BACKUP = os.path.join(ROOT, 'chenfeng/drivers-stock-backup/UFSDxe.efi.stock')

# --- verify the kept skips are still installed in the tree ---
clk = open(CLOCK_TREE, 'rb').read()
assert hashlib.sha256(clk).hexdigest() == CLOCK_SHA, 'ClockDxe tree sha mismatch (not skipclkpmic)'
assert clk[0xa6bc:0xa6bc+4] == bytes.fromhex('00008052'), 'ClockDxe 0xa6bc not mov w0,#0'
print(f'ClockDxe.patched.efi == skipclkpmic ({CLOCK_SHA[:12]}...) OK')
pmic = open(PMIC_TREE, 'rb').read()
assert hashlib.sha256(pmic).hexdigest() == PMIC_SHA, 'PmicDxeLa tree sha mismatch (not skipclkpmic)'
assert pmic[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'PmicDxeLa entry not neutralized'
print(f'PmicDxeLa.patched.efi == skipclkpmic ({PMIC_SHA[:12]}...) OK')
tz = open(TZ_TREE, 'rb').read()
assert hashlib.sha256(tz).hexdigest() == TZ_SHA, 'TzDxeLA tree sha mismatch (not skipqsee)'
assert tz[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'TzDxeLA entry not neutralized'
print(f'TzDxeLA.patched.efi == skipqsee ({TZ_SHA[:12]}...) OK')

# --- UFSDxe narrow patch, from stock ---
ufs = bytearray(open(UFS_STOCK, 'rb').read())
assert hashlib.sha256(ufs).hexdigest() == UFS_STOCK_SHA, 'UFSDxe stock sha mismatch'
assert bytes(ufs[0xaed8:0xaedc]) == bytes.fromhex('9f420371'), 'gate cmp w20,#0xd0 missing at 0xaed8'
assert bytes(ufs[0xaee0:0xaee4]) == bytes.fromhex('91060094'), 'stock bl 0xc924 missing at 0xaee0'
assert bytes(ufs[0xaee4:0xaee8]) == bytes.fromhex('80fdff35'), 'stock cbnz missing at 0xaee4'
assert bytes(ufs[0xaf10:0xaf14]) == bytes.fromhex('21008052'), 'stock mov w1,#1 missing at 0xaf10'
assert bytes(ufs[0xaf14:0xaf18]) == bytes.fromhex('cf060094'), 'stock bl 0xca50 missing at 0xaf14'
ufs[0xaee0:0xaee8] = bytes.fromhex('210080d2db060094')  # mov x1,#1; bl 0xca50
ufs_out = os.path.join(TOOLS, 'UFSDxe.ufsfix.efi')
open(ufs_out, 'wb').write(ufs)
orig = open(UFS_STOCK, 'rb').read()
diffs = [i for i, (a, b) in enumerate(zip(orig, ufs)) if a != b]
assert all(0xaee0 <= i < 0xaee8 for i in diffs), f'UFSDxe diff outside 0xaee0-0xaee8: {diffs}'
print(f'UFSDxe.ufsfix.efi sha256 {hashlib.sha256(ufs).hexdigest()}')
print(f'UFSDxe diff: exactly {len(diffs)} bytes at 0xaee0-0xaee8 OK')
print(f'  0xaee0: {bytes(ufs[0xaee0:0xaee4]).hex()} (mov x1, #1)')
print(f'  0xaee4: {bytes(ufs[0xaee4:0xaee8]).hex()} (bl 0xca50)')

# disassemble the patched bytes to confirm the encoding decodes as intended
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN
md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
for ins in md.disasm(bytes(ufs[0xaee0:0xaee8]), 0xaee0):
    print(f'  patched decode: {ins.address:#x}: {ins.mnemonic} {ins.op_str}')
    if ins.mnemonic == 'bl':
        assert ins.op_str == '#0xca50', f'bl target wrong: {ins.op_str}'

# install into the tree (UFSDxe.inf already reads UFSDxe.patched.efi)
tree_patched = os.path.join(TREE, 'QcomPkg/Drivers/UFSDxe/UFSDxe.patched.efi')
shutil.copyfile(ufs_out, tree_patched)
assert hashlib.sha256(open(tree_patched, 'rb').read()).hexdigest() == hashlib.sha256(ufs).hexdigest()
print(f'installed UFSDxe.ufsfix.efi as {tree_patched}')
