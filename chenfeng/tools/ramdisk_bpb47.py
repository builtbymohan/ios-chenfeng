#!/usr/bin/env python3
"""Build 47: re-tag the RamDisk driver self-ID from R46 to R47.

No logic change. Build 46 proved the UFS clocks and power are ON
(NU-HB-GCC all enables set) and the hang is inside hostNop(): after
hostClearUcd() zeroes the UCD, hostNop() sets only byte 3 (task tag),
leaving byte 0 (UPIU transaction code) 0x00 — a NOP OUT requires 0x20,
so the device never responds. Build 47 fixes hostNop() (ucd[0]=0x20 +
NU-NOP-OUT log), adds NU-SUBMIT / NU-POLL-ENTER / NU-SUBMIT-FAIL
instrumentation and a 500k poll bound, and rebuilds the kernel; the
firmware is rebuilt only so the boot log self-identifies as R47.

Replaces every 'UNIXNURAMDISK: R46' with 'UNIXNURAMDISK: R47' (18
strings) and updates the 'Build 46:' header/diagnostic comments to
'Build 47:'. Byte-exact with counts asserted. Refuses to double-patch.
The file is only written after every assertion passes.
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'UNIXNURAMDISK: R47' not in data, 'R47 already present, refusing to double-patch'
assert b'MapFixedPayload' in data, 'build-40 MapFixedPayload missing, refusing to patch'
assert data.count(b'UNIXNURAMDISK: R46') == 18, f'R46 string count {data.count(b"UNIXNURAMDISK: R46")} != 18'
assert data.count(b'UNIXNURAMDISK: R45') == 0, 'stray R45 strings remain'

# 1. Re-tag all R46 self-ID strings.
data = data.replace(b'UNIXNURAMDISK: R46', b'UNIXNURAMDISK: R47')

# 2. Update the Build-46 comments to Build 47.
n46 = data.count(b'Build 46:')
assert n46 >= 4, f'Build 46: comment count {n46} < 4'
data = data.replace(b'Build 46:', b'Build 47:')
assert data.count(b'Build 46:') == 0, 'stray Build 46: comments remain'
old_diag = b'  // Build 47: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43/R44/R45). Print the first bytes at the'
assert data.count(old_diag) == 1, f'diagnostic comment count {data.count(old_diag)}'
data = data.replace(old_diag, b'  // Build 47: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43/R44/R45/R46). Print the first bytes at the', 1)

# 3. Assertions: new content present, old content gone, logic untouched.
assert data.count(b'UNIXNURAMDISK: R47') == 18, f'R47 string count wrong ({data.count(b"UNIXNURAMDISK: R47")})'
assert data.count(b'UNIXNURAMDISK: R46') == 0, 'stray R46 strings remain'
assert data.count(b'UNIXNURAMDISK: R47 fixed payload at') == 1, 'R47 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R47 fixed payload not FAT') == 1, 'R47 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R47 fixed payload not mapped') == 1, 'R47 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R47 reserve') == 1, 'R47 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R47 AddMemorySpace') == 1, 'R47 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R47 SetMemorySpaceAttributes') == 1, 'R47 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R47 GCD verify') == 1, 'R47 GCD verify line missing'
assert data.count(b'R47 scanned') == 1, 'R47 scan summary line missing'
assert data.count(b'UNIXNURAMDISK: R47 base') == 1, 'R47 base dump missing'
assert data.count(b'UNIXNURAMDISK: R47 sig') == 1, 'R47 sig dump missing'
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'

open(C_PATH, 'wb').write(data)
print('ramdisk_bpb47.py: patched OK')
print(f'  R47 strings: {data.count(b"UNIXNURAMDISK: R47")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}')
