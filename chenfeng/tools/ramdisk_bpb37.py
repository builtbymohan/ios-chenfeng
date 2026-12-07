#!/usr/bin/env python3
"""Build 37: RamDisk BPB scan walks the HOB list instead of GetMemoryMap.

Why (build-36 test, 2026-12-06): the R36 scan CRASHED on its very first
read. Phone photos prove it: ELR 0xC1AC4CD0 = `ldrb w8, [x0]` in
FatPayloadBytes (the jump-byte check), called from the scan loop
(LR 0xC1AC459C), with X0 = X23 = 0x80000000 (the first scan address),
ESR 0x96000010 / EC 0x25 / DFSC 0x10 = synchronous external abort, NOT
on translation-table walk (the walk succeeded; the bus has no readable
slave there), FAR 0x80000000. The phone halted at the exception; no
menu, no further dispatch.

Root cause: 0x80000000 is the DTB's gunyah_hyp_region (0x80000000,
0xe00000, "no-map") -- secure hypervisor memory, unreadable from the
non-secure world. The whole low region 0x80000000-0x815DFFFF is DTB
"no-map" reserved regions (gunyah_hyp, cpusys_vm@80e00000, tags@81200000,
dump_display@816e0000); the firmware's HOB memory allocations start at
0x815E0000. But GetMemoryMap is built from the GCD, which covers the
full DRAM range from the resource descriptors -- so it handed the scan
a descriptor starting at 0x80000000, and build 36's IsRamType accepted
it (it included EfiReservedMemoryType). The HOB memory-allocation list
is the ground truth for what the firmware actually set up and mapped;
the GCD is not.

Fix (this script): ScanForFatPayload now walks the HOB list
(GetHobList + GET_NEXT_HOB, HobLib -- already included) and scans only
EFI_HOB_TYPE_MEMORY_ALLOCATION entries whose type is real RAM.
EfiReservedMemoryType is deliberately NOT scannable any more (the
reserved regions include the secure carve-outs that fault on read).
Everything else is unchanged: the /chosen fast path, the build-34 BPB
extension, the strict FatPayloadBytes validation (jump + OEM "MTOO4043"
+ 512 B/sector + nonzero total sectors + 0xAA55 + volume <= 1 GiB),
the 4 GiB cap, 4 KiB steps. The scan also prints how many HOB regions
and pages it covered, so the next test shows the range it ran over.

Also re-tags the R36 self-ID dump as R37 so the next phone test proves
build 37 ran. The file is LF-only ASCII; replacements are byte-exact
with counts asserted. Run from anywhere; paths are absolute. Refuses
to double-patch.
"""
import sys

PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

OLD_HEADER = b'''//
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
'''

NEW_HEADER = b'''//
// Build 37: BPB scan fallback (was build 36). On this GKI device the DTB
// /chosen initrd-start/end describe the STOCK VENDOR ramdisk (ABL loads
// it from vendor_boot at 0xB5E47000), not the boot ramdisk carrying our
// payload. ABL loads the boot ramdisk at an address /chosen never
// reports (v3/v4 boot headers carry no load addresses), so find it by
// scanning RAM below 4 GiB at 4 KiB steps for the payload's FAT BPB.
// Strict validation (jump + OEM "MTOO4043" + 512 B/sector + nonzero
// total sectors + 0xAA55 + volume <= 1 GiB, sector-aligned) makes a
// false positive impossible; the OEM string is unique to our payload.
//
// Build 36 scanned GetMemoryMap and CRASHED on its first read:
// GetMemoryMap is built from the GCD, which covers the full DRAM range,
// so it handed the scan a descriptor starting at 0x80000000 -- the
// DTB's gunyah_hyp_region ("no-map", secure hypervisor memory). The
// read faulted with a synchronous external abort (ELR in the BPB-check
// helper, ESR 0x96000010). Build 37 therefore walks the HOB memory-allocation
// list instead (GetHobList + GET_NEXT_HOB): the HOB allocations start
// at 0x815E0000 and are the ground truth for what the firmware actually
// set up and mapped. Only HOB allocations of a RAM type are read, never
// MMIO and never reserved regions.
//
#define R37_SCAN_MAX_ADDR  0x100000000ULL
'''

