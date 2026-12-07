#!/usr/bin/env python3
"""Build 31 skip variant (user standing policy: skip non-essential drivers
that hang/fault; reach BDS first, fix gradually afterwards).

SKIPQSEE TEST RESULT (2026-12-06 05:44 + 05:46 IST, TWO photos of the same
fault, two boots of boot.img.skipqsee, both read directly, second photo
rotated and re-read):
- Dispatch reached BdsDxe and the USB stack (frames [0] UsbConfigDxe,
  [1] UsbFnDwc3Dxe, [2] DxeCore, [3] UsbConfigDxe, [4] DxeCore, [5] BdsDxe,
  [6] DxeCore) — FURTHEST DISPATCH EVER, past the UEFI menu driver.
- NEW fault (not UFS assert, not SPMI fault, not NPA assert): data abort,
  translation fault, second level. ELR 0xC1431520 (boot 1) / 0xBF355520
  (boot 2) — driver load bases differ between boots; FAR/X8 identical in
  both: 0x221C8300. ESR 0x96000006 (EC 0x25, IL 0x1, ISS 0x6). SP
  0xA764B710, LR 0xC142B818 / 0xBF34FA18. ASSERT [ArmCpuDxe]
  CpuExceptionHandlerLib.c(438).
- ELR -> driver mapping (verified, not assumed): frame [0] is
  UsbConfigDxe; UsbConfigDxe SizeOfImage 0x16000 (FD28 PE32 index 75);
  ELR offset 0xE520 in both boots (bases 0xC1423000 / 0xBF347000,
  shift 0x20DC000, cross-checked against the 0xC1437000/0xBF35B000 stack
  pair which shifts by the same 0x20DC000). Instruction at 0xE520:
  `ldr w8, [x8]`.
- Root cause: the function at UsbConfigDxe 0xE508 builds the address
  0x221C8300 (`mov w8, #0x8300; movk w8, #0x221c, lsl #16`) and reads the
  32-bit value there, then tests bit 22 (`tbnz w8, #0x16`) before
  programming the USB PHY register at 0x88E8010. 0x221C8300 is a QFPROM
  fuse (live DTB: qfprom@221c8000, reg 0x221c8000 size 0x1000; offset
  0x300). QFPROM is NOT mapped in UEFI's MMU, so the read faults with a
  second-level translation fault. UsbConfigDxe is the USB device-mode
  configuration driver; it is non-essential for BDS/menu (USB keyboard
  input comes via UsbKbDxe/UsbBusDxe, separate drivers). Fix later: map
  QFPROM in the UEFI memory map (or make the fuse read return a default).
  Per the skip policy, neutralize UsbConfigDxe's entry now.
- CORRECTION to the task brief: FAR/X8 is 0x221C8300 in BOTH photos
  (verified from zoomed crops), not 0x221CB300 — the 'B' was a misread
  of '8'. X10 is 0xFFFFFFFD34BE88000 as printed in both photos.

- ClockDxe: REUSED from build 26 (skipclkpmic, Loop 4 neutralized only:
  `bl 0xa514` at 0xa6bc -> `mov w0, #0`). Already installed in the tree
  as ClockDxe.patched.efi (sha d8a9f849...); verified here, not rebuilt.
- PmicDxeLa: REUSED from build 26 (skipclkpmic, entry neutralized:
  first 8 bytes at 0x1000 -> `mov w0, #0; ret`). Already installed in
  the tree as PmicDxeLa.patched.efi (sha dba32448...); verified here.
- TzDxeLA: REUSED from build 28 (skipqsee, entry neutralized).
  Already installed in the tree as TzDxeLA.patched.efi (sha c0d41142...);
  verified here.
- UFSDxe: REUSED from build 29 (ufsfix, peridot START STOP UNIT patch:
  0xaee0 `mov x1, #1`, 0xaee4 `bl 0xca50`). Already installed in the
  tree as UFSDxe.patched.efi (sha 03db5003...); verified here, NOT
  rebuilt. This is the first test of the real UFS patch (build 29 was
  delivered but untested); the USB fault signature is distinct from the
  UFS assert, so the combined image stays diagnosable.
- UsbConfigDxe: from STOCK, neutralize the module entry point: first 8
  bytes at file offset 0x1000 (AddressOfEntryPoint, .text start;
  PE-verified) `cmp x0,#0; b.eq` (1f0000f1c0050054) -> `mov w0, #0; ret`
  (bytes 00 00 80 52 c0 03 5f d6). The driver returns EFI_SUCCESS
  immediately, installs nothing, registers no callback — so
  UsbFnDwc3Dxe never calls into the fuse-reading function at 0xE508,
  and dispatch continues past the USB stack toward BDS. UsbConfigDxe.inf
  already reads UsbConfigDxe.patched.efi (FILE_GUID
  CD823A4D-7DEC-4531-AE5D-4134FA4127B8), so no .inf change is needed.
- NpaDxe/SPMI stock (verified here).
"""
import hashlib, shutil, os

ROOT = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng'
TOOLS = os.path.join(ROOT, 'chenfeng/tools')
TREE = os.path.join(ROOT, 'Mu-Silicium/Binaries/chenfeng')

