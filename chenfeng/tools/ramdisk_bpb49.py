#!/usr/bin/env python3
"""Build 49: re-tag the RamDisk driver self-ID from R48 to R49.

No logic change. Build 48 proved the NOP OUT is well-formed and reaches
the device (NU-NOP-OUT ucd0=20 tag=1, doorbell rings, poll returns
Completed), yet the device actively refuses it: NU-NOP-RESULT ocs=6
(ABORTED) rsp=3f 00 00 01 00 00 01 00 00 00 00 00, then panic "bring-up
failed: NOP OUT" @NativeUfs.cpp:3429. The response echoes our task tag,
so the DMA/SMMU/UCD path works; the most likely cause is timing (the
device has not finished initializing after link startup). Build 49
retries the same NOP OUT up to 5 times with increasing delays (0/50/
200/500/1000 ms). The kernel is rebuilt; the firmware is rebuilt only
so the boot log self-identifies as R49.

Replaces every 'UNIXNURAMDISK: R48' with 'UNIXNURAMDISK: R49' (18
strings) and updates the 'Build 48:' header/diagnostic comments to
'Build 49:'. Byte-exact with counts asserted. Refuses to double-patch.
The file is only written after every assertion passes.
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'UNIXNURAMDISK: R49' not in data, 'R49 already present, refusing to double-patch'
assert b'MapFixedPayload' in data, 'build-40 MapFixedPayload missing, refusing to patch'
assert data.count(b'UNIXNURAMDISK: R48') == 18, f'R48 string count {data.count(b"UNIXNURAMDISK: R48")} != 18'
assert data.count(b'UNIXNURAMDISK: R47') == 0, 'stray R47 strings remain'

# 1. Re-tag all R48 self-ID strings.
data = data.replace(b'UNIXNURAMDISK: R48', b'UNIXNURAMDISK: R49')

# 2. Update the Build-48 comments to Build 49.
n48 = data.count(b'Build 48:')
assert n48 >= 4, f'Build 48: comment count {n48} < 4'
data = data.replace(b'Build 48:', b'Build 49:')
assert data.count(b'Build 48:') == 0, 'stray Build 48: comments remain'
old_diag = b'  // Build 49: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43/R44/R45/R46/R47). Print the first bytes at the'
assert data.count(old_diag) == 1, f'diagnostic comment count {data.count(old_diag)}'
data = data.replace(old_diag, b'  // Build 49: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43/R44/R45/R46/R47/R48). Print the first bytes at the', 1)

# 3. Assertions: new content present, old content gone, logic untouched.
assert data.count(b'UNIXNURAMDISK: R49') == 18, f'R49 string count wrong ({data.count(b"UNIXNURAMDISK: R49")})'
assert data.count(b'UNIXNURAMDISK: R48') == 0, 'stray R48 strings remain'
assert data.count(b'UNIXNURAMDISK: R49 fixed payload at') == 1, 'R49 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R49 fixed payload not FAT') == 1, 'R49 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R49 fixed payload not mapped') == 1, 'R49 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R49 reserve') == 1, 'R49 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R49 AddMemorySpace') == 1, 'R49 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R49 SetMemorySpaceAttributes') == 1, 'R49 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R49 GCD verify') == 1, 'R49 GCD verify line missing'
assert data.count(b'R49 scanned') == 1, 'R49 scan summary line missing'
assert data.count(b'UNIXNURAMDISK: R49 base') == 1, 'R49 base dump missing'
assert data.count(b'UNIXNURAMDISK: R49 sig') == 1, 'R49 sig dump missing'
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'

open(C_PATH, 'wb').write(data)
print('ramdisk_bpb49.py: patched OK')
print(f'  R49 strings: {data.count(b"UNIXNURAMDISK: R49")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}')
