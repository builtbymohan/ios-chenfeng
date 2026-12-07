#!/usr/bin/env python3
"""Build 43: re-tag the RamDisk driver self-ID from R42 to R43.

No logic change. Build 42's six 'function-*' STRING properties did NOT
fix the kernel panic 'CPU configuration in device tree is invalid'
@AppleARMCPU.cpp:111. Build 43 changes the PAYLOAD (ADT): it replaces
the six function-* strings with the 'no-aic-ipi-required' flag (empty
property) on each CPU node and keeps ONLY 'function-enable_core' --
derived by full disassembly of _validateConfiguration (0x498647c) and
its /cpus helper (0x4986ac4) in kernel.macho (see BUILD-ATTEMPT.md
§6.85). The flag clears [x19+0xe9], which makes the helper skip the
per-cpu loop (so no 'interrupts' and no 12-byte binary function data
is needed) and makes a NULL function-ipi_dispatch /
function-ipi_dispatch_other acceptable -- provided both are ABSENT.
The firmware is rebuilt only so the boot log self-identifies as R43.

Replaces every 'UNIXNURAMDISK: R42' with 'UNIXNURAMDISK: R43' (18
strings) and updates the 'Build 42:' header/diagnostic comments to
'Build 43:'. Byte-exact with counts asserted. Refuses to double-patch.
The file is only written after every assertion passes.
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'UNIXNURAMDISK: R43' not in data, 'R43 already present, refusing to double-patch'
assert b'MapFixedPayload' in data, 'build-40 MapFixedPayload missing, refusing to patch'
assert data.count(b'UNIXNURAMDISK: R42') == 18, f'R42 string count {data.count(b"UNIXNURAMDISK: R42")} != 18'
assert data.count(b'UNIXNURAMDISK: R41') == 0, 'stray R41 strings remain'

# 1. Re-tag all R42 self-ID strings.
data = data.replace(b'UNIXNURAMDISK: R42', b'UNIXNURAMDISK: R43')

# 2. Update the Build-42 comments to Build 43.
n42 = data.count(b'Build 42:')
assert n42 >= 4, f'Build 42: comment count {n42} < 4'
data = data.replace(b'Build 42:', b'Build 43:')
assert data.count(b'Build 42:') == 0, 'stray Build 42: comments remain'
old_diag = b'  // Build 43: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41). Print the first bytes at the'
# The diagnostic comment now reads 'Build 43: ... (was R35/R36/R37/R38/R39/R40/R41)' after step 2;
# extend the history to include R42.
assert data.count(old_diag) == 1, f'diagnostic comment count {data.count(old_diag)}'
data = data.replace(old_diag, b'  // Build 43: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41/R42). Print the first bytes at the', 1)

# 3. Assertions: new content present, old content gone, logic untouched.
assert data.count(b'UNIXNURAMDISK: R43') == 18, f'R43 string count wrong ({data.count(b"UNIXNURAMDISK: R43")})'
assert data.count(b'UNIXNURAMDISK: R42') == 0, 'stray R42 strings remain'
assert data.count(b'UNIXNURAMDISK: R43 fixed payload at') == 1, 'R43 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R43 fixed payload not FAT') == 1, 'R43 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R43 fixed payload not mapped') == 1, 'R43 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R43 reserve') == 1, 'R43 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R43 AddMemorySpace') == 1, 'R43 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R43 SetMemorySpaceAttributes') == 1, 'R43 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R43 GCD verify') == 1, 'R43 GCD verify line missing'
assert data.count(b'R43 scanned') == 1, 'R43 scan summary line missing'
assert data.count(b'UNIXNURAMDISK: R43 base') == 1, 'R43 base dump missing'
assert data.count(b'UNIXNURAMDISK: R43 sig') == 1, 'R43 sig dump missing'
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'

open(C_PATH, 'wb').write(data)
print('ramdisk_bpb43.py: patched OK')
print(f'  R43 strings: {data.count(b"UNIXNURAMDISK: R43")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}')
