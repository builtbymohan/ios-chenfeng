#!/usr/bin/env python3
"""Build 41: re-tag the RamDisk driver self-ID from R40 to R41.

No logic change. Build 40's MapFixedPayload fix worked (the build-40
test video shows the UniXNU menu listing 'UniXNU (chenfeng)' -- the
fixed-address payload at 0xF0000000 was found and the config read).
Build 41 changes only the PAYLOAD (ADT CPU properties + kernel cmdline
cpus=8 bootcpu=7) to fix the kernel panic
'CPU configuration in device tree is invalid' @AppleARMCPU.cpp:111.
The firmware is rebuilt only so the boot log self-identifies as R41.

Replaces every 'UNIXNURAMDISK: R40' with 'UNIXNURAMDISK: R41' (18
strings) and updates the 'Build 40:' header/diagnostic comments to
'Build 41:'. Byte-exact with counts asserted. Refuses to double-patch.
The file is only written after every assertion passes.
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'UNIXNURAMDISK: R41' not in data, 'R41 already present, refusing to double-patch'
assert b'MapFixedPayload' in data, 'build-40 MapFixedPayload missing, refusing to patch'
assert data.count(b'UNIXNURAMDISK: R40') == 18, f'R40 string count {data.count(b"UNIXNURAMDISK: R40")} != 18'
assert data.count(b'UNIXNURAMDISK: R39') == 0, 'stray R39 strings remain'

# 1. Re-tag all R40 self-ID strings.
data = data.replace(b'UNIXNURAMDISK: R40', b'UNIXNURAMDISK: R41')

# 2. Update the Build-40 comments to Build 41.
n40 = data.count(b'Build 40:')
assert n40 >= 4, f'Build 40: comment count {n40} < 4'
data = data.replace(b'Build 40:', b'Build 41:')
assert data.count(b'Build 40:') == 0, 'stray Build 40: comments remain'
old_diag = b'  // Build 41: self-identifying diagnostic (was R35/R36/R37/R38/R39). Print the first bytes at the'
# The diagnostic comment now reads 'Build 41: ... (was R35/R36/R37/R38/R39)' after step 2;
# extend the history to include R40.
assert data.count(old_diag) == 1, f'diagnostic comment count {data.count(old_diag)}'
data = data.replace(old_diag, b'  // Build 41: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40). Print the first bytes at the', 1)

# 3. Assertions: new content present, old content gone, logic untouched.
assert data.count(b'UNIXNURAMDISK: R41') == 18, f'R41 string count wrong ({data.count(b"UNIXNURAMDISK: R41")})'
assert data.count(b'UNIXNURAMDISK: R40') == 0, 'stray R40 strings remain'
assert data.count(b'UNIXNURAMDISK: R41 fixed payload at') == 1, 'R41 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R41 fixed payload not FAT') == 1, 'R41 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R41 fixed payload not mapped') == 1, 'R41 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R41 reserve') == 1, 'R41 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R41 AddMemorySpace') == 1, 'R41 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R41 SetMemorySpaceAttributes') == 1, 'R41 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R41 GCD verify') == 1, 'R41 GCD verify line missing'
assert data.count(b'R41 scanned') == 1, 'R41 scan summary line missing'
assert data.count(b'UNIXNURAMDISK: R41 base') == 1, 'R41 base dump missing'
assert data.count(b'UNIXNURAMDISK: R41 sig') == 1, 'R41 sig dump missing'
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'

open(C_PATH, 'wb').write(data)
print('ramdisk_bpb41.py: patched OK')
print(f'  R41 strings: {data.count(b"UNIXNURAMDISK: R41")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}')
