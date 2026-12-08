#!/usr/bin/env python3
"""Assemble build 57 (fast-boot container read -- pipelined UFS transfers):
(a) kDataMax 512 KiB -> 128 KiB REVERTED: the build-55 test proved the
532,480 B contiguous DMA allocation (kDmaBytes) NEVER completes --
hostBringUp stops after NU-HB-MAP, no NU-HB-DMA, no NOP, no part_find, no
publishNativeBdev, so the root device is never published and the rd-wait
loop times out. Builds 46/54 proved the 139,264 B allocation completes
(MAP->DMA ~19 s). A larger transfer size needs a multi-entry PRDT over
several smaller buffers, not a bigger single contiguous allocation -- do
not just raise kDataMax again.
(b) rd-wait loop 900 -> 9000 iterations AND per-iteration spin cap 25M ->
150M: the old wait is 900 x ~16.7 ms = ~15 s of real time (the timebase is
effectively frozen, build 50/52, so the 100 ms deadline never fires and
the iteration count is the only clock -- build 55 measured ~16.7 ms per
iteration), while the container read at 128 KiB is 1408 chunks x >=74.6 ms
= >=105 s, likely 140-280 s. The new wait is 9000 x ~100 ms = ~900 s,
covering DMA (~19 s) + bring-up (~10 s) + the read (worst case ~400 s)
with margin, while still panicking eventually if the root genuinely never
appears. NU-READ-PROG logging is UNCHANGED (44 lines, one per 4 MiB), so
the next test measures the actual read rate with the tight poll spin.
Diagnosis (build-55 video, frame by frame, 139 frames @2fps + 2 photos):
NO NU line after NU-HB-MAP (~45 s) -- no NU-HB-DMA, no NU-DEVINIT, no
NU-NOP, no NU-HB-PWR/WAKE/LUN/DONE, no NATIVE_UFS, no NU-READ-PROG, no
NU-POLL-NOPROG, no NU-SUBMIT-FAIL. rd wait 0 first appears ~64 s and
counts to 800; panic "IOFindBSDRoot: specified root memory device, md0,
has not been configured @IOKitBSDInit.cpp:969" then MACH Reboot. The read
never started (no NU-READ-PROG) and no transfer stalled (no
NU-POLL-NOPROG / NU-SUBMIT-FAIL) -- the driver thread was stuck in the
DMA allocation, so the rd-wait thread burned through its 900 iterations.
The build-55 premise (read too slow) was wrong; the DMA allocation was
the single-variable regression.
Kernel-only change; FD49 REUSED (no firmware rebuild -- llvm-18 toolchain
gone, no local .deb, no fetching; RamDiskDxe stays R49 by design). See
BUILD-ATTEMPT.md section 6.98.
from boot.img.ramdisk56:
the SAME shim (0xE0, payload copy, unchanged) + FD49 REUSED + the same
small DTB + the NEW 64 MiB FAT payload (regenerated with the build-57
kernel). Boot args unchanged (rd=md0, native-ufs-probe=18). The
build-43 ADT CPU fix (no-aic-ipi-required + function-enable_core only)
is unchanged.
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
Usage: splice57.py <fd49_path> <out_image_path>"""
import struct, hashlib, sys

fd_path, out_path = sys.argv[1:3]
BASE = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/boot.img.ramdisk56'
BASE_SHA = '09e2d489023a287f74fd337069ebc91ee2fb726b1694613cda18e74df77b959d'
PAYLOAD_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/out/chenfeng/ipados-17.7.11-21H461/chenfeng/payload/payload.img'
PAYLOAD_SHA = '36f4cccfb7f25086db42031349bd01b02ca46dc84471b562600b95fc4b5fd4e9'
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
assert hashlib.sha256(base).hexdigest() == BASE_SHA, 'base is not boot.img.ramdisk56'
assert len(fd) == FD_LEN, f'FD size {len(fd):#x} != 0x300000'
assert hashlib.sha256(fd).hexdigest() == '269dd4002140bb2339b20a6accd48513fbea23905b2b4f708c598535c9764450', 'FD is not FD49 (build 57 reuses FD49)'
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
# NEW payload (build 57) from the unixnu payload step, NOT from the base image.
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
