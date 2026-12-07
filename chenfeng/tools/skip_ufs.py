#!/usr/bin/env python3
"""Build 27 skip variant (user standing policy: skip non-essential drivers
that hang; reach BDS first, fix gradually afterwards).

- ClockDxe: REUSED from build 26 (skipclkpmic, Loop 4 neutralized only:
  `bl 0xa514` at 0xa6bc -> `mov w0, #0`). Already installed in the tree
  as ClockDxe.patched.efi (sha d8a9f849...); verified here, not rebuilt.
- PmicDxeLa: REUSED from build 26 (skipclkpmic, entry neutralized:
  first 8 bytes at 0x1000 -> `mov w0, #0; ret`). Already installed in
  the tree as PmicDxeLa.patched.efi (sha dba32448...); verified here.
- UFSDxe: from STOCK, neutralize the module entry point: first 8 bytes
  at file offset 0x1000 (AddressOfEntryPoint, .text start; PE-verified)
  `cmp x0,#0; b.eq` (1f0000f1c0050054) -> `mov w0, #0; ret`
  (bytes 00 00 80 52 c0 03 5f d6). The driver returns EFI_SUCCESS
  immediately, installs nothing, and dispatch continues past the UFS
  sense-data assert (build 26 faulted in UFSDxe on a NOT READY LUN).
  UFSDxe.inf already reads UFSDxe.patched.efi (FILE_GUID
  0D35CD8E-97EA-4F9A-96AF-0F0D89F76567, the GUID in the photo's assert
  line), so no .inf change is needed. UFSDxe is needed later for
  UFS/APFS access, but not for reaching BDS/menu — fix later. Drivers
  with a depex on a UFS/block protocol are skipped by DxeCore (depex
  unsatisfied) rather than faulting; that is accepted under the skip
  policy.
"""
import hashlib, shutil, os

ROOT = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng'
TOOLS = os.path.join(ROOT, 'chenfeng/tools')
TREE = os.path.join(ROOT, 'Mu-Silicium/Binaries/chenfeng')

CLOCK_TREE = os.path.join(TREE, 'QcomPkg/Drivers/ClockDxe/ClockDxe.patched.efi')
CLOCK_SHA = 'd8a9f849cdfb08377974c8eb8f6680d199ff0c4731fdbb1363287f6c76215b80'
PMIC_TREE = os.path.join(TREE, 'QcomPkg/Drivers/PmicDxe/PmicDxeLa.patched.efi')
PMIC_SHA = 'dba32448874ae2778571f4ebe3ec454004b05e58432c51df30eae226b3a68838'
UFS_STOCK = os.path.join(TREE, 'QcomPkg/Drivers/UFSDxe/UFSDxe.efi')
UFS_STOCK_SHA = 'a0edb392828ee717e6bb54c65aa959714aff5ec45e346e53779c02635c7494ea'
UFS_BACKUP = os.path.join(ROOT, 'chenfeng/drivers-stock-backup/UFSDxe.efi.stock')

# --- verify reused build-26 variants are still installed in the tree ---
clk = open(CLOCK_TREE, 'rb').read()
assert hashlib.sha256(clk).hexdigest() == CLOCK_SHA, 'ClockDxe tree sha mismatch (not skipclkpmic)'
assert clk[0xa6bc:0xa6bc+4] == bytes.fromhex('00008052'), 'ClockDxe 0xa6bc not mov w0,#0'
assert clk[0xa5a0:0xa5a0+4] == bytes.fromhex('fd7bbda9'), 'ClockDxe 0xa5a0 not stock'
print(f'ClockDxe.patched.efi == skipclkpmic ({CLOCK_SHA[:12]}...) OK')
pmic = open(PMIC_TREE, 'rb').read()
assert hashlib.sha256(pmic).hexdigest() == PMIC_SHA, 'PmicDxeLa tree sha mismatch (not skipclkpmic)'
assert pmic[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'PmicDxeLa entry not neutralized'
print(f'PmicDxeLa.patched.efi == skipclkpmic ({PMIC_SHA[:12]}...) OK')

# --- UFSDxe ---
ufs = bytearray(open(UFS_STOCK, 'rb').read())
assert hashlib.sha256(ufs).hexdigest() == UFS_STOCK_SHA, 'UFSDxe stock sha mismatch'
if not os.path.exists(UFS_BACKUP):
    shutil.copyfile(UFS_STOCK, UFS_BACKUP)
    print(f'backed up stock UFSDxe to {UFS_BACKUP}')
assert ufs[0x1000:0x1008] == bytes.fromhex('1f0000f1c0050054'), 'entry bytes unexpected'
ufs[0x1000:0x1008] = bytes.fromhex('00008052c0035fd6')  # mov w0, #0; ret
ufs_out = os.path.join(TOOLS, 'UFSDxe.skipufs.efi')
open(ufs_out, 'wb').write(ufs)
orig = open(UFS_STOCK, 'rb').read()
diffs = [i for i, (a, b) in enumerate(zip(orig, ufs)) if a != b]
assert all(0x1000 <= i < 0x1008 for i in diffs), f'UFSDxe diff outside entry: {diffs}'
assert ufs[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'entry bytes wrong after patch'
print(f'UFSDxe.skipufs.efi sha256 {hashlib.sha256(ufs).hexdigest()}')
print('UFSDxe diff: exactly 8 bytes at 0x1000 (entry -> mov w0,#0; ret) OK')

# install into the tree (UFSDxe.inf already reads UFSDxe.patched.efi)
tree_patched = os.path.join(TREE, 'QcomPkg/Drivers/UFSDxe/UFSDxe.patched.efi')
shutil.copyfile(ufs_out, tree_patched)
assert hashlib.sha256(open(tree_patched, 'rb').read()).hexdigest() == hashlib.sha256(ufs).hexdigest()
print(f'installed UFSDxe.skipufs.efi as {tree_patched}')
