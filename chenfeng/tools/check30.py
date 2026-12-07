#!/usr/bin/env python3
"""Section-aware verification of the build-30 FD (direct-write diagnostic).
Extract nested FVMAIN, match PE32s against on-disk .efi files, and check
the build-30 driver states:
  ClockDxe   = clkwrites (Loop 4 -> writes stub at 0x1e900, 0xa5a0 stock)
  PmicDxeLa  = STOCK (entry NOT neutralized — the SPMI transfer must run)
  UFSDxe     = skipufs (entry neutralized, proven in builds 27/28)
  TzDxeLA    = skipqsee (entry neutralized)
  NpaDxe/SPMI = stock
Usage: check30.py <fd_path> <workdir>"""
import struct, hashlib, os, sys, lzma

fd_path, workdir = sys.argv[1:3]
os.makedirs(workdir, exist_ok=True)
fd = open(fd_path, 'rb').read()
assert len(fd) == 0x300000, f'FD size {len(fd):#x} != 0x300000'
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

base = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/Mu-Silicium/Binaries/chenfeng'
known = {}
for root, _, fns in os.walk(base):
    for fn in fns:
        if fn.endswith('.efi'):
            p = os.path.join(root, fn)
            known[hashlib.sha256(open(p, 'rb').read()).hexdigest()] = p

off = 0x80
pes = {}  # basename -> (sha, bytes)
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
            if tag:
                pes[os.path.basename(tag)] = (h, pe)
    off += (total+7) & ~7

EXPECT = {
    'ClockDxe.patched.efi': ('e9295a5ff4cad0c324d3a36995d83df548cd2c4c1e68288cbbc02c208cb0c504', 'clkwrites'),
    'SPMIDxe.patched.efi': ('a23a9894f445fcf5ad8579c0658f6ac26171fd84dcd8d8bc078fabd6edbcebf7', 'stock'),
    'NpaDxe.patched.efi': ('079100134f1614e37f83913243c2c9f69a99324b3eb2771131394d50869fa8c1', 'stock'),
    'PmicDxeLa.patched.efi': ('67477c7519d9594bf4dee5ca6d191b9620470afcc0a2e9e488526d49da0ade35', 'stock'),
    'UFSDxe.patched.efi': ('9b1617fede44003f0813a87f8bde95bf0bb04e30c49edc6343f36c64e22d7c04', 'skipufs'),
    'TzDxeLA.patched.efi': ('c0d41142287c2b47bfcd1dfc81674b497cc7d8a673ba77757664b7395a4a35a0', 'skipqsee'),
}
for name, (exp, label) in EXPECT.items():
    assert name in pes, f'{name} PE32 not found in FVMAIN'
    h, pe = pes[name]
    assert h == exp, f'{name} sha {h[:12]} != expected {exp[:12]} ({label})'
    print(f'{name} PE32 == {label} ({h[:12]}...) OK')

clk = pes['ClockDxe.patched.efi'][1]
assert clk[0xa5a0:0xa5a0+4] == bytes.fromhex('fd7bbda9'), 'ClockDxe 0xa5a0 not stock'
assert clk[0xa6bc:0xa6bc+4] == bytes.fromhex('91500094'), 'ClockDxe 0xa6bc not bl 0x1e900'
assert clk[0x1e900:0x1e904] == bytes.fromhex('e007bda9'), 'ClockDxe stub head not stp'
assert clk[0x1e978:0x1e978+14] == b'   clk writes\x00', 'ClockDxe fmtW missing'
assert clk[0x1e920:0x1e924] == bytes.fromhex('c093ff97'), 'ClockDxe stub bl not -> DebugPrint 0x3820'
print('ClockDxe 0xa5a0 stock, 0xa6bc bl 0x1e900, stub + fmtW present OK')
npa = pes['NpaDxe.patched.efi'][1]
assert npa[0x6570:0x6574] == bytes.fromhex('881500b5'), 'NpaDxe 0x6570 not stock cbnz'
print('NpaDxe 0x6570 stock cbnz OK')
pmic = pes['PmicDxeLa.patched.efi'][1]
assert pmic[0x1000:0x1008] == bytes.fromhex('1f0000f1c0050054'), 'PmicDxeLa entry not STOCK (must run the SPMI transfer)'
print('PmicDxeLa entry == stock cmp x0,#0; b.eq OK (not neutralized)')
for name in ('UFSDxe.patched.efi', 'TzDxeLA.patched.efi'):
    pe = pes[name][1]
    assert pe[0x1000:0x1008] == bytes.fromhex('00008052c0035fd6'), f'{name} entry not neutralized'
    print(f'{name} entry == mov w0,#0; ret OK')
print('FD VERIFICATION PASSED')
