#!/usr/bin/env python3
"""Build 44: re-tag the RamDisk driver self-ID from R43 to R44.

No logic change. Build 43's kernel booted past the AppleARMCPU panic
(no-aic-ipi-required escape hatch worked) but now waits at
`peridot: rd=md1 claim=0 slot=1 rootdev=0 ready=0` -- the kernel waits
for md1, which is never created. Diagnosis (BUILD-ATTEMPT.md §6.86):
there is no Data ramdisk in this build, so the kernel's !didRam block
creates no md0 (the ADT has no RAMDisk property and DarwinBoot only
fills one when a ramdisk is actually passed -- Request->Ramdisk is
NULL here); startApfsMdRoot's mdevadd(-1) therefore creates md0, not
md1. Build 44 changes the boot-arg rd=md1 to rd=md0 in board.toml so
the kernel looks for the device startApfsMdRoot actually creates.
The firmware is rebuilt only so the boot log self-identifies as R44.

Replaces every 'UNIXNURAMDISK: R43' with 'UNIXNURAMDISK: R44' (18
strings) and updates the 'Build 43:' header/diagnostic comments to
'Build 44:'. Byte-exact with counts asserted. Refuses to double-patch.
The file is only written after every assertion passes.
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'UNIXNURAMDISK: R44' not in data, 'R44 already present, refusing to double-patch'
assert b'MapFixedPayload' in data, 'build-40 MapFixedPayload missing, refusing to patch'
assert data.count(b'UNIXNURAMDISK: R43') == 18, f'R43 string count {data.count(b"UNIXNURAMDISK: R43")} != 18'
assert data.count(b'UNIXNURAMDISK: R42') == 0, 'stray R42 strings remain'

# 1. Re-tag all R43 self-ID strings.
data = data.replace(b'UNIXNURAMDISK: R43', b'UNIXNURAMDISK: R44')

# 2. Update the Build-43 comments to Build 44.
n43 = data.count(b'Build 43:')
assert n43 >= 4, f'Build 43: comment count {n43} < 4'
data = data.replace(b'Build 43:', b'Build 44:')
assert data.count(b'Build 43:') == 0, 'stray Build 43: comments remain'
old_diag = b'  // Build 44: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42). Print the first bytes at the'
assert data.count(old_diag) == 1, f'diagnostic comment count {data.count(old_diag)}'
data = data.replace(old_diag, b'  // Build 44: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42/R43). Print the first bytes at the', 1)

# 3. Assertions: new content present, old content gone, logic untouched.
assert data.count(b'UNIXNURAMDISK: R44') == 18, f'R44 string count wrong ({data.count(b"UNIXNURAMDISK: R44")})'
assert data.count(b'UNIXNURAMDISK: R43') == 0, 'stray R43 strings remain'
assert data.count(b'UNIXNURAMDISK: R44 fixed payload at') == 1, 'R44 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R44 fixed payload not FAT') == 1, 'R44 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R44 fixed payload not mapped') == 1, 'R44 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R44 reserve') == 1, 'R44 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R44 AddMemorySpace') == 1, 'R44 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R44 SetMemorySpaceAttributes') == 1, 'R44 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R44 GCD verify') == 1, 'R44 GCD verify line missing'
assert data.count(b'R44 scanned') == 1, 'R44 scan summary line missing'
assert data.count(b'UNIXNURAMDISK: R44 base') == 1, 'R44 base dump missing'
assert data.count(b'UNIXNURAMDISK: R44 sig') == 1, 'R44 sig dump missing'
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'

open(C_PATH, 'wb').write(data)
print('ramdisk_bpb44.py: patched OK')
print(f'  R44 strings: {data.count(b"UNIXNURAMDISK: R44")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}')
