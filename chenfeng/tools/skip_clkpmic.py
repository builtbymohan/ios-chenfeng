#!/usr/bin/env python3
"""Build 26 skip variant (user standing policy: skip non-essential drivers
that hang; reach BDS first, fix gradually afterwards).

- ClockDxe: from STOCK, neutralize Loop 4 only: `bl 0xa514` at 0xa6bc
  (bytes 96 ff ff 97) -> `mov w0, #0` (bytes 00 00 80 52). This is the
  clkloop4 patch (build 14, proven to pass ClockDxe). Loops 1-3 run stock;
  0xa5a0 stays stock; no instrumentation, no prints.
- PmicDxeLa: from STOCK, neutralize the module entry point: first 8 bytes
  at file offset 0x1000 (AddressOfEntryPoint, .text start) `cmp x0,#0;
  b.eq` -> `mov w0, #0; ret` (bytes 00 00 80 52 c0 03 5f d6). The driver
  returns EFI_SUCCESS immediately, installs nothing, and dispatch continues
  past the SPMI fault (PmicDxeLa is the only caller of SPMI so far).
  PmicDxeLa.inf already reads PmicDxeLa.patched.efi (as does ClockDxe.inf).

Why not the resolver bypass (see BUILD-ATTEMPT.md §6.66): the bypass would
need 0x3edc to find the client node in the same per-record list that hangs
0x3d4c's walk; that cannot be established statically, so the bypass is
unsafe. The skip variant needs neither the list nor the PMIC.
"""
import hashlib, shutil, os

ROOT = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng'
TOOLS = os.path.join(ROOT, 'chenfeng/tools')
TREE = os.path.join(ROOT, 'Mu-Silicium/Binaries/chenfeng')

CLOCK_STOCK = os.path.join(ROOT, 'chenfeng/drivers-stock-backup/ClockDxe.patched.efi.stock')
CLOCK_STOCK_SHA = '183c06d2b42531b1f7a5d6f86f3f374e7f72485af77accc50493aa6ba19eb781'
PMIC_STOCK = os.path.join(TREE, 'QcomPkg/Drivers/PmicDxe/PmicDxeLa.efi')
PMIC_STOCK_SHA = '67477c7519d9594bf4dee5ca6d191b9620470afcc0a2e9e488526d49da0ade35'
PMIC_BACKUP = os.path.join(ROOT, 'chenfeng/drivers-stock-backup/PmicDxeLa.efi.stock')

# --- ClockDxe ---
clk = bytearray(open(CLOCK_STOCK, 'rb').read())
assert hashlib.sha256(clk).hexdigest() == CLOCK_STOCK_SHA, 'ClockDxe stock sha mismatch'
assert clk[0xa6bc:0xa6bc+4] == bytes.fromhex('96ffff97'), '0xa6bc not bl 0xa514'
assert clk[0xa5a0:0xa5a0+4] == bytes.fromhex('fd7bbda9'), '0xa5a0 not stock'
clk[0xa6bc:0xa6bc+4] = bytes.fromhex('00008052')  # mov w0, #0
clk_out = os.path.join(TOOLS, 'ClockDxe.skipclkpmic.efi')
open(clk_out, 'wb').write(clk)
stock = open(CLOCK_STOCK, 'rb').read()
diffs = [i for i, (a, b) in enumerate(zip(stock, clk)) if a != b]
assert diffs == [0xa6bc, 0xa6bd, 0xa6be, 0xa6bf], f'ClockDxe diff outside 0xa6bc: {diffs}'
print(f'ClockDxe.skipclkpmic.efi sha256 {hashlib.sha256(clk).hexdigest()}')
print('ClockDxe diff: exactly 4 bytes at 0xa6bc (bl 0xa514 -> mov w0,#0) OK')

# --- PmicDxeLa ---
pmic = bytearray(open(PMIC_STOCK, 'rb').read())
assert hashlib.sha256(pmic).hexdigest() == PMIC_STOCK_SHA, 'PmicDxeLa stock sha mismatch'
if not os.path.exists(PMIC_BACKUP):
    shutil.copyfile(PMIC_STOCK, PMIC_BACKUP)
    print(f'backed up stock PmicDxeLa to {PMIC_BACKUP}')
assert pmic[0x1000:0x1008] == bytes.fromhex('1f0000f1c0050054'), 'entry bytes unexpected'
pmic[0x1000:0x1008] = bytes.fromhex('00008052c0035fd6')  # mov w0, #0; ret
pmic_out = os.path.join(TOOLS, 'PmicDxeLa.skipclkpmic.efi')
open(pmic_out, 'wb').write(pmic)
orig = open(PMIC_STOCK, 'rb').read()
diffs = [i for i, (a, b) in enumerate(zip(orig, pmic)) if a != b]
assert all(0x1000 <= i < 0x1008 for i in diffs), f'PmicDxeLa diff outside entry: {diffs}'
assert pmic[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'entry bytes wrong after patch'
print(f'PmicDxeLa.skipclkpmic.efi sha256 {hashlib.sha256(pmic).hexdigest()}')
print('PmicDxeLa diff: exactly 8 bytes at 0x1000 (entry -> mov w0,#0; ret) OK')
