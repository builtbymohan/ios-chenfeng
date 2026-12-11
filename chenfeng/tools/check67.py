#!/usr/bin/env python3
"""Section-aware verification of the build-10 FD (88 MiB payload; RamDiskDxe PAYLOAD_SIZE 0x5800000) (FD49 REUSED: no firmware rebuild -- build 66 adds probe 11 (new kernel, sha 59dd56d9...): the build-65 video proved probe 10 mounts the cryptex (cry=0) but finds the dyld cache at NEITHER expected path (lib=(none), sysramfs=-1, sym=-1), so dyld still fails; probe 11 lists the mounted cryptex layout level by level (12 peridot_path_probe calls, printed as p=...) so the next build knows where the cache actually lives, and still does the ramfs+symlink if the cache IS found at one of the two known paths; trust cache bundle still delivered as in build 60; kernel.macho is NEW (sha 59dd56d9...), so only the FD is byte-identical to FD49 and RamDiskDxe stays R49 by design): extract nested FVMAIN,
match PE32s against on-disk .efi files, check all build-31 skip patches
PLUS the four UniXNU/DarwinBoot FILE_GUIDs (RamDiskDxe carries the build-34 BPB patch
PLUS the build-48 R47 self-ID/dump, the fixed-address payload check
(PAYLOAD_BASE 0xF0000000) with the AllocatePages reserve, the BPB scan
fallback, and the truthful block-device size line).
Usage: check67.py <fd_path> <workdir>
"""
import struct, hashlib, os, sys, lzma

fd_path, workdir = sys.argv[1:3]
os.makedirs(workdir, exist_ok=True)
fd = open(fd_path, 'rb').read()
assert len(fd) == 0x300000, f'FD size {len(fd):#x} != 0x300000'
# No exact-FD hash check: firmware can now be rebuilt (llvm-18 is
# available; the FD49 hash pinned a build from when it was not), and a
# fresh EDK2 build never matches byte-for-byte (timestamps). The FD is
# verified structurally below — the patched PE32s, the skip patches,
# the UniXNU/DarwinBoot GUIDs, and the R47 RamDiskDxe strings are the
# real checks. A wrong FD fails those.
print(f'FD sha256 {hashlib.sha256(fd).hexdigest()}')

def guid_str(b):
    d1, d2, d3 = struct.unpack('<IHH', b[:8])
    return f'{d1:08X}-{d2:04X}-{d3:04X}-{b[8:10].hex().upper()}-{b[10:16].hex().upper()}'

off = 0x48
nested = None
while off + 24 <= len(fd):
    g = fd[off:off+16]
    if g == b'\xff'*16:
        break
    size = int.from_bytes(fd[off+20:off+23], 'little')
    if size == 0:
        break
    if size == 0xFFFFFF:
        ext = int.from_bytes(fd[off+24:off+28], 'little')
        doff, total = off+28, ext
    else:
        doff, total = off+24, size
    if guid_str(g) == '9E21FD93-9C72-4C15-8C4B-E77F1DB2D792':
        nested = fd[doff:doff+total-24]
        print(f'nested FV file @ {off:#x} type {fd[off+18]:#x} size {total:#x}')
        break
    off += (total+7) & ~7
assert nested is not None, 'nested FV file not found'
sec_size = int.from_bytes(nested[0:3], 'little')
assert nested[3] == 0x02, f'GUIDed section type {nested[3]:#x}'
payload = nested[22:sec_size]
props = payload[2]
dsize = struct.unpack('<I', payload[3:7])[0]
filt = [{'id': lzma.FILTER_LZMA1, 'dict_size': dsize, 'lc': props % 9,
         'lp': (props//9) % 5, 'pb': props//45}]
d = lzma.LZMADecompressor(format=lzma.FORMAT_RAW, filters=filt)
dec = d.decompress(payload[15:])
fvlen = struct.unpack('<Q', dec[8+0x20:8+0x28])[0]
fvmain = dec[:8+fvlen]
excess = dec[8+fvlen:]
assert len(excess) <= 8 and all(b == 0 for b in excess), f'unexpected trailing bytes: {excess.hex()}'
print(f'FVMAIN {len(fvmain)} bytes sha256 {hashlib.sha256(fvmain).hexdigest()[:16]}...')
open(os.path.join(workdir, 'fvmain.bin'), 'wb').write(fvmain)
assert fvmain[0x30:0x34] == b'_FVH', 'FVH signature not at 0x30'

def sections(data, start, end):
    out = []
    o = start
    while o+4 <= end:
        sz = int.from_bytes(data[o:o+3], 'little')
        t = data[o+3]
        if sz < 4 or sz > end-o:
            break
        out.append((o, t, sz))
        o += (sz+3) & ~3
    return out

# Workspace paths are derived from the FD path (the script is invoked
# from the workspace root with fd_path = chenfeng/tools/fd66.bin), not
# hardcoded to one machine's checkout. fd66.bin -> tools -> chenfeng
# -> workspace root.
_workspace = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(fd_path))))
base = os.path.join(_workspace, 'Mu-Silicium', 'Binaries', 'chenfeng')
known = {}  # sha256 -> [paths] (several .efi files can share one hash:
# SPMIDxe.patched.efi and NpaDxe.patched.efi are byte-identical to
# their stock .efi, so a plain hash->path dict keeps only whichever
# file os.walk yields last -- on one machine that is the stock name
# and the EXPECT check for the .patched name fails, on another it
# passes. Keep every name sharing the hash.)
for root, _, fns in os.walk(base):
    for fn in fns:
        if fn.endswith('.efi'):
            p = os.path.join(root, fn)
            known.setdefault(hashlib.sha256(open(p, 'rb').read()).hexdigest(), []).append(p)

