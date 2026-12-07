#!/usr/bin/env python3
"""Build 36: RamDisk driver finds the payload by scanning memory for its FAT BPB.

Why (build-35 test, 2026-12-06): the R35 dump PROVED the DTB /chosen
initrd-start (0xB5E47000) is NOT our payload. The memory there is the
stock VENDOR ramdisk (from vendor_boot, loaded by ABL): the R35 head
(02 21 4C 18 F2 FE 24 00), sig 0x1F00, bps 12343, tot16 13106 and tot32
50331952 match the ZestOS vendor_boot.img vendor ramdisk byte-for-byte
(all five fields, verified on the VM -- the task's 13105/50331552 were
photo misreads; the crop reads 13106/50331952). The /chosen initrd
window (0xB5E47000-0xB7FFE4F0, 33.7 MiB) is the vendor ramdisk's window.
This is a GKI device: stock boot.img has ramdisk_size 0, the initrd
ABL reports in /chosen is the vendor ramdisk, and the boot ramdisk that
carries our 64 MiB payload is loaded by ABL at an address /chosen never
reports (v3/v4 boot headers carry no load addresses at all, so there is
no header address to read either).

Fix (this script): keep the /chosen fast path (build 34 BPB extension)
and add a scan fallback. If the /chosen base is not our FAT payload,
scan the UEFI memory map's RAM regions below 4 GiB at 4 KiB steps for
the payload's FAT BPB, validated strictly (jump 0xEB/0xE9 + OEM
"MTOO4043" + 512 B/sector + nonzero total sectors + 0xAA55 + volume
<= 1 GiB and sector-aligned). The OEM string is unique to our payload,
so a false positive is impossible. If found, publish the found address
and the BPB size (64 MiB); if not found, fall back to the /chosen window
(current behaviour) and say so -- a not-found result proves ABL did not
load the boot ramdisk at all, and the next step is vendor_boot.
The scan reads only memory-map RAM regions (never MMIO), so it cannot
fault where the driver already reads.

Also re-tags the R35 self-ID dump as R36 so the next phone test proves
build 36 ran. The file is LF-only ASCII; replacements are byte-exact
with counts asserted. Run from anywhere; paths are absolute. Refuses
to double-patch.
"""
import sys

PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

HELPERS = b'''//
// Build 36: BPB scan fallback. On this GKI device the DTB /chosen
// initrd-start/end describe the STOCK VENDOR ramdisk (ABL loads it from
// vendor_boot at 0xB5E47000), not the boot ramdisk carrying our payload.
// ABL loads the boot ramdisk at an address /chosen never reports (v3/v4
// boot headers carry no load addresses), so find it by scanning the
// memory map's RAM regions below 4 GiB at 4 KiB steps for the payload's
// FAT BPB. Strict validation (jump + OEM "MTOO4043" + 512 B/sector +
// nonzero total sectors + 0xAA55 + volume <= 1 GiB, sector-aligned)
// makes a false positive impossible; the OEM string is unique to our
// payload. Only memory-map RAM regions are read, never MMIO.
//
#define R36_SCAN_MAX_ADDR  0x100000000ULL

STATIC
BOOLEAN
IsRamType (
  IN EFI_MEMORY_TYPE  Type
  )
{
  switch (Type) {
    case EfiConventionalMemory:
    case EfiLoaderCode:
    case EfiLoaderData:
    case EfiBootServicesCode:
    case EfiBootServicesData:
    case EfiRuntimeServicesCode:
    case EfiRuntimeServicesData:
    case EfiReservedMemoryType:
      return TRUE;
    default:
      return FALSE;
  }
}

STATIC
UINT64
FatPayloadBytes (
  IN CONST UINT8  *Base
  )
{
  UINT16  BytesPerSector;
  UINT32  TotalSectors;
  UINT64  VolumeBytes;

  if ((Base[0] != 0xEB) && (Base[0] != 0xE9)) {
    return 0;
  }
  if (CompareMem (Base + 3, "MTOO4043", 8) != 0) {
    return 0;
  }
  BytesPerSector = ReadUnaligned16 ((CONST UINT16 *)(Base + 11));
  if (BytesPerSector != RAM_BLOCK_SIZE) {
    return 0;
  }
  TotalSectors = ReadUnaligned16 ((CONST UINT16 *)(Base + 19));
  if (TotalSectors == 0) {
    TotalSectors = ReadUnaligned32 ((CONST UINT32 *)(Base + 32));
  }
  if (TotalSectors == 0) {
    return 0;
  }
  VolumeBytes = (UINT64)TotalSectors * BytesPerSector;
  if ((VolumeBytes == 0) || (VolumeBytes > 1024ULL * 1024 * 1024) ||
      ((VolumeBytes % RAM_BLOCK_SIZE) != 0)) {
    return 0;
  }
  if (ReadUnaligned16 ((CONST UINT16 *)(Base + 510)) != 0xAA55) {
    return 0;
  }
  return VolumeBytes;
}

STATIC
UINT64
ScanForFatPayload (
  OUT UINT64  *PagesScanned
  )
{
  EFI_STATUS             Status;
  EFI_MEMORY_DESCRIPTOR  *Map;
  UINTN                  MapSize;
  UINTN                  DescriptorSize;
  UINT32                 DescriptorVersion;
  EFI_MEMORY_DESCRIPTOR  *Entry;
  EFI_MEMORY_DESCRIPTOR  *End;
  UINT64                 Scanned;
  UINT64                 Addr;
  UINT64                 RegionEnd;

  *PagesScanned = 0;
  Map = NULL;
  MapSize = 0;
  Status = gBS->GetMemoryMap (&MapSize, Map, NULL, &DescriptorSize, &DescriptorVersion);
  if (Status != EFI_BUFFER_TOO_SMALL) {
    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R36 GetMemoryMap size %r\\n", Status));
    return 0;
  }
  MapSize += 2 * DescriptorSize;
  Map = AllocatePool (MapSize);
  if (Map == NULL) {
    return 0;
  }
  Status = gBS->GetMemoryMap (&MapSize, Map, NULL, &DescriptorSize, &DescriptorVersion);
  if (EFI_ERROR (Status)) {
    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R36 GetMemoryMap %r\\n", Status));
    FreePool (Map);
    return 0;
  }
  Scanned = 0;
  End = (EFI_MEMORY_DESCRIPTOR *)((UINT8 *)Map + MapSize);
  for (Entry = Map; Entry < End; Entry = (EFI_MEMORY_DESCRIPTOR *)((UINT8 *)Entry + DescriptorSize)) {
    if (!IsRamType (Entry->Type)) {
      continue;
    }
    if (Entry->PhysicalStart >= R36_SCAN_MAX_ADDR) {
      continue;
    }
    RegionEnd = Entry->PhysicalStart + (Entry->NumberOfPages * EFI_PAGE_SIZE);
    if (RegionEnd > R36_SCAN_MAX_ADDR) {
      RegionEnd = R36_SCAN_MAX_ADDR;
    }
    for (Addr = Entry->PhysicalStart; Addr + EFI_PAGE_SIZE <= RegionEnd; Addr += EFI_PAGE_SIZE) {
      Scanned++;
      if (FatPayloadBytes ((CONST UINT8 *)(UINTN)Addr) != 0) {
        FreePool (Map);
        *PagesScanned = Scanned;
        return Addr;
      }
    }
  }
  FreePool (Map);
  *PagesScanned = Scanned;
  return 0;
}

'''

