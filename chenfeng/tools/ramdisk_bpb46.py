#!/usr/bin/env python3
"""Build 46: re-tag the RamDisk driver self-ID from R45 to R46.

No logic change. Build 45 proved NativeUfs::start() ran on the expert
device with probe=18 and startApfsMdRoot() entered, then hung inside
hostBringUp before its first log/panic (NU-MD-ENTER printed, no NU-PUB,
no NATIVE_UFS line, no panic). Build 46 adds hostBringUp stage
instrumentation to NativeUfs.cpp (NU-HB-GCC read-only power/clock dump
at entry plus one IOLog line per stage boundary) and rebuilds the
kernel; the firmware is rebuilt only so the boot log self-identifies
as R46.

Replaces every 'UNIXNURAMDISK: R45' with 'UNIXNURAMDISK: R46' (18
strings) and updates the 'Build 45:' header/diagnostic comments to
'Build 46:'. Byte-exact with counts asserted. Refuses to double-patch.
The file is only written after every assertion passes.
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'UNIXNURAMDISK: R46' not in data, 'R46 already present, refusing to double-patch'
assert b'MapFixedPayload' in data, 'build-40 MapFixedPayload missing, refusing to patch'
assert data.count(b'UNIXNURAMDISK: R45') == 18, f'R45 string count {data.count(b"UNIXNURAMDISK: R45")} != 18'
assert data.count(b'UNIXNURAMDISK: R44') == 0, 'stray R44 strings remain'

# 1. Re-tag all R45 self-ID strings.
data = data.replace(b'UNIXNURAMDISK: R45', b'UNIXNURAMDISK: R46')

# 2. Update the Build-45 comments to Build 46.
n45 = data.count(b'Build 45:')
assert n45 >= 4, f'Build 45: comment count {n45} < 4'
data = data.replace(b'Build 45:', b'Build 46:')
assert data.count(b'Build 45:') == 0, 'stray Build 45: comments remain'
old_diag = b'  // Build 46: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43/R44). Print the first bytes at the'
assert data.count(old_diag) == 1, f'diagnostic comment count {data.count(old_diag)}'
data = data.replace(old_diag, b'  // Build 46: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43/R44/R45). Print the first bytes at the', 1)

# 3. Assertions: new content present, old content gone, logic untouched.
assert data.count(b'UNIXNURAMDISK: R46') == 18, f'R46 string count wrong ({data.count(b"UNIXNURAMDISK: R46")})'
assert data.count(b'UNIXNURAMDISK: R45') == 0, 'stray R45 strings remain'
assert data.count(b'UNIXNURAMDISK: R46 fixed payload at') == 1, 'R45 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R46 fixed payload not FAT') == 1, 'R45 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R46 fixed payload not mapped') == 1, 'R45 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R46 reserve') == 1, 'R45 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R46 AddMemorySpace') == 1, 'R45 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R46 SetMemorySpaceAttributes') == 1, 'R45 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R46 GCD verify') == 1, 'R45 GCD verify line missing'
assert data.count(b'R46 scanned') == 1, 'R46 scan summary line missing'
assert data.count(b'UNIXNURAMDISK: R46 base') == 1, 'R45 base dump missing'
assert data.count(b'UNIXNURAMDISK: R46 sig') == 1, 'R45 sig dump missing'
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'

open(C_PATH, 'wb').write(data)
print('ramdisk_bpb46.py: patched OK')
print(f'  R46 strings: {data.count(b"UNIXNURAMDISK: R46")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}')