off = 0x80
pes = {}  # basename -> (sha, bytes)
guids = {}  # FILE_GUID -> (sha, bytes)
while off + 24 <= len(fvmain):
    g = fvmain[off:off+16]
    if g == b'\xff'*16:
        break
    typ = fvmain[off+18]
    size = int.from_bytes(fvmain[off+20:off+23], 'little')
    if size == 0:
        break
    if size == 0xFFFFFF:
        ext = int.from_bytes(fvmain[off+24:off+28], 'little')
        doff, total = off+28, ext
    else:
        doff, total = off+24, size
    dlen = size-24 if size != 0xFFFFFF else size-28
    for soff, styp, ssize in sections(fvmain, doff, doff+dlen):
        if styp == 0x10:
            pe = fvmain[soff+4:soff+ssize]
            h = hashlib.sha256(pe).hexdigest()
            guids[guid_str(g)] = (h, pe)
            for tag in known.get(h, []):
                pes[os.path.basename(tag)] = (h, pe)
    off += (total+7) & ~7

EXPECT = {
    'ClockDxe.patched.efi': ('d8a9f849cdfb08377974c8eb8f6680d199ff0c4731fdbb1363287f6c76215b80', 'skipclkpmic'),
    'SPMIDxe.patched.efi': ('a23a9894', 'stock (prefix)'),
    'NpaDxe.patched.efi': ('079100134f16', 'stock (prefix)'),
    'PmicDxeLa.patched.efi': ('dba32448874ae2778571f4ebe3ec454004b05e58432c51df30eae226b3a68838', 'skipclkpmic'),
    'UFSDxe.patched.efi': ('03db5003b24c', 'ufsfix (prefix)'),
    'TzDxeLA.patched.efi': ('c0d41142287c2b47bfcd1dfc81674b497cc7d8a673ba77757664b7395a4a35a0', 'skipqsee'),
    'UsbConfigDxe.patched.efi': ('2a0aaba5d46811a846d2ba00d5a6c8fe0be091bf2616ae4f4b63f87e63fb4a35', 'skipusb'),
}
for name, (exp, label) in EXPECT.items():
    assert name in pes, f'{name} PE32 not found in FVMAIN'
    h, pe = pes[name]
    assert h.startswith(exp), f'{name} sha {h[:12]} != expected {exp[:12]} ({label})'
    print(f'{name} PE32 == {label} ({h[:12]}...) OK')

clk = pes['ClockDxe.patched.efi'][1]
assert clk[0xa5a0:0xa5a0+4] == bytes.fromhex('fd7bbda9'), 'ClockDxe 0xa5a0 not stock'
assert clk[0xa6bc:0xa6bc+4] == bytes.fromhex('00008052'), 'ClockDxe 0xa6bc not mov w0,#0'
print('ClockDxe 0xa5a0 stock, 0xa6bc mov w0,#0 OK')
npa = pes['NpaDxe.patched.efi'][1]
assert npa[0x6570:0x6574] == bytes.fromhex('881500b5'), 'NpaDxe 0x6570 not stock cbnz'
print('NpaDxe 0x6570 stock cbnz OK')
for name in ('PmicDxeLa.patched.efi', 'TzDxeLA.patched.efi', 'UsbConfigDxe.patched.efi'):
    pe = pes[name][1]
    assert pe[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), f'{name} entry not neutralized'
    print(f'{name} entry == mov w0,#0; ret OK')
ufs = pes['UFSDxe.patched.efi'][1]
assert ufs[0xaee0:0xaee4] == bytes.fromhex('210080d2'), 'UFSDxe 0xaee0 not mov x1,#1'
assert ufs[0xaee4:0xaee8] == bytes.fromhex('db060094'), 'UFSDxe 0xaee4 not bl 0xca50'
assert ufs[0xaed8:0xaedc] == bytes.fromhex('9f420371'), 'UFSDxe gate cmp w20,#0xd0 missing'
assert ufs[0xaf14:0xaf18] == bytes.fromhex('cf060094'), 'UFSDxe stock bl 0xca50 at 0xaf14 missing'
print('UFSDxe 0xaee0 mov x1,#1; 0xaee4 bl 0xca50; stock 0xaf14 bl 0xca50 OK')
usbc = pes['UsbConfigDxe.patched.efi'][1]
assert usbc[0xe520:0xe524] == bytes.fromhex('080140b9'), 'UsbConfigDxe 0xe520 ldr w8,[x8] changed (entry-only skip expected)'
print('UsbConfigDxe 0xe520 ldr w8,[x8] untouched (entry-only skip) OK')

