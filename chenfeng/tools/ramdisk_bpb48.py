#!/usr/bin/env python3
"""Build 48: re-tag the RamDisk driver self-ID from R47 to R48.

No logic change. Build 47 proved the NOP OUT is submitted correctly
(NU-NOP-OUT ucd0=20 tag=1), the doorbell rings, and the poll loop returns
Completed quickly -- but hostNop() still fails and startApfsMdRoot()
panics "bring-up failed: NOP OUT" @NativeUfs.cpp:3429. The failure is in
hostNop's post-submit validation and neither the OCS nor the response
bytes were ever logged, so the cause was invisible. Build 48 logs the
OCS + full 12-byte response header (NU-NOP-RESULT) and accepts both
0x20 and 0x21 as the NOP response transaction code (the device answers
a NOP OUT with a NOP IN per the UFS spec; the old check demanded 0x20
only). The kernel is rebuilt; the firmware is rebuilt only so the boot
log self-identifies as R48.

Replaces every 'UNIXNURAMDISK: R47' with 'UNIXNURAMDISK: R48' (18
strings) and updates the 'Build 47:' header/diagnostic comments to
'Build 48:'. Byte-exact with counts asserted. Refuses to double-patch.
The file is only written after every assertion passes.
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'UNIXNURAMDISK: R48' not in data, 'R48 already present, refusing to double-patch'
assert b'MapFixedPayload' in data, 'build-40 MapFixedPayload missing, refusing to patch'
assert data.count(b'UNIXNURAMDISK: R47') == 18, f'R47 string count {data.count(b"UNIXNURAMDISK: R47")} != 18'
assert data.count(b'UNIXNURAMDISK: R46') == 0, 'stray R46 strings remain'

# 1. Re-tag all R47 self-ID strings.
data = data.replace(b'UNIXNURAMDISK: R47', b'UNIXNURAMDISK: R48')

# 2. Update the Build-47 comments to Build 48.
n47 = data.count(b'Build 47:')
assert n47 >= 4, f'Build 47: comment count {n47} < 4'
data = data.replace(b'Build 47:', b'Build 48:')
assert data.count(b'Build 47:') == 0, 'stray Build 47: comments remain'
old_diag = b'  // Build 48: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43/R44/R45/R46). Print the first bytes at the'
assert data.count(old_diag) == 1, f'diagnostic comment count {data.count(old_diag)}'
data = data.replace(old_diag, b'  // Build 48: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43/R44/R45/R46/R47). Print the first bytes at the', 1)

# 3. Assertions: new content present, old content gone, logic untouched.
assert data.count(b'UNIXNURAMDISK: R48') == 18, f'R48 string count wrong ({data.count(b"UNIXNURAMDISK: R48")})'
assert data.count(b'UNIXNURAMDISK: R47') == 0, 'stray R47 strings remain'
assert data.count(b'UNIXNURAMDISK: R48 fixed payload at') == 1, 'R48 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R48 fixed payload not FAT') == 1, 'R48 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R48 fixed payload not mapped') == 1, 'R48 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R48 reserve') == 1, 'R48 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R48 AddMemorySpace') == 1, 'R48 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R48 SetMemorySpaceAttributes') == 1, 'R48 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R48 GCD verify') == 1, 'R48 GCD verify line missing'
assert data.count(b'R48 scanned') == 1, 'R48 scan summary line missing'
assert data.count(b'UNIXNURAMDISK: R48 base') == 1, 'R48 base dump missing'
assert data.count(b'UNIXNURAMDISK: R48 sig') == 1, 'R48 sig dump missing'
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'

open(C_PATH, 'wb').write(data)
print('ramdisk_bpb48.py: patched OK')
print(f'  R48 strings: {data.count(b"UNIXNURAMDISK: R48")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}')
