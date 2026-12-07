#!/usr/bin/env python3
"""Build 35: make the RamDisk driver self-identifying and dump what it sees.

Why (build-34 test, 2026-12-06): the build-34 BPB extension printed
nothing on the phone although the FD, the built binary and the payload
BPB all verified on the VM:
  - fd34.bin re-verified: RamDiskDxe PE32 == built 25,600 B / sha
    428bce07..., and the binary contains the "BPB size"/"extending"
    strings, so the patch IS in the delivered image.
  - payload.img AND the ramdisk section inside boot.img.ramdiskfix are
    byte-identical raw FAT at offset 0: jump 0xEB, OEM "MTOO4043",
    512 B/sector, total32=131072 -> 64 MiB, sig 0xAA55.
  - the "extending" line is DEBUG_WARN, and DEBUG_WARN demonstrably
    prints on the phone (the "rounded" line, also DEBUG_WARN, appears),
    so its absence means the extension genuinely did not execute --
    either the outer BPB if-condition failed (the FAT is not at the
    /chosen base on the phone) or the wrong image was booted (build 33
    darwinfix). The photos cannot distinguish the two: the only
    behavioural difference is the BPB line, and the "initrd block
    device ... size 0x21B74F0" line prints End-Start, not the published
    size, so it is identical in both builds.

Fix (this script):
  1. An unconditional DEBUG_ERROR self-ID + dump right before the BPB
     check, so the next phone test proves which image ran and exactly
     what the memory at /chosen initrd-start contains (first 8 bytes,
     BPB signature, bytes/sector, total sectors 16/32). The dump reads
     only the first 512 bytes, the same bytes the BPB check itself
     reads, so it cannot fault where the check did not.
  2. The "initrd block device ... size" line now prints mLogicalBytes
     (the published size) instead of End-Start, so the log is truthful
     about the window: if the extension works the line reads 0x4000000
     and the "rounded" line disappears (0x4000000 is sector-aligned).
  3. The build-34 BPB extension itself is unchanged.

The file is LF-only ASCII; replacements are byte-exact with counts
asserted. Run from anywhere; paths are absolute. Refuses to double-patch.
"""
import sys

PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

DUMP = b'''  //
  // Build 35: self-identifying diagnostic. Print the first bytes at the
  // ramdisk base and the BPB fields unconditionally (DEBUG_ERROR always
  // prints), so the next phone test proves which image ran and exactly
  // what the memory at /chosen initrd-start contains. (Build 34's
  // extension printed nothing on the phone although the FD, the binary
  // and the payload BPB all verified on the VM -- either the wrong image
  // was booted or the FAT is not at the chosen base on the phone.)
  //
  DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R35 base 0x%lx src 0x%lx logical 0x%lx head %02x %02x %02x %02x %02x %02x %02x %02x\\n",
          (UINT64)(UINTN)mRamBase, (UINT64)mSourceBytes, mLogicalBytes,
          mRamBase[0], mRamBase[1], mRamBase[2], mRamBase[3],
          mRamBase[4], mRamBase[5], mRamBase[6], mRamBase[7]));
  DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R35 sig 0x%x bps %u tot16 %u tot32 %u\\n",
          ReadUnaligned16 ((CONST UINT16 *)(mRamBase + 510)),
          ReadUnaligned16 ((CONST UINT16 *)(mRamBase + 11)),
          ReadUnaligned16 ((CONST UINT16 *)(mRamBase + 19)),
          ReadUnaligned32 ((CONST UINT32 *)(mRamBase + 32))));

'''

data = open(PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'BPB size 0x%lx' in data, 'build-34 BPB patch missing, refusing to patch'
assert b'UNIXNURAMDISK: R35' not in data, 'R35 diagnostic already present, refusing to double-patch'

anchor = b'''  // (chenfeng, build 34: /chosen said 33.7 MiB, the payload is 64 MiB;
  // unixnu.toml and kernel.macho sit past the stale end and were
  // unreadable, so the app fell back to the built-in config.)
  //
  if ((mSourceBytes >= 512) &&'''
assert data.count(anchor) == 1, f'BPB anchor count {data.count(anchor)}'
data = data.replace(anchor, b'''  // (chenfeng, build 34: /chosen said 33.7 MiB, the payload is 64 MiB;
  // unixnu.toml and kernel.macho sit past the stale end and were
  // unreadable, so the app fell back to the built-in config.)
  //
''' + DUMP + b'''  if ((mSourceBytes >= 512) &&''', 1)

old_line = b'''  DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: initrd block device 0x%lx size 0x%lx %r\\n", Start, End - Start, Status));'''
assert data.count(old_line) == 1, f'block-device line count {data.count(old_line)}'
data = data.replace(old_line, b'''  DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: initrd block device 0x%lx size 0x%lx %r\\n", Start, mLogicalBytes, Status));''', 1)

assert data.count(b'UNIXNURAMDISK: R35') == 2, 'R35 dump not inserted exactly twice'
assert data.count(b'Start, mLogicalBytes, Status') == 1, 'block-device line not fixed exactly once'
assert data.count(b'BPB size 0x%lx') == 1, 'build-34 BPB block disturbed'

open(PATH, 'wb').write(data)
print(f'patched {PATH}: R35 self-ID + dump inserted, block-device line prints mLogicalBytes')
