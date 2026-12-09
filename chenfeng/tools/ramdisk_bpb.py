#!/usr/bin/env python3
"""Extend the UniXNURamDiskDxe window to the FAT BPB size when it exceeds /chosen.

Root cause (build 33 test, 2026-12-06): the UniXNU menu showed "no boot
entry found" / "built-in configuration" because the app could not read
EFI/UniXNU/unixnu.toml. The RamDisk driver publishes only the window in
the dtbo DTB's /chosen (linux,initrd-start 0xB5E47000, end 0xB7FFE4F0 =
33.7 MiB) -- a stale stock value ABL never updates for our image, while
the ramdisk ABL actually loaded is the full 64 MiB payload. unixnu.toml
sits at ~50 MiB and kernel.macho spans 1-52 MiB, both past the stale end,
so FatDxe could mount the volume but reads past 33.7 MiB returned
garbage/failures and the config lookup failed. (Verified: the DTB itself
is at 0xB5C46000, separate from the ramdisk at 0xB5E47000 -- an earlier
"DTB overwrites the ramdisk" reading was a misread of the photo.)

Fix: after the packed-format check, read the FAT BPB at the ramdisk base
(the volume's own size) and extend mLogicalBytes to it when larger. Never
shrinks. The BPB is validated (jump 0xEB/0xE9, 0x55AA signature, 512-byte
sectors, nonzero total sectors); if it does not look like FAT, behaviour
is unchanged. ABL reserved the full 64 MiB for the initrd, so the
extended window is real payload memory. Same "trust the volume over the
stale /chosen" principle as peridot's DTB /chosen patch, done in the
driver because our DTB comes from dtbo (not flashable, not in our image).

The file is LF-only ASCII; replacements are byte-exact with counts
asserted. Run from anywhere; paths are absolute. Refuses to double-patch.
"""
import sys

PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

BLOCK = b'''  //
  // The bootloader does not always tell the truth about the initrd size:
  // /chosen linux,initrd-end can be stale (the stock ramdisk size) while
  // the ramdisk it actually loaded is larger. A FAT volume carries its
  // own size in the BPB, so trust the larger of the two and never shrink.
  // (chenfeng, build 34: /chosen said 33.7 MiB, the payload is 64 MiB;
  // unixnu.toml and kernel.macho sit past the stale end and were
  // unreadable, so the app fell back to the built-in config.)
  //
  if ((mSourceBytes >= 512) &&
      ((mRamBase[0] == 0xEB) || (mRamBase[0] == 0xE9)) &&
      (ReadUnaligned16 ((CONST UINT16 *)(mRamBase + 510)) == 0xAA55)) {
    UINT16 BytesPerSector = ReadUnaligned16 ((CONST UINT16 *)(mRamBase + 11));
    UINT32 TotalSectors = ReadUnaligned16 ((CONST UINT16 *)(mRamBase + 19));
    if (TotalSectors == 0) {
      TotalSectors = ReadUnaligned32 ((CONST UINT32 *)(mRamBase + 32));
    }
    if ((BytesPerSector == RAM_BLOCK_SIZE) && (TotalSectors != 0)) {
      UINT64 VolumeBytes = (UINT64)TotalSectors * BytesPerSector;
      if (VolumeBytes > mLogicalBytes) {
        DEBUG ((DEBUG_WARN, "UNIXNURAMDISK: BPB size 0x%lx > chosen 0x%lx, extending\\n", VolumeBytes, mLogicalBytes));
        mLogicalBytes = VolumeBytes;
      }
    }
  }

'''

data = open(PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'

anchor = b'''    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: packed %lu decoded %lu chunks %u\\n",
            (UINT64)mSourceBytes, mLogicalBytes, mChunkCount));
  }

  //
  // The bootloader does not always end the initrd on a sector boundary: the'''
assert data.count(anchor) == 1, f'anchor count {data.count(anchor)}'
assert b'BPB size 0x%lx' not in data, 'BPB patch already present, refusing to double-patch'

data = data.replace(anchor, b'''    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: packed %lu decoded %lu chunks %u\\n",
            (UINT64)mSourceBytes, mLogicalBytes, mChunkCount));
  }

''' + BLOCK + b'''  //
  // The bootloader does not always end the initrd on a sector boundary: the''', 1)

assert data.count(b'BPB size 0x%lx') == 1, 'BPB patch not inserted exactly once'
assert data.count(b'VolumeBytes > mLogicalBytes') == 1

open(PATH, 'wb').write(data)
print(f'patched {PATH}: BPB size extension inserted')
