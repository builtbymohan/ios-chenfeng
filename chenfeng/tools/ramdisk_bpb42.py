#!/usr/bin/env python3
"""Build 42: re-tag the RamDisk driver self-ID from R41 to R42.

No logic change. Build 41's ADT completion (cpu-id, frequencies,
per-core compatible, cpus=8 bootcpu=7) did NOT fix the kernel panic
'CPU configuration in device tree is invalid' @AppleARMCPU.cpp:111.
Build 42 changes the PAYLOAD (ADT): it adds the six 'function-*'
properties AppleARMCPU::_validateConfiguration actually reads
(function-cpu_idle, function-platform_cache, function-ipi_dispatch,
function-ipi_dispatch_other, function-enable_core, function-error_handler)
to each CPU node, plus 'max_cpus' to /cpus -- derived by disassembly of
kernel.macho (see BUILD-ATTEMPT.md §6.84). The firmware is rebuilt only
so the boot log self-identifies as R42.

Replaces every 'UNIXNURAMDISK: R41' with 'UNIXNURAMDISK: R42' (18
strings) and updates the 'Build 41:' header/diagnostic comments to
'Build 42:'. Byte-exact with counts asserted. Refuses to double-patch.
The file is only written after every assertion passes.
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'UNIXNURAMDISK: R42' not in data, 'R42 already present, refusing to double-patch'
assert b'MapFixedPayload' in data, 'build-40 MapFixedPayload missing, refusing to patch'
assert data.count(b'UNIXNURAMDISK: R41') == 18, f'R41 string count {data.count(b"UNIXNURAMDISK: R41")} != 18'
assert data.count(b'UNIXNURAMDISK: R40') == 0, 'stray R40 strings remain'

# 1. Re-tag all R41 self-ID strings.
data = data.replace(b'UNIXNURAMDISK: R41', b'UNIXNURAMDISK: R42')

# 2. Update the Build-41 comments to Build 42.
n41 = data.count(b'Build 41:')
assert n41 >= 4, f'Build 41: comment count {n41} < 4'
data = data.replace(b'Build 41:', b'Build 42:')
assert data.count(b'Build 41:') == 0, 'stray Build 41: comments remain'
old_diag = b'  // Build 42: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40). Print the first bytes at the'
# The diagnostic comment now reads 'Build 42: ... (was R35/R36/R37/R38/R39/R40)' after step 2;
# extend the history to include R41.
assert data.count(old_diag) == 1, f'diagnostic comment count {data.count(old_diag)}'
data = data.replace(old_diag, b'  // Build 42: self-identifying diagnostic (was R35/R36/R37/R38/R39/R40/R41). Print the first bytes at the', 1)

# 3. Assertions: new content present, old content gone, logic untouched.
assert data.count(b'UNIXNURAMDISK: R42') == 18, f'R42 string count wrong ({data.count(b"UNIXNURAMDISK: R42")})'
assert data.count(b'UNIXNURAMDISK: R41') == 0, 'stray R41 strings remain'
assert data.count(b'UNIXNURAMDISK: R42 fixed payload at') == 1, 'R42 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R42 fixed payload not FAT') == 1, 'R42 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R42 fixed payload not mapped') == 1, 'R42 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R42 reserve') == 1, 'R42 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R42 AddMemorySpace') == 1, 'R42 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R42 SetMemorySpaceAttributes') == 1, 'R42 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R42 GCD verify') == 1, 'R42 GCD verify line missing'
assert data.count(b'R42 scanned') == 1, 'R42 scan summary line missing'
assert data.count(b'UNIXNURAMDISK: R42 base') == 1, 'R42 base dump missing'
assert data.count(b'UNIXNURAMDISK: R42 sig') == 1, 'R42 sig dump missing'
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'

open(C_PATH, 'wb').write(data)
print('ramdisk_bpb42.py: patched OK')
print(f'  R42 strings: {data.count(b"UNIXNURAMDISK: R42")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}')