OLD_ISRAM = b'''STATIC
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
'''

NEW_ISRAM = b'''STATIC
BOOLEAN
IsRamType (
  IN EFI_MEMORY_TYPE  Type
  )
{
  //
  // NOTE (build 37): EfiReservedMemoryType is deliberately NOT scannable.
  // On chenfeng the reserved regions include the secure carve-outs
  // (gunyah_hyp at 0x80000000, cpusys_vm, tags -- all DTB "no-map"),
  // which fault with a synchronous external abort when read from the
  // non-secure world. Build 36 accepted them via GetMemoryMap and
  // crashed on its first read. The boot ramdisk lives in normal RAM.
  //
  switch (Type) {
    case EfiConventionalMemory:
    case EfiLoaderCode:
    case EfiLoaderData:
    case EfiBootServicesCode:
    case EfiBootServicesData:
    case EfiRuntimeServicesCode:
    case EfiRuntimeServicesData:
      return TRUE;
    default:
      return FALSE;
  }
}
'''

NEW_SCAN = b'''STATIC
UINT64
ScanForFatPayload (
  OUT UINT64  *PagesScanned
  )
{
  EFI_HOB_GENERIC_HEADER     *Hob;
  EFI_HOB_MEMORY_ALLOCATION  *Alloc;
  UINT64                     Scanned;
  UINT64                     Regions;
  UINT64                     Addr;
  UINT64                     RegionEnd;

  *PagesScanned = 0;
  Scanned = 0;
  Regions = 0;
  Hob = (EFI_HOB_GENERIC_HEADER *)GetHobList ();
  if (Hob == NULL) {
    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R37 no HOB list\\n"));
    return 0;
  }
  while (!END_OF_HOB_LIST (Hob)) {
    if (GET_HOB_TYPE (Hob) == EFI_HOB_TYPE_MEMORY_ALLOCATION) {
      Alloc = (EFI_HOB_MEMORY_ALLOCATION *)Hob;
      if (IsRamType (Alloc->AllocDescriptor.MemoryType) &&
          (Alloc->AllocDescriptor.MemoryBaseAddress < R37_SCAN_MAX_ADDR)) {
        RegionEnd = Alloc->AllocDescriptor.MemoryBaseAddress + Alloc->AllocDescriptor.MemoryLength;
        if ((RegionEnd < Alloc->AllocDescriptor.MemoryBaseAddress) || (RegionEnd > R37_SCAN_MAX_ADDR)) {
          RegionEnd = R37_SCAN_MAX_ADDR;
        }
        Regions++;
        for (Addr = Alloc->AllocDescriptor.MemoryBaseAddress; Addr + EFI_PAGE_SIZE <= RegionEnd; Addr += EFI_PAGE_SIZE) {
          Scanned++;
          if (FatPayloadBytes ((CONST UINT8 *)(UINTN)Addr) != 0) {
            *PagesScanned = Scanned;
            return Addr;
          }
        }
      }
    }
    Hob = GET_NEXT_HOB (Hob);
  }
  DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R37 scanned %lu HOB regions, %lu pages\\n", Regions, Scanned));
  *PagesScanned = Scanned;
  return 0;
}

'''

