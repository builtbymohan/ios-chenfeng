#!/usr/bin/env python3
"""Assemble build 50 (retry-loop pinpoint: hostNop() retry path logs
NU-NOP-RETRY / NU-NOP-WAKE / NU-NOP-CLEAR per attempt and, on attempts >=1,
clears the UCD WITHOUT re-reading the HC registers (hostClearUcdRetry) --
build 49 proved only try=0 ever ran and the retry loop stalled between the
NU-NOP-RESULT try=0 log and the NU-NOP-OUT try=1 log, i.e. in IOSleep(50)
or in hostClearUcd's MMIO reads; no panic, no NU-HB-PWR. Same NOP, same
5 attempts, same delays; no hardware register written)
from boot.img.ramdisk49:
the SAME shim (0xE0, payload copy, unchanged) + FD49 REUSED (no firmware
rebuild -- llvm-18 toolchain wiped by a VM restart, no local copy, no
fetching; build 50 changes only the XNU kernel driver, so FD49 is
byte-identical to a rebuild and RamDiskDxe stays R49 by design) + the same
small DTB + the NEW 64 MiB FAT payload (regenerated with the build-50
kernel, on top of the build-45 NU-START / NUPR provider class /
NU-MD-ENTER / NU-PUB / NU-PUBTHREAD logs, the build-46 NU-HB stage logs,
the build-47 NU-NOP-OUT / NU-SUBMIT / NU-POLL instrumentation, the
build-48 NU-NOP-RESULT logging, and the build-49 retry logging, so the
test shows exactly which retry step stalls -- or a later NOP success and
root-device progress. Boot args unchanged (rd=md0,
native-ufs-probe=18). The build-43 ADT CPU fix (no-aic-ipi-required +
function-enable_core only) is unchanged. See BUILD-ATTEMPT.md §6.92),
still INSIDE the kernel section at kernel offset 0x302000 (no ramdisk
section; ramdisk_size=0).

Layout (kernel offsets): shim 0x00-0xE0, FD 0xE0-0x3000E0, DTB
0x3000E0-0x301A84 (6564 bytes, totalsize 0x19A4), zero padding to
0x302000, payload 0x302000-0x4302000 (64 MiB). kernel_size 0x4302000,
ramdisk_size 0. File size 4096 + 0x4302000 = 70266880 (same as build 40).

The shim is unchanged from build 39 (it already copies the payload
from kernel offset 0x302000 to PAYLOAD_BASE 0xF0000000); it is taken
from the base image and verified here (code0/code1, Image header,
payload-copy constants) rather than rebuilt. Independent re-parse
below verifies the header, the shim Image header, the FD region,
the DTB and the payload BPB at their offsets.
Usage: splice50.py <fd49_path> <out_image_path>"""
import struct, hashlib, sys

fd_path, out_path = sys.argv[1:3]
BASE = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/boot.img.ramdisk49'
BASE_SHA = '7ab9477572518fbe729433b5257b0c67a059ba174a8b22d7a56a1b6efd06edcc'
PAYLOAD_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/out/chenfeng/ipados-17.7.11-21H461/chenfeng/payload/payload.img'
PAYLOAD_SHA = '3360d873773c191a699004c313530bbc2b6be5ccbecd4e8dec2140934e0b57c8'
SHIM_LEN = 0xE0
FD_LEN = 0x300000
DTB_OFF = 0x3000E0
DTB_LEN = 0x19A4
PAYLOAD_OFF = 0x302000
PAYLOAD_LEN = 0x4000000
KERNEL_SIZE = 0x4302000

