#!/usr/bin/env python3
"""Check the UFSDxe PE32 inside a built FD's FVMAIN (extracted by
verify_fd.py into <workdir>/fvmain.bin): find the PE32 whose file GUID is
UFSDxe's (0D35CD8E-97EA-4F9A-96AF-0F0D89F76567, the GUID in the build-26
photo's assert line) and assert its sha256 matches the patched UFSDxe
file and its entry point is mov w0,#0; ret.
Usage: check_ufs_fd.py <fvmain.bin> <expected_ufs_sha>"""
import struct, hashlib, sys

fvmain_path, exp_sha = sys.argv[1:3]
UFS_GUID = '0D35CD8E-97EA-4F9A-96AF-0F0D89F76567'
fvmain = open(fvmain_path, 'rb').read()
assert fvmain[0x30:0x34] == b'_FVH', 'FVH signature not at 0x30'

def guid_str(b):
    d1, d2, d3 = struct.unpack('<IHH', b[:8])
    return f'{d1:08X}-{d2:04X}-{d3:04X}-{b[8:10].hex().upper()}-{b[10:16].hex().upper()}'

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

off = 0x80
found = None
while off + 24 <= len(fvmain):
    g = fvmain[off:off+16]
    if g == b'\xff'*16:
        break
    size = int.from_bytes(fvmain[off+20:off+23], 'little')
    if size == 0:
        break
    if size == 0xFFFFFF:
        ext = int.from_bytes(fvmain[off+24:off+28], 'little')
        doff, total = off+28, ext
    else:
        doff, total = off+24, size
    dlen = size-24 if size != 0xFFFFFF else size-28
    if guid_str(g) == UFS_GUID:
        for soff, styp, ssize in sections(fvmain, doff, doff+dlen):
            if styp == 0x10:
                pe = fvmain[soff+4:soff+ssize]
                found = pe
    off += (total+7) & ~7
assert found is not None, 'UFSDxe file (GUID 0D35CD8E...) not found in FVMAIN'
h = hashlib.sha256(found).hexdigest()
assert h == exp_sha, f'UFSDxe PE32 sha {h[:12]} != expected {exp_sha[:12]}'
print(f'UFSDxe PE32 found, file GUID {UFS_GUID}, sha {exp_sha[:12]}... OK')
assert found[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), \
    f'UFSDxe entry not mov w0,#0; ret: {found[0x1000:0x1008].hex()}'
print('UFSDxe entry in built FD = mov w0,#0; ret OK')
print('UFS FD CHECK PASSED')
