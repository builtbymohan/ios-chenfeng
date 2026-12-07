#!/usr/bin/env python3
"""List FVMAIN files in APRIORI dispatch order for a built FD.

Reuses the nested-FV extraction from verify_fd.py: outer FV -> nested
FV file 9E21FD93 (GUIDed LZMA section) -> decompress -> FVMAIN. Then
finds the DXE APRIORI file (GUID 1BA0062E-C779-4582-8566-336AE8F78F09),
dumps its GUID list in order, and maps each GUID to a driver name via
the .inf FILE_GUIDs in the Binaries tree (falling back to the PE32
basename when the GUID is not in any .inf).
Usage: list_apriori.py <fd_path>
"""
import struct, hashlib, os, sys, lzma

fd_path = sys.argv[1]
fd = open(fd_path, 'rb').read()
assert len(fd) == 0x300000, f'FD size {len(fd):#x} != 0x300000'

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
        break
    off += (total+7) & ~7
assert nested is not None, 'nested FV file not found'
sec_size = int.from_bytes(nested[0:3], 'little')
assert nested[3] == 0x02, 'not a GUIDed section'
payload = nested[22:sec_size]
props = payload[2]
dsize = struct.unpack('<I', payload[3:7])[0]
filt = [{'id': lzma.FILTER_LZMA1, 'dict_size': dsize, 'lc': props % 9,
         'lp': (props//9) % 5, 'pb': props//45}]
d = lzma.LZMADecompressor(format=lzma.FORMAT_RAW, filters=filt)
dec = d.decompress(payload[15:])
fvlen = struct.unpack('<Q', dec[8+0x20:8+0x28])[0]
fvmain = dec[:8+fvlen]
assert fvmain[0x30:0x34] == b'_FVH', 'FVH signature not at 0x30'

# walk FVMAIN files
off = 0x80
files = []  # (guid, type, file_offset, data_offset, data_len)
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
    files.append((guid_str(g), typ, off, doff, total-24 if size != 0xFFFFFF else total-28))
    off += (total+7) & ~7
print(f'FVMAIN files: {len(files)}')

# map GUID -> name from .inf FILE_GUIDs
base = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/Mu-Silicium/Binaries/chenfeng'
names = {}
for root, _, fns in os.walk(base):
    for fn in fns:
        if fn.endswith('.inf'):
            txt = open(os.path.join(root, fn), errors='ignore').read()
            for line in txt.splitlines():
                line = line.strip()
                if line.upper().startswith('FILE_GUID'):
                    guid = line.split('=', 1)[1].strip()
                    base_name = None
                    for l2 in txt.splitlines():
                        if l2.strip().upper().startswith('BASE_NAME'):
                            base_name = l2.split('=', 1)[1].strip()
                            break
                    names[guid.upper()] = base_name or fn
                    break

# find APRIORI file (type 0x03 raw? APRIORI is a raw file, type 0x03... in
# practice it is a file of type EFI_FV_FILETYPE_RAW with the DXE Apriori
# GUID). Its payload is a sequence of 16-byte GUIDs.
APRIORI = '1BA0062E-C779-4582-8566-336AE8F78F09'
ap = None
for g, typ, foff, doff, dlen in files:
    if g == APRIORI:
        ap = (foff, doff, dlen)
        break
if ap is None:
    print('APRIORI file not found; listing FVMAIN files in FV order:')
    for i, (g, typ, foff, doff, dlen) in enumerate(files):
        print(f'{i:3d} {g} type={typ:#04x} {names.get(g, "")}')
    sys.exit(0)
foff, doff, dlen = ap
print(f'APRIORI file @ {foff:#x}, data len {dlen}')
raw = fvmain[doff:doff+dlen]
# raw file: sections; first section is raw data (type 0x19? or 0x10).
# Walk sections like verify_fd.py does and take the first section payload.
o = 0
guids = []
while o + 4 <= len(raw):
    sz = int.from_bytes(raw[o:o+3], 'little')
    t = raw[o+3]
    if sz < 4 or sz > len(raw) - o:
        break
    if t == 0x19:  # EFI_SECTION_RAW
        payload = raw[o+4:o+sz]
        for j in range(0, len(payload) - 15, 16):
            guids.append(guid_str(payload[j:j+16]))
        break
    o += (sz + 3) & ~3
print(f'APRIORI entries: {len(guids)}')
for i, g in enumerate(guids):
    print(f'{i+1:3d} {g} {names.get(g, "")}')