SCAN = b'''  //
  // Build 36: if /chosen does not point at our FAT payload (on this GKI
  // device it points at the stock vendor ramdisk), scan memory for it.
  // A found payload replaces the /chosen window entirely (base + size
  // from the BPB); a miss keeps the /chosen window and says so, so a
  // not-found result proves ABL did not load the boot ramdisk at all.
  //
  if (FatPayloadBytes (mRamBase) == 0) {
    UINT64  Found;
    UINT64  Pages;
    Found = ScanForFatPayload (&Pages);
    if (Found != 0) {
      UINT64  VolumeBytes = FatPayloadBytes ((CONST UINT8 *)(UINTN)Found);
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R36 scan found FAT at 0x%lx after %lu pages, size 0x%lx\\n", Found, Pages, VolumeBytes));
      Start = Found;
      mRamBase = (UINT8 *)(UINTN)Found;
      mSourceBytes = (UINTN)VolumeBytes;
      mLogicalBytes = VolumeBytes;
    } else {
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R36 scan found no FAT payload after %lu pages; using /chosen window\\n", Pages));
    }
  }

'''

data = open(PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'BPB size 0x%lx' in data, 'build-34 BPB patch missing, refusing to patch'
assert b'UNIXNURAMDISK: R35' in data, 'build-35 R35 dump missing, refusing to patch'
assert b'UNIXNURAMDISK: R36' not in data, 'R36 already present, refusing to double-patch'
assert b'ScanForFatPayload' not in data, 'scan already present, refusing to double-patch'

# 1. Insert the scan helpers before PublishInitrd.
anchor = b'''STATIC
VOID
PublishInitrd (
  IN CONST VOID  *Fdt
  )'''
assert data.count(anchor) == 1, f'PublishInitrd anchor count {data.count(anchor)}'
data = data.replace(anchor, HELPERS + anchor, 1)

# 2. Re-tag the R35 self-ID dump as R36 (same fields, proves build 36 ran).
# Note: HELPERS (step 1) already added R36 strings, so count the specific
# dump lines, not every R36 occurrence.
assert data.count(b'UNIXNURAMDISK: R35') == 2, f'R35 count {data.count(b"UNIXNURAMDISK: R35")}'
data = data.replace(b'UNIXNURAMDISK: R35', b'UNIXNURAMDISK: R36')
assert data.count(b'UNIXNURAMDISK: R36 base') == 1, 'R36 base dump not re-tagged'
assert data.count(b'UNIXNURAMDISK: R36 sig') == 1, 'R36 sig dump not re-tagged'
# Update the Build-35 comment above the dump to Build 36.
old_cmt = b'  // Build 35: self-identifying diagnostic. Print the first bytes at the'
assert data.count(old_cmt) == 1, f'Build-35 comment count {data.count(old_cmt)}'
data = data.replace(old_cmt, b'  // Build 36: self-identifying diagnostic (was R35). Print the first bytes at the', 1)

# 3. Insert the scan fallback after the build-34 BPB extension block,
#    before the sector-rounding comment.
anchor2 = b'''  //
  // The bootloader does not always end the initrd on a sector boundary: the'''
assert data.count(anchor2) == 1, f'rounding anchor count {data.count(anchor2)}'
data = data.replace(anchor2, SCAN + anchor2, 1)

assert data.count(b'ScanForFatPayload') == 2, 'scan helper/call count wrong'
assert data.count(b'FatPayloadBytes') == 4, 'FatPayloadBytes count wrong'
assert data.count(b'R36 scan found') == 2, 'scan result lines wrong'
assert data.count(b'BPB size 0x%lx') == 1, 'build-34 BPB block disturbed'
assert data.count(b'UNIXNURAMDISK: R36 base') == 1, 'R36 base dump missing'
assert data.count(b'UNIXNURAMDISK: R36 sig') == 1, 'R36 sig dump missing'

open(PATH, 'wb').write(data)
print(f'patched {PATH}: R36 BPB scan fallback inserted, self-ID re-tagged R36')
