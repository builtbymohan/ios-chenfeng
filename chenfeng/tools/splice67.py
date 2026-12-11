#!/usr/bin/env python3
"""Assemble build 66 (probe 11: level-by-level layout map of the mounted cryptex -- the build-65 video proved probe 10 mounts the cryptex (cry=0) but finds the dyld cache at NEITHER expected path (lib=(none), sysramfs=-1, sym=-1), so dyld still fails; probe 11 probes 12 paths under the mount and prints them as p=... so the next build knows where the cache actually lives, and still does the ramfs+symlink if the cache IS found at one of the two known paths. EXPECTED: probe11 p= line showing the layout, launchd past libSystem if the cache is found, Apple logo.
Portable: the static parts (boot header, 0xE0 shim, DTB) are committed blobs under chenfeng/tools/bootimg/ (extracted from the tested boot.img.ramdisk65 -- the shim is unchanged since build 39, the header is the Android boot v4 header, the DTB is the build-65 hardware.dtb). The FD and the NEW 64 MiB payload come from this run, not from hardcoded hashes -- a fresh firmware build or a payload built on another machine never matches the old hashes (EDK2 timestamps, different kernel build), so the checks here are structural (shim constants, DTB magic/totalsize, payload BPB/sig, header fields, full re-parse) instead of pinned hashes.
Layout (kernel offsets): shim 0x00-0xE0, FD 0xE0-0x3000E0, DTB
0x3000E0-0x301A84 (6564 bytes, totalsize 0x19A4), zero padding to
0x302000, payload 0x302000-0x4302000 (64 MiB). kernel_size 0x4302000,
ramdisk_size 0. File size 4096 + 0x4302000 = 70266880 (same as build 40).
The shim is unchanged from build 39 (it already copies the payload
from kernel offset 0x302000 to PAYLOAD_BASE 0xF0000000); it is verified here (code0/code1, Image header,
payload-copy constants) rather than rebuilt. Independent re-parse
below verifies the header, the shim Image header, the FD region,
the DTB and the payload BPB at their offsets.
Usage: splice66.py <fd_path> <out_image_path> [payload_path]
  payload_path defaults to out/chenfeng/ipados-17.7.11-21H461/chenfeng/payload/payload.img
  relative to the current directory (the UniXNU framework dir)."""

import struct, hashlib, sys, os

fd_path, out_path = sys.argv[1:3]
# Payload: explicit argv[3] when the caller knows it (build-boot-image.sh
# passes $PAYLOAD); otherwise the framework-relative default.
if len(sys.argv) > 3:
    PAYLOAD_PATH = sys.argv[3]
else:
    PAYLOAD_PATH = os.path.join(os.getcwd(), 'out', 'chenfeng', 'ipados-17.7.11-21H461', 'chenfeng', 'payload', 'payload.img')
# Static blobs live next to this script: chenfeng/tools/bootimg/.
_BLOBS = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'bootimg')
SHIM_LEN = 0xE0
FD_LEN = 0x300000
DTB_OFF = 0x3000E0
DTB_LEN = 0x19A4
PAYLOAD_OFF = 0x302000
PAYLOAD_LEN = 0x5800000
KERNEL_SIZE = 0x5B02000

header = open(os.path.join(_BLOBS, 'header.bin'), 'rb').read()
shim = open(os.path.join(_BLOBS, 'shim.bin'), 'rb').read()
dtb = open(os.path.join(_BLOBS, 'hardware.dtb'), 'rb').read()
fd = open(fd_path, 'rb').read()
assert len(header) == 4096, f'header size {len(header)}'
assert header[:8] == b'ANDROID!', 'header ANDROID! magic'
assert len(shim) == SHIM_LEN, f'shim size {len(shim):#x} != 0xE0'
assert len(dtb) == DTB_LEN, f'DTB size {len(dtb):#x} != 0x19A4'
assert len(fd) == FD_LEN, f'FD size {len(fd):#x} != 0x300000'
# shim from the committed blob, verified unchanged from build 39/40/41/42/43/44
text_off, image_size, flags = struct.unpack_from('<QQQ', shim, 0x08)
assert text_off == 0 and image_size == 0x3000E0 and flags == 0xa, f'shim header text_off={text_off:#x} image_size={image_size:#x} flags={flags:#x}'
assert shim[0x38:0x3c] == b'ARMd', 'shim ARMd magic'
# shim code: payload copy constants present (PAYLOAD_OFFSET 0x302000, PAYLOAD_BASE 0xF0000000, size 0x4000000)
assert shim[0xA8:0xC0] == bytes.fromhex('c4faff100706a0d2070084f28400078b0500bed20680a0d2'), 'shim payload-copy code mismatch'
# Patch the payload copy size: MOVZ x6,#0x400,LSL#16 -> MOVZ x6,#0x580,LSL#16
# (0x4000000 -> 0x5800000, 64 MiB -> 88 MiB) at shim offset 0xBC.
shim = bytearray(shim)
assert struct.unpack_from('<I', shim, 0xBC)[0] == 0xD2A08006, 'shim copy-size MOVZ mismatch'
struct.pack_into('<I', shim, 0xBC, 0xD2A08006 | ((0x580 - 0x400) << 5))
assert struct.unpack_from('<I', shim, 0xBC)[0] == 0xD2A0B006
shim = bytes(shim)
print('shim payload copy size patched 0x4000000 -> 0x5800000')
# DTB from the committed blob
assert dtb[:4] == bytes.fromhex('d00dfeed'), 'DTB magic'
assert struct.unpack_from('>I', dtb, 4)[0] == DTB_LEN, 'DTB totalsize'
# NEW payload from this run's payload step, NOT from a pinned hash.
payload = bytearray(open(PAYLOAD_PATH, 'rb').read())
assert len(payload) == PAYLOAD_LEN, f'new payload size {len(payload)} != {PAYLOAD_LEN}'
# The FAT boot sector's OEM name is written by mformat and encodes the
# mtools version: mtools 4.0.43 writes 'MTOO4043', Ubuntu 22.04's stock
# mtools 4.0.32 writes 'MTOO4032'. RamDiskDxe hardcodes 'MTOO4043'
# (UniXNURamDiskDxe.c:306) to recognise the payload volume, so a payload
# built with any other mtools version would be invisible to the
# firmware. Normalise the OEM name to the expected value -- it is only
# an identifier string, it changes no FAT structure.
if payload[3:11] != b'MTOO4043':
    assert payload[0] == 0xEB and payload[3:7] == b'MTOO', f'payload BPB not a mtools FAT volume (first bytes {bytes(payload[:11]).hex()})'
    old_oem = bytes(payload[3:11])
    payload[3:11] = b'MTOO4043'
    print(f"payload OEM normalised to 'MTOO4043' (was {old_oem!r} -- mtools version differs, see note above)")
