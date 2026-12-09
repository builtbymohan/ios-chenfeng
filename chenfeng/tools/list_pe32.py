#!/usr/bin/env python3
"""List PE32s in a build FD's FVMAIN with name, SizeOfImage, entry point,
file size and sha256. Adapted from check28.py's section-aware extraction.
Usage: list_pe32.py <fd_path> [name-substring-filter]
"""
import struct, hashlib, os, sys, lzma

fd_path = sys.argv[1]
filt = sys.argv[2] if len(sys.argv) > 2 else ''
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
assert nested[3] == 0x02
payload = nested[22:sec_size]
props = payload[2]
dsize = struct.unpack('<I', payload[3:7])[0]
filt_lz = [{'id': lzma.FILTER_LZMA1, 'dict_size': dsize, 'lc': props % 9,
         'lp': (props//9) % 5, 'pb': props//45}]
d = lzma.LZMADecompressor(format=lzma.FORMAT_RAW, filters=filt_lz)
dec = d.decompress(payload[15:])
fvlen = struct.unpack('<Q', dec[8+0x20:8+0x28])[0]
fvmain = dec[:8+fvlen]
assert fvmain[0x30:0x34] == b'_FVH'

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

base = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/Mu-Silicium/Binaries/chenfeng'
known = {}
for root, _, fns in os.walk(base):
    for fn in fns:
        if fn.endswith('.efi'):
            p = os.path.join(root, fn)
            known[hashlib.sha256(open(p, 'rb').read()).hexdigest()] = p

rows = []
off = 0x80
idx = 0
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
            tag = known.get(h, '')
            name = os.path.basename(tag) if tag else '(unknown)'
            # PE headers: e_lfanew at 0x3c; optional header at pe+24
            peoff = struct.unpack('<I', pe[0x3c:0x40])[0]
            assert pe[peoff:peoff+4] == b'PE\0\0', f'bad PE sig at {peoff:#x} for {name}'
            opt = peoff + 24
            magic = struct.unpack('<H', pe[opt:opt+2])[0]
            assert magic == 0x20b, f'not PE32+ for {name}'
            entry = struct.unpack('<I', pe[opt+16:opt+20])[0]
            imagebase = struct.unpack('<Q', pe[opt+24:opt+32])[0]
            sizeofimage = struct.unpack('<I', pe[opt+56:opt+60])[0]
            rows.append((idx, guid_str(g), name, len(pe), sizeofimage, entry, imagebase, h[:12]))
    off += (total+7) & ~7
    idx += 1

print(f'{len(rows)} PE32s in FVMAIN')
for r in rows:
    if filt.lower() in r[2].lower() or filt.lower() in r[1].lower():
        print(f'[{r[0]:3}] {r[2]:32} file={r[3]:7} SizeOfImage={r[4]:#08x} entry={r[5]:#06x} ImageBase={r[6]:#x} sha={r[7]} guid={r[1]}')
