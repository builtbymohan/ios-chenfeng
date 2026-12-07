"""Section-aware verification of a built FD: extract nested FVMAIN, match PE32s
against on-disk .efi files, and check ClockDxe/SPMI bytes at the patch offsets.
Usage: verify_fd.py <fd_path> <workdir> <expected_clock_sha> <clock_label>"""
import struct, hashlib, os, sys, lzma

fd_path, workdir, exp_clock_sha, clock_label = sys.argv[1:5]
exp_npa_sha = sys.argv[5] if len(sys.argv) > 5 else None
os.makedirs(workdir, exist_ok=True)
fd = open(fd_path, 'rb').read()
assert len(fd) == 0x300000, f'FD size {len(fd):#x} != 0x300000'
print(f'FD sha256 {hashlib.sha256(fd).hexdigest()}')

def guid_str(b):
    d1, d2, d3 = struct.unpack('<IHH', b[:8])
    return f'{d1:08X}-{d2:04X}-{d3:04X}-{b[8:10].hex().upper()}-{b[10:16].hex().upper()}'

# outer FV: files start at 0x48
off = 0x48
nested = None
while off + 24 <= len(fd):
    g = fd[off:off+16]
    if g == b'\xff'*16:
        break
    typ = fd[off+18]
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
        print(f'nested FV file @ {off:#x} type {typ:#x} size {total:#x}')
        break
    off += (total+7) & ~7
assert nested is not None, 'nested FV file not found'
# GUIDed section: size(3) type(1)=0x02 guid(16) attr(2) -> payload @22
sec_size = int.from_bytes(nested[0:3], 'little')
assert nested[3] == 0x02, f'GUIDed section type {nested[3]:#x}'
payload = nested[22:sec_size]
props = payload[2]
dsize = struct.unpack('<I', payload[3:7])[0]
usize = struct.unpack('<Q', payload[7:15])[0]
filt = [{'id': lzma.FILTER_LZMA1, 'dict_size': dsize, 'lc': props % 9, 'lp': (props//9) % 5, 'pb': props//45}]
d = lzma.LZMADecompressor(format=lzma.FORMAT_RAW, filters=filt)
dec = d.decompress(payload[15:])
# authoritative length: 8-byte prefix + FvLength from the FV header at dec+8.
fvlen = struct.unpack('<Q', dec[8+0x20:8+0x28])[0]
fvmain = dec[:8+fvlen]
excess = dec[8+fvlen:]
assert len(excess) <= 8 and all(b == 0 for b in excess), f'unexpected trailing bytes: {excess.hex()}'
print(f'FVMAIN {len(fvmain)} bytes (FvLength {fvlen}, dropped {len(excess)} trailing 0x00) sha256 {hashlib.sha256(fvmain).hexdigest()[:16]}...')
open(os.path.join(workdir, 'fvmain.bin'), 'wb').write(fvmain)

# walk FVMAIN files (FV header starts at +8 in blob; files start at 0x80)
assert fvmain[0x30:0x34] == b'_FVH', 'FVH signature not at 0x30'
base_off = 0x80
print(f'FVMAIN files start at {base_off:#x}')
off = base_off
files = []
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
    files.append((off, guid_str(g), typ, total, doff))
    off += (total+7) & ~7
print(f'FVMAIN files: {len(files)}')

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

found_clock = found_spmi = found_npa = None
for foff, g, typ, size, doff in files:
    dlen = size-24 if size != 0xFFFFFF else size-28
    for soff, styp, ssize in sections(fvmain, doff, doff+dlen):
        if styp == 0x10:
            pe = fvmain[soff+4:soff+ssize]
            h = hashlib.sha256(pe).hexdigest()
            tag = known.get(h, '')
            if 'ClockDxe' in tag or 'SPMIDxe' in tag or 'NpaDxe' in tag:
                print(f'{g} PE32 sha={h[:12]} == {tag}')
                open(os.path.join(workdir, os.path.basename(tag)), 'wb').write(pe)
                if 'ClockDxe' in tag:
                    found_clock = (h, pe)
                if 'SPMIDxe' in tag:
                    found_spmi = (h, pe)
                if 'NpaDxe' in tag:
                    found_npa = (h, pe)
assert found_clock, 'ClockDxe PE32 not found in FVMAIN'
assert found_clock[0] == exp_clock_sha, f'ClockDxe sha {found_clock[0][:12]} != expected {exp_clock_sha[:12]} ({clock_label})'
print(f'ClockDxe PE32 == {clock_label} ({exp_clock_sha[:12]}...) OK')
assert found_spmi and found_spmi[0].startswith('a23a9894'), f'SPMI not stock: {found_spmi[0][:12] if found_spmi else None}'
print('SPMIDxe PE32 == stock (a23a9894...) OK')
# byte checks inside extracted ClockDxe PE32
pe = found_clock[1]
assert pe[0xa5a0:0xa5a0+4] == bytes.fromhex('fd7bbda9'), '0xa5a0 not stock in built FD'
print('ClockDxe 0xa5a0 stock in built FD OK')
if exp_npa_sha:
    assert found_npa, 'NpaDxe PE32 not found in FVMAIN'
    assert found_npa[0] == exp_npa_sha, f'NpaDxe sha {found_npa[0][:12]} != expected {exp_npa_sha[:12]}'
    print(f'NpaDxe PE32 == expected ({exp_npa_sha[:12]}...) OK')
    chk = found_npa[1][0x6570:0x6574]
    # 0x6570 is NOP (1f2003d5) in the build-21 nocheck variant, stock cbnz
    # (881500b5) otherwise. Accept either; report which (fixes stale assert).
    assert chk in (bytes.fromhex('1f2003d5'), bytes.fromhex('881500b5')), \
        f'NpaDxe 0x6570 unexpected: {chk.hex()}'
    print(f'NpaDxe 0x6570 = {"NOP (nocheck)" if chk.hex()=="1f2003d5" else "stock cbnz"} OK')
print('FD VERIFICATION PASSED')