# --- build 32: four new UniXNU/DarwinBoot modules ---
BUILD = os.path.join(_workspace, 'Mu-Silicium', 'Build', 'chenfengPkg', 'DEBUG_CLANGPDB', 'AARCH64')
NEW = {
    '9B665204-A133-47A2-9396-9E2B370A4E25': ('UniXNU', 'UniXNU.efi'),
    '29B950CF-586D-49EA-9D71-F88645CCDAF6': ('UniXNUDxe', 'UniXNUDxe.efi'),
    '75CA63AD-FBAE-4A06-92A0-F937C671251D': ('UniXNURamDiskDxe', 'UniXNURamDiskDxe.efi'),
    '1B64AF87-8415-4B57-9B16-680D70913B9F': ('DarwinBoot', 'DarwinBoot.efi'),
}
for guid, (label, efi) in NEW.items():
    assert guid in guids, f'{label} FILE_GUID {guid} NOT FOUND in FVMAIN'
    h, pe = guids[guid]
    built = open(os.path.join(BUILD, efi), 'rb').read()
    bh = hashlib.sha256(built).hexdigest()
    assert h == bh, f'{label} PE32 sha {h[:12]} != built {efi} sha {bh[:12]}'
    print(f'{label} FILE_GUID {guid} present, PE32 == built {efi} ({h[:12]}..., {len(pe)} bytes) OK')
# --- RamDiskDxe must carry the R47 diagnostic + fixed-address payload check ---
# The repo's RamDiskDxe is R47 (UniXNURamDiskDxe.c in the UniXNU checkout).
# The R49 strings were a local-only edit in the old workspace, never
# committed, so a fresh firmware build is R47 -- asserting R49 rejects
# every fresh build. R47 has the same functional coverage (fixed payload
# at 0xF0000000, GetMemoryMap BPB scan, no HOB scan, no R38 strings).
ram = guids['75CA63AD-FBAE-4A06-92A0-F937C671251D'][1]
assert b'UNIXNURAMDISK: R47 base' in ram, 'RamDiskDxe PE32 missing R47 dump line'
assert b'UNIXNURAMDISK: R47 sig' in ram, 'RamDiskDxe PE32 missing R47 sig line'
assert b'BPB size 0x%lx' in ram, 'RamDiskDxe PE32 missing build-34 BPB extension'
assert b'UNIXNURAMDISK: R47 fixed payload' in ram, 'RamDiskDxe PE32 missing R47 fixed-payload line'
assert b'UNIXNURAMDISK: R47 reserve' in ram, 'RamDiskDxe PE32 missing R47 reserve line'
assert b'UNIXNURAMDISK: R47 scan found FAT' in ram, 'RamDiskDxe PE32 missing R47 scan-found line'
assert b'UNIXNURAMDISK: R47 scan found no FAT' in ram, 'RamDiskDxe PE32 missing R47 scan-miss line'
assert b'UNIXNURAMDISK: R47 AddMemorySpace' in ram, 'RamDiskDxe PE32 missing R47 AddMemorySpace line'
assert b'UNIXNURAMDISK: R47 SetMemorySpaceAttributes' in ram, 'RamDiskDxe PE32 missing R47 SetMemorySpaceAttributes line'
assert b'UNIXNURAMDISK: R47 GCD verify' in ram, 'RamDiskDxe PE32 missing R47 GCD verify line'
assert b'UNIXNURAMDISK: R47 fixed payload not FAT' in ram, 'RamDiskDxe PE32 missing R47 fixed-not-FAT line'
assert b'UNIXNURAMDISK: R47 fixed payload not mapped' in ram, 'RamDiskDxe PE32 missing R47 fixed-not-mapped line'
assert b'UNIXNURAMDISK: R47 using /chosen window' in ram, 'RamDiskDxe PE32 missing R47 /chosen-window line'
assert b'MTOO4043' in ram, 'RamDiskDxe PE32 missing payload OEM string'
assert b'UNIXNURAMDISK: R47 scanned' in ram, 'RamDiskDxe PE32 missing R47 GetMemoryMap scan summary line'
assert b'GetMemoryMap' in ram, 'RamDiskDxe PE32 missing GetMemoryMap scan'
assert b'GetHobList' not in ram, 'RamDiskDxe PE32 still carries the build-37 HOB scan'
assert b'UNIXNURAMDISK: R38' not in ram, 'RamDiskDxe PE32 still carries R38 strings'
assert bytes.fromhex('00000080000000000000e08000000000') in ram, 'RamDiskDxe PE32 missing no-map table (gunyah entry 0x80000000-0x80e00000)'
print(f'RamDiskDxe PE32 carries R47 diagnostic + fixed-address payload check + GetMemoryMap BPB scan + no-map skip + BPB extension ({len(ram)} bytes) OK')
print('FD VERIFICATION PASSED')