# Hash AFTER normalisation: the payload region written into the image
# is the normalised one, and the re-parse check below compares against it.
payload_sha = hashlib.sha256(bytes(payload)).hexdigest()
print(f'payload {PAYLOAD_PATH} sha256 {payload_sha[:16]}...')
assert payload[0] == 0xEB and payload[3:11] == b'MTOO4043', 'payload BPB'
assert struct.unpack_from('<H', payload, 510)[0] == 0xAA55, 'payload sig'
assert struct.unpack_from('<I', payload, 32)[0] == 180224, 'payload tot32'

# assemble: header (updated sizes) + kernel (shim + FD + DTB + pad + payload)
img = bytearray(4096 + KERNEL_SIZE)
img[:4096] = header
struct.pack_into('<I', img, 0x08, KERNEL_SIZE)
struct.pack_into('<I', img, 0x0c, 0)
img[4096:4096+SHIM_LEN] = shim
img[4096+SHIM_LEN:4096+DTB_OFF] = fd
img[4096+DTB_OFF:4096+DTB_OFF+DTB_LEN] = dtb
# padding 0x301A84-0x302000 stays zero (bytearray default)
img[4096+PAYLOAD_OFF:4096+PAYLOAD_OFF+PAYLOAD_LEN] = payload
open(out_path, 'wb').write(bytes(img))
print(f'wrote {out_path} size {len(img)} sha256 {hashlib.sha256(bytes(img)).hexdigest()}')

# independent re-parse
d = open(out_path, 'rb').read()
assert d[:8] == b'ANDROID!', 'ANDROID! magic'
ksize = struct.unpack_from('<I', d, 0x08)[0]
rsize = struct.unpack_from('<I', d, 0x0c)[0]
hsize = struct.unpack_from('<I', d, 0x14)[0]
hver = struct.unpack_from('<I', d, 0x28)[0]
osver = struct.unpack_from('<I', d, 0x2c)[0]
assert hver == 4 and hsize == 0x630 and osver == 0, f'ver={hver} hsize={hsize:#x} osver={osver:#x}'
assert ksize == KERNEL_SIZE and rsize == 0, f'kernel_size={ksize:#x} ramdisk_size={rsize:#x}'
assert len(d) == 4096 + KERNEL_SIZE, f'file size {len(d)} != 4096 + kernel_size'
k = d[4096:4096+0x40]
code0, code1 = struct.unpack_from('<II', k, 0)
text_off, image_size, flags = struct.unpack_from('<QQQ', k, 0x08)
assert code0 == 0x10000701 and code1 == 0x1400000f, f'code {code0:#x} {code1:#x}'  # code0 = adr x1,_Payload at 0xE0
assert text_off == 0 and image_size == 0x3000e0 and flags == 0xa, f'text_off={text_off:#x} image_size={image_size:#x} flags={flags:#x}'
assert k[0x38:0x3c] == b'ARMd', 'ARMd magic'
print('boot header v4 OK; kernel_size=0x5b02000 ramdisk_size=0; Image header text_offset=0 image_size=0x3000e0 flags=0xa ARMd OK')
assert d[4096:4096+SHIM_LEN] == shim, 'shim region mismatch'
assert hashlib.sha256(d[4096+SHIM_LEN:4096+DTB_OFF]).hexdigest() == hashlib.sha256(fd).hexdigest(), 'FD region mismatch'
assert d[4096+DTB_OFF:4096+DTB_OFF+4] == bytes.fromhex('d00dfeed'), 'DTB magic'
dtb_total = struct.unpack_from('>I', d, 4096+DTB_OFF+4)[0]
assert dtb_total == DTB_LEN, f'dtb totalsize {dtb_total:#x}'
assert d[4096+DTB_OFF:4096+DTB_OFF+DTB_LEN] == dtb, 'DTB region mismatch'
assert d[4096+0x301A84:4096+PAYLOAD_OFF] == bytes(0x302000-0x301A84), 'padding not zero'
pay = d[4096+PAYLOAD_OFF:4096+PAYLOAD_OFF+PAYLOAD_LEN]
assert hashlib.sha256(pay).hexdigest() == payload_sha, 'payload region mismatch'
assert pay[0] == 0xEB and pay[3:11] == b'MTOO4043', 'payload BPB at 0x302000'
assert struct.unpack_from('<H', pay, 510)[0] == 0xAA55, 'payload sig at 0x302000'
assert d[:4096] == bytes(img[:4096]), 'header mismatch'
print('shim OK; FD region OK; DTB magic + totalsize + region OK; padding zero OK; payload BPB + sha at kernel offset 0x302000 OK')
print('BOOTIMG VERIFICATION PASSED')