base = open(BASE, 'rb').read()
fd = open(fd_path, 'rb').read()
assert len(base) == 70266880, f'base size {len(base)}'
assert hashlib.sha256(base).hexdigest() == BASE_SHA, 'base is not boot.img.ramdisk49'
assert len(fd) == FD_LEN, f'FD size {len(fd):#x} != 0x300000'
assert hashlib.sha256(fd).hexdigest() == '269dd4002140bb2339b20a6accd48513fbea23905b2b4f708c598535c9764450', 'FD is not FD49 (build 50 reuses FD49)'
# shim from base (kernel offset 0), verified unchanged from build 39/40/41/42/43/44
shim = base[4096:4096+SHIM_LEN]
text_off, image_size, flags = struct.unpack_from('<QQQ', shim, 0x08)
assert text_off == 0 and image_size == 0x3000E0 and flags == 0xa, f'shim header text_off={text_off:#x} image_size={image_size:#x} flags={flags:#x}'
assert shim[0x38:0x3c] == b'ARMd', 'shim ARMd magic'
# shim code: payload copy constants present (PAYLOAD_OFFSET 0x302000, PAYLOAD_BASE 0xF0000000, size 0x4000000)
assert shim[0xA8:0xC0] == bytes.fromhex('c4faff100706a0d2070084f28400078b0500bed20680a0d2'), 'shim payload-copy code mismatch'
# DTB from base (kernel offset 0x3000E0)
dtb = base[4096+DTB_OFF:4096+DTB_OFF+DTB_LEN]
assert dtb[:4] == bytes.fromhex('d00dfeed'), 'DTB magic'
assert struct.unpack_from('>I', dtb, 4)[0] == DTB_LEN, 'DTB totalsize'
# NEW payload (build 50) from the unixnu payload step, NOT from the base image.
payload = open(PAYLOAD_PATH, 'rb').read()
assert len(payload) == PAYLOAD_LEN, f'new payload size {len(payload)} != {PAYLOAD_LEN}'
assert hashlib.sha256(payload).hexdigest() == PAYLOAD_SHA, 'new payload sha mismatch'
assert payload[0] == 0xEB and payload[3:11] == b'MTOO4043', 'payload BPB'
assert struct.unpack_from('<H', payload, 510)[0] == 0xAA55, 'payload sig'
assert struct.unpack_from('<I', payload, 32)[0] == 131072, 'payload tot32'

# assemble: header (updated sizes) + kernel (shim + FD + DTB + pad + payload)
img = bytearray(4096 + KERNEL_SIZE)
img[:4096] = base[:4096]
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
print('boot header v4 OK; kernel_size=0x4302000 ramdisk_size=0; Image header text_offset=0 image_size=0x3000e0 flags=0xa ARMd OK')
assert d[4096:4096+SHIM_LEN] == shim, 'shim region mismatch'
assert hashlib.sha256(d[4096+SHIM_LEN:4096+DTB_OFF]).hexdigest() == hashlib.sha256(fd).hexdigest(), 'FD region mismatch'
assert d[4096+DTB_OFF:4096+DTB_OFF+4] == bytes.fromhex('d00dfeed'), 'DTB magic'
dtb_total = struct.unpack_from('>I', d, 4096+DTB_OFF+4)[0]
assert dtb_total == DTB_LEN, f'dtb totalsize {dtb_total:#x}'
assert d[4096+DTB_OFF:4096+DTB_OFF+DTB_LEN] == dtb, 'DTB region mismatch'
assert d[4096+0x301A84:4096+PAYLOAD_OFF] == bytes(0x302000-0x301A84), 'padding not zero'
pay = d[4096+PAYLOAD_OFF:4096+PAYLOAD_OFF+PAYLOAD_LEN]
assert hashlib.sha256(pay).hexdigest() == PAYLOAD_SHA, 'payload region mismatch'
assert pay[0] == 0xEB and pay[3:11] == b'MTOO4043', 'payload BPB at 0x302000'
assert struct.unpack_from('<H', pay, 510)[0] == 0xAA55, 'payload sig at 0x302000'
assert d[:4096] == bytes(img[:4096]), 'header mismatch'
print('shim OK; FD region OK; DTB magic + totalsize + region OK; padding zero OK; payload BPB + sha at kernel offset 0x302000 OK')
print('BOOTIMG VERIFICATION PASSED')
