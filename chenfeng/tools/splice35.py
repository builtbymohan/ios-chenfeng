#!/usr/bin/env python3
"""Splice the build-35 FD into a copy of boot.img.ramdiskfix (which holds the build-34 FD) at kernel offset 4096+0xC0, then independently re-parse.
Usage: splice35.py <fd35_path> <out_image_path>"""
import struct, hashlib, sys

fd_path, out_path = sys.argv[1:3]
BASE = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/out/chenfeng/ipados-17.7.11-21H461/chenfeng/boot/boot.img.ramdiskfix'
FD34 = 'b45b90d3949345fbd2b4f62c53ef018dca772286c180c07c7f4d34ad7dff2a4f'
KOFF = 4096 + 0xC0

base = open(BASE, 'rb').read()
fd = open(fd_path, 'rb').read()
assert len(base) == 70266880, f'base size {len(base)}'
assert hashlib.sha256(base).hexdigest() == 'f7d333137091c6fb877f7e133c1afa6eaaecac82bca149fb4b676674fe3fa069', 'base is not boot.img.ramdiskfix'
assert len(fd) == 0x300000
old = base[KOFF:KOFF+0x300000]
assert hashlib.sha256(old).hexdigest() == FD34, 'replaced region is not build-34 FD'
img = bytearray(base)
img[KOFF:KOFF+0x300000] = fd
open(out_path, 'wb').write(bytes(img))
print(f'wrote {out_path} size {len(img)} sha256 {hashlib.sha256(bytes(img)).hexdigest()}')

# independent re-parse (same checks as splice_verify.py)
d = open(out_path, 'rb').read()
assert d[:8] == b'ANDROID!', 'ANDROID! magic'
ksize = struct.unpack_from('<I', d, 0x08)[0]
rsize = struct.unpack_from('<I', d, 0x0c)[0]
hsize = struct.unpack_from('<I', d, 0x14)[0]
hver = struct.unpack_from('<I', d, 0x28)[0]
osver = struct.unpack_from('<I', d, 0x2c)[0]
assert hver == 4 and hsize == 0x630 and osver == 0, f'ver={hver} hsize={hsize:#x} osver={osver:#x}'
assert ksize == 0x301a64 and rsize == 0x4000000, f'kernel_size={ksize:#x} ramdisk_size={rsize:#x}'
assert len(d) == 4096 + ((ksize + 4095)//4096)*4096 + rsize, 'layout size mismatch'
k = d[4096:4096+0x40]
code0, code1 = struct.unpack_from('<II', k, 0)
text_off, image_size, flags = struct.unpack_from('<QQQ', k, 0x08)
assert code0 == 0x10000601 and code1 == 0x1400000f, f'code {code0:#x} {code1:#x}'
assert text_off == 0 and image_size == 0x3000c0 and flags == 0xa, f'text_off={text_off:#x} image_size={image_size:#x} flags={flags:#x}'
assert k[0x38:0x3c] == b'ARMd', 'ARMd magic'
print('boot header v4 OK; Image header text_offset=0 image_size=0x3000c0 flags=0xa ARMd OK')
assert d[4096:4096+0xC0] == base[4096:4096+0xC0], 'shim differs'
assert hashlib.sha256(d[KOFF:KOFF+0x300000]).hexdigest() == hashlib.sha256(fd).hexdigest(), 'FD region mismatch'
assert d[4096+0x3000C0:4096+0x3000C0+4] == bytes.fromhex('d00dfeed'), 'DTB magic'
dtb_total = struct.unpack_from('>I', d, 4096+0x3000C0+4)[0]
assert dtb_total == 0x19a4 == ksize - 0x3000C0, f'dtb totalsize {dtb_total:#x}'
assert d[4096+0x301a64:] == base[4096+0x301a64:], 'ramdisk/tail differs'
assert d[:KOFF] == base[:KOFF] and d[KOFF+0x300000:] == base[KOFF+0x300000:], 'bytes outside FD differ'
print('shim OK; FD region OK; DTB magic + totalsize OK; ramdisk OK; identical outside FD OK')
print('BOOTIMG VERIFICATION PASSED')
