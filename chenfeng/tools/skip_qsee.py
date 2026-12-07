#!/usr/bin/env python3
"""Build 28 skip variant (user standing policy: skip non-essential drivers
that hang; reach BDS first, fix gradually afterwards).

CORRECTION to the task brief: there is NO standalone QseeComDxe.efi.
- No QseeComDxe file exists anywhere in Mu-Silicium (no .efi, no .inf,
  no DSC/FDF reference), and its FILE_GUID
  E6287857-59D4-4489-B16E-95FFA23D347C is absent from the build-27 FD.
- The GUID and the strings "QseeComDxe", "LoadImageFromPartitionUsingGuid",
  "Keymaster", "Unable to load Keymaster" all live INSIDE
  TzDxeLA.efi (GUID at .data offset 0xe018; strings in .text at
  0xb810/0xbaaf/0xba7d/0xbad9): the QseeComDxe code (QseeComDxe.c) is
  compiled into the TzDxeLA driver binary. The assert at
  QseeComDxe.c:245 fires when TzDxeLA's Keymaster load from a partition
  fails with 14 (EFI_NOT_FOUND) — a direct consequence of the
  neutralized UFSDxe (no block devices -> partition lookup finds
  nothing). TzDxeLA also prints "Embedded CommonLibs loaded" (string
  not present in any Binaries .efi; it comes from a linked library or
  the DXE core built from source).
- So the neutralized target is TzDxeLA itself. TzDxeLA.inf already
  reads TzDxeLA.patched.efi (currently a stock copy, sha ab60cb59...;
  peridot's old "1 byte 00->01" TzDxeLA hack was never applied to
  chenfeng). TzDxeLA is the TrustZone driver; its QSEE services are
  not needed for BDS/menu. Later drivers that need TZ/QSEE protocols
  and fault become the next skip candidates per policy.

- ClockDxe: REUSED from build 26 (skipclkpmic, Loop 4 neutralized only:
  `bl 0xa514` at 0xa6bc -> `mov w0, #0`). Already installed in the tree
  as ClockDxe.patched.efi (sha d8a9f849...); verified here, not rebuilt.
- PmicDxeLa: REUSED from build 26 (skipclkpmic, entry neutralized:
  first 8 bytes at 0x1000 -> `mov w0, #0; ret`). Already installed in
  the tree as PmicDxeLa.patched.efi (sha dba32448...); verified here.
- UFSDxe: REUSED from build 27 (skipufs, entry neutralized: first 8
  bytes at 0x1000 -> `mov w0, #0; ret`). Already installed in the tree
  as UFSDxe.patched.efi (sha 9b1617fe...); verified here.
- TzDxeLA: from STOCK, neutralize the module entry point: first 8
  bytes at file offset 0x1000 (AddressOfEntryPoint, .text start;
  PE-verified) `cmp x0,#0; b.eq` (1f0000f1c0050054) -> `mov w0, #0; ret`
  (bytes 00 00 80 52 c0 03 5f d6). The driver returns EFI_SUCCESS
  immediately, installs nothing, registers no callbacks, and dispatch
  continues past the Keymaster assert.
"""
import hashlib, shutil, os

ROOT = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng'
TOOLS = os.path.join(ROOT, 'chenfeng/tools')
TREE = os.path.join(ROOT, 'Mu-Silicium/Binaries/chenfeng')

CLOCK_TREE = os.path.join(TREE, 'QcomPkg/Drivers/ClockDxe/ClockDxe.patched.efi')
CLOCK_SHA = 'd8a9f849cdfb08377974c8eb8f6680d199ff0c4731fdbb1363287f6c76215b80'
PMIC_TREE = os.path.join(TREE, 'QcomPkg/Drivers/PmicDxe/PmicDxeLa.patched.efi')
PMIC_SHA = 'dba32448874ae2778571f4ebe3ec454004b05e58432c51df30eae226b3a68838'
UFS_TREE = os.path.join(TREE, 'QcomPkg/Drivers/UFSDxe/UFSDxe.patched.efi')
UFS_BUILT = os.path.join(TOOLS, 'UFSDxe.skipufs.efi')  # build-27 artifact; tree must match it
TZ_STOCK = os.path.join(TREE, 'QcomPkg/Drivers/TzDxe/TzDxeLA.efi')
TZ_STOCK_SHA = 'ab60cb5927fc5fb01a325246e1ca8f77110b434c06c7a9929704386ccec42408'
TZ_BACKUP = os.path.join(ROOT, 'chenfeng/drivers-stock-backup/TzDxeLA.efi.stock')