CLOCK_TREE = os.path.join(TREE, 'QcomPkg/Drivers/ClockDxe/ClockDxe.patched.efi')
CLOCK_SHA = 'd8a9f849cdfb08377974c8eb8f6680d199ff0c4731fdbb1363287f6c76215b80'
PMIC_TREE = os.path.join(TREE, 'QcomPkg/Drivers/PmicDxe/PmicDxeLa.patched.efi')
PMIC_SHA = 'dba32448874ae2778571f4ebe3ec454004b05e58432c51df30eae226b3a68838'
TZ_TREE = os.path.join(TREE, 'QcomPkg/Drivers/TzDxe/TzDxeLA.patched.efi')
TZ_SHA = 'c0d41142287c2b47bfcd1dfc81674b497cc7d8a673ba77757664b7395a4a35a0'
UFS_TREE = os.path.join(TREE, 'QcomPkg/Drivers/UFSDxe/UFSDxe.patched.efi')
UFS_SHA = '03db5003b24cd56a98931bd3f7e3621b8ae966eedb1a5a63505b419215f3ecbe'
NPA_TREE = os.path.join(TREE, 'QcomPkg/Drivers/NpaDxe/NpaDxe.patched.efi')
SPMI_TREE = os.path.join(TREE, 'QcomPkg/Drivers/SPMIDxe/SPMIDxe.patched.efi')
USB_STOCK = os.path.join(TREE, 'QcomPkg/Drivers/UsbConfigDxe/UsbConfigDxe.efi')
USB_STOCK_SHA = '314e120825c8bf1b04db96d23f20d60a0bbb7b7dc81f963cd8fc6f4babef1ae7'
USB_BACKUP = os.path.join(ROOT, 'chenfeng/drivers-stock-backup/UsbConfigDxe.efi.stock')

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
tz = open(TZ_TREE, 'rb').read()
assert hashlib.sha256(tz).hexdigest() == TZ_SHA, 'TzDxeLA tree sha mismatch (not skipqsee)'
assert tz[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'TzDxeLA entry not neutralized'
print(f'TzDxeLA.patched.efi == skipqsee ({TZ_SHA[:12]}...) OK')
ufs = open(UFS_TREE, 'rb').read()
assert hashlib.sha256(ufs).hexdigest() == UFS_SHA, 'UFSDxe tree sha mismatch (not ufsfix)'
assert ufs[0xaee0:0xaee4] == bytes.fromhex('210080d2'), 'UFSDxe 0xaee0 not mov x1,#1'
assert ufs[0xaee4:0xaee8] == bytes.fromhex('db060094'), 'UFSDxe 0xaee4 not bl 0xca50'
assert ufs[0xaed8:0xaedc] == bytes.fromhex('9f420371'), 'UFSDxe gate cmp w20,#0xd0 missing'
assert ufs[0xaf14:0xaf18] == bytes.fromhex('cf060094'), 'UFSDxe stock bl 0xca50 at 0xaf14 missing'
print(f'UFSDxe.patched.efi == ufsfix ({UFS_SHA[:12]}...) OK')
npa = open(NPA_TREE, 'rb').read()
assert hashlib.sha256(npa).hexdigest().startswith('079100134f16'), 'NpaDxe not stock'
assert npa[0x6570:0x6574] == bytes.fromhex('881500b5'), 'NpaDxe 0x6570 not stock cbnz'
print('NpaDxe.patched.efi == stock OK')
spmi = open(SPMI_TREE, 'rb').read()
assert hashlib.sha256(spmi).hexdigest().startswith('a23a9894'), 'SPMIDxe not stock'
print('SPMIDxe.patched.efi == stock OK')

# --- UsbConfigDxe ---
usb = bytearray(open(USB_STOCK, 'rb').read())
assert hashlib.sha256(usb).hexdigest() == USB_STOCK_SHA, 'UsbConfigDxe stock sha mismatch'
if not os.path.exists(USB_BACKUP):
    shutil.copyfile(USB_STOCK, USB_BACKUP)
    print(f'backed up stock UsbConfigDxe to {USB_BACKUP}')
assert usb[0x1000:0x1008] == bytes.fromhex('1f0000f1c0050054'), 'entry bytes unexpected'
assert usb[0xe520:0xe524] == bytes.fromhex('080140b9'), 'faulting ldr w8,[x8] at 0xe520 missing (not stock?)'
usb[0x1000:0x1008] = bytes.fromhex('00008052c0035fd6')  # mov w0, #0; ret
usb_out = os.path.join(TOOLS, 'UsbConfigDxe.skipusb.efi')
open(usb_out, 'wb').write(usb)
orig = open(USB_STOCK, 'rb').read()
diffs = [i for i, (a, b) in enumerate(zip(orig, usb)) if a != b]
assert all(0x1000 <= i < 0x1008 for i in diffs), f'UsbConfigDxe diff outside entry: {diffs}'
assert usb[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), 'entry bytes wrong after patch'
assert usb[0xe520:0xe524] == bytes.fromhex('080140b9'), 'faulting ldr changed (must stay, only entry is patched)'
print(f'UsbConfigDxe.skipusb.efi sha256 {hashlib.sha256(usb).hexdigest()}')
print('UsbConfigDxe diff: exactly 8 bytes at 0x1000 (entry -> mov w0,#0; ret) OK; 0xe520 ldr untouched OK')

# install into the tree (UsbConfigDxe.inf already reads UsbConfigDxe.patched.efi)
tree_patched = os.path.join(TREE, 'QcomPkg/Drivers/UsbConfigDxe/UsbConfigDxe.patched.efi')
shutil.copyfile(usb_out, tree_patched)
assert hashlib.sha256(open(tree_patched, 'rb').read()).hexdigest() == hashlib.sha256(usb).hexdigest()
print(f'installed UsbConfigDxe.skipusb.efi as {tree_patched}')
print('TREE STATE (build 31): ClockDxe=skipclkpmic PmicDxeLa=skipclkpmic TzDxeLA=skipqsee UFSDxe=ufsfix UsbConfigDxe=skipusb NpaDxe/SPMI=stock')