data = open(PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'BPB size 0x%lx' in data, 'build-34 BPB patch missing, refusing to patch'
assert b'UNIXNURAMDISK: R36' in data, 'build-36 R36 dump missing, refusing to patch'
assert b'UNIXNURAMDISK: R37' not in data, 'R37 already present, refusing to double-patch'
assert b'GetMemoryMap' in data, 'build-36 GetMemoryMap scan missing, refusing to patch'
assert b'ScanForFatPayload' in data, 'scan function missing, refusing to patch'

# 1. Replace the build-36 header comment + scan-max define.
assert data.count(OLD_HEADER) == 1, f'build-36 header count {data.count(OLD_HEADER)}'
data = data.replace(OLD_HEADER, NEW_HEADER, 1)

# 2. Replace IsRamType (drop EfiReservedMemoryType, add the NOTE).
assert data.count(OLD_ISRAM) == 1, f'IsRamType count {data.count(OLD_ISRAM)}'
data = data.replace(OLD_ISRAM, NEW_ISRAM, 1)

# 3. Replace the whole ScanForFatPayload function (GetMemoryMap version)
#    with the HOB-list version. The function runs up to PublishInitrd.
start = data.index(b'STATIC\nUINT64\nScanForFatPayload (')
end = data.index(b'STATIC\nVOID\nPublishInitrd (', start)
old_fn = data[start:end]
assert b'GetMemoryMap' in old_fn, 'scan function does not contain GetMemoryMap'
assert old_fn.rstrip().endswith(b'}'), 'scan function does not end with }'
data = data[:start] + NEW_SCAN + data[end:]

# 4. Re-tag the R36 self-ID dump + scan result lines as R37.
assert data.count(b'UNIXNURAMDISK: R36') == 4, f'R36 line count {data.count(b"UNIXNURAMDISK: R36")}'
data = data.replace(b'UNIXNURAMDISK: R36', b'UNIXNURAMDISK: R37')

# 5. Update the two Build-36 comments in PublishInitrd.
old_cmt = b'  // Build 36: self-identifying diagnostic (was R35). Print the first bytes at the'
assert data.count(old_cmt) == 1, f'Build-36 dump comment count {data.count(old_cmt)}'
data = data.replace(old_cmt, b'  // Build 37: self-identifying diagnostic (was R35/R36). Print the first bytes at the', 1)
old_cmt2 = b'''  //
  // Build 36: if /chosen does not point at our FAT payload (on this GKI
  // device it points at the stock vendor ramdisk), scan memory for it.
  // A found payload replaces the /chosen window entirely (base + size
  // from the BPB); a miss keeps the /chosen window and says so, so a
  // not-found result proves ABL did not load the boot ramdisk at all.
  //'''
assert data.count(old_cmt2) == 1, f'Build-36 scan comment count {data.count(old_cmt2)}'
data = data.replace(old_cmt2, b'''  //
  // Build 37: if /chosen does not point at our FAT payload (on this GKI
  // device it points at the stock vendor ramdisk), scan the HOB memory
  // allocations for it (build 36 scanned GetMemoryMap and crashed on
  // the secure carve-out at 0x80000000; the HOB list is the safe range).
  // A found payload replaces the /chosen window entirely (base + size
  // from the BPB); a miss keeps the /chosen window and says so, so a
  // not-found result proves ABL did not load the boot ramdisk at all.
  //''', 1)

assert data.count(b'ScanForFatPayload') == 2, 'scan helper/call count wrong'
assert data.count(b'FatPayloadBytes') == 4, 'FatPayloadBytes count wrong'
assert data.count(b'R37 scan found') == 2, 'scan result lines wrong'
assert data.count(b'BPB size 0x%lx') == 1, 'build-34 BPB block disturbed'
assert data.count(b'UNIXNURAMDISK: R37 base') == 1, 'R37 base dump missing'
assert data.count(b'UNIXNURAMDISK: R37 sig') == 1, 'R37 sig dump missing'
assert data.count(b'UNIXNURAMDISK: R36') == 0, 'stray R36 strings remain'
assert b'gBS->GetMemoryMap' not in data, 'GetMemoryMap call not fully removed'
assert data.count(b'GetMemoryMap') == 4, 'GetMemoryMap comment mentions wrong (expect 4: 2 header + 1 NOTE + 1 scan comment)'
assert b'case EfiReservedMemoryType:' not in data, 'Reserved case not fully removed'
assert data.count(b'EfiReservedMemoryType') == 1, 'EfiReservedMemoryType mentions wrong (expect 1, the NOTE comment)'
assert data.count(b'GetHobList') == 2, 'GetHobList count wrong (comment + code)'
assert data.count(b'EFI_HOB_TYPE_MEMORY_ALLOCATION') == 1, 'HOB allocation type count wrong'
assert data.count(b'R37 scanned') == 1, 'R37 scan summary line missing'
assert data.count(b'R37_SCAN_MAX_ADDR') == 4, 'R37 scan-max define/use count wrong'

open(PATH, 'wb').write(data)
print(f'patched {PATH}: R37 HOB-list BPB scan, self-ID re-tagged R37')