# --- verify reused variants are still installed in the tree ---
clk = open(CLOCK_TREE, 'rb').read()
assert hashlib.sha256(clk).hexdigest() == CLOCK_SHA, 'ClockDxe tree sha mismatch (not skipclkpmic)'
assert clk[0xa6bc:0xa6bc+4] == bytes.fromhex('00008052'), 'ClockDxe 0xa6bc not mov w0,#0'
assert clk[0xa5a0:0xa5a0+4] == bytes.fromhex('fd7bbda9'), 'ClockDxe 0xa5a0 not stock'
print(f'ClockDxe.patched.efi == skipclkpmic ({CLOCK_SHA[:12]}...) OK')
pmic = open(PMIC_TREE, 'rb').read()
assert hashlib.sha256(pmic).hexdigest() == PMIC_SHA, 'PmicDxeLa tree sha mismatch (not skipclkpmic)'
assert pmic[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'PmicDxeLa entry not neutralized'
print(f'PmicDxeLa.patched.efi == skipclkpmic ({PMIC_SHA[:12]}...) OK')
ufs = open(UFS_TREE, 'rb').read()
ufs_sha = hashlib.sha256(ufs).hexdigest()
ufs_built_sha = hashlib.sha256(open(UFS_BUILT, 'rb').read()).hexdigest()
assert ufs_sha == ufs_built_sha, f'UFSDxe tree sha {ufs_sha[:12]} != build-27 artifact {ufs_built_sha[:12]}'
assert ufs[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'UFSDxe entry not neutralized'
print(f'UFSDxe.patched.efi == skipufs ({ufs_sha[:12]}...) OK')

# --- TzDxeLA ---
tz = bytearray(open(TZ_STOCK, 'rb').read())
assert hashlib.sha256(tz).hexdigest() == TZ_STOCK_SHA, 'TzDxeLA stock sha mismatch'
if not os.path.exists(TZ_BACKUP):
    shutil.copyfile(TZ_STOCK, TZ_BACKUP)
    print(f'backed up stock TzDxeLA to {TZ_BACKUP}')
assert tz[0x1000:0x1008] == bytes.fromhex('1f0000f1c0050054'), 'entry bytes unexpected'
tz[0x1000:0x1008] = bytes.fromhex('00008052c0035fd6')  # mov w0, #0; ret
tz_out = os.path.join(TOOLS, 'TzDxeLA.skipqsee.efi')
open(tz_out, 'wb').write(tz)
orig = open(TZ_STOCK, 'rb').read()
diffs = [i for i, (a, b) in enumerate(zip(orig, tz)) if a != b]
assert all(0x1000 <= i < 0x1008 for i in diffs), f'TzDxeLA diff outside entry: {diffs}'
assert tz[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'entry bytes wrong after patch'
print(f'TzDxeLA.skipqsee.efi sha256 {hashlib.sha256(tz).hexdigest()}')
print('TzDxeLA diff: exactly 8 bytes at 0x1000 (entry -> mov w0,#0; ret) OK')

# install into the tree (TzDxeLA.inf already reads TzDxeLA.patched.efi)
tree_patched = os.path.join(TREE, 'QcomPkg/Drivers/TzDxe/TzDxeLA.patched.efi')
shutil.copyfile(tz_out, tree_patched)
assert hashlib.sha256(open(tree_patched, 'rb').read()).hexdigest() == hashlib.sha256(tz).hexdigest()
print(f'installed TzDxeLA.skipqsee.efi as {tree_patched}')
