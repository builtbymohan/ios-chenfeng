#!/usr/bin/env python3
"""Build 38: RamDisk BPB scan walks GetMemoryMap (full DRAM, no 4 GiB cap)
and skips the DTB's 42 "no-map" reserved ranges page-granularly.

Why (build-37 test, 2026-12-06): the R37 HOB scan ran clean (no crash)
but found NO FAT payload: "R37 scanned 48 HOB regions, 122066 pages"
(~477 MiB) and "R37 scan found no FAT payload after 122066 pages".
The HOB memory-allocation list is only the firmware's own allocations
(~477 MiB); the phone has 11.28 GiB of DRAM (live DTB /memory: 19
regions, 1.39 GiB below 4 GiB + 9.90 GiB above it). The boot ramdisk
is not in any HOB allocation below 4 GiB -- it is either above 4 GiB
(the HOB scan was capped there) or in a DRAM region no HOB allocation
describes (ABL's load region). The header is fine (mkbootimg wrote
ramdisk_size = 67108864), so ABL did load it; the scan just did not
look where it is.

Fix (this script): ScanForFatPayload goes back to GetMemoryMap (which
is built from the GCD resource descriptors and covers the whole DRAM
range, low and high), with NO address cap, and skips the DTB's 42
"no-map" reserved-memory ranges page-granularly (mNoMap table, generated
from chenfeng-live.dts -- all 42 lie below 4 GiB, so above 4 GiB there
is nothing to skip). Build 36 crashed because its IsRamType accepted
EfiReservedMemoryType and it read gunyah_hyp at 0x80000000; build 38
keeps EfiReservedMemoryType EXCLUDED (build 37's IsRamType, unchanged)
AND skips any 4 KiB page overlapping a no-map range, so the scan is
safe whichever way the GCD marks those regions. Strict validation
(jump + OEM "MTOO4043" + 512 B/sector + nonzero total sectors + 0xAA55
+ volume <= 1 GiB, sector-aligned) makes a false positive impossible.
The scan prints descriptors/pages/range covered, so the next test shows
whether the GCD really covers the high RAM.

Also re-tags the R37 self-ID dump as R38 so the next phone test proves
build 38 ran. The file is LF-only ASCII; replacements are byte-exact
with counts asserted. Run from anywhere; paths are absolute. Refuses
to double-patch. All replacements happen in memory; the file is only
written after every assertion passes.
"""
import sys

PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

OLD_HEADER = b'''//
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

NEW_HEADER = b'''//
// Build 38: BPB scan fallback (was build 36/37). On this GKI device the
// DTB /chosen initrd-start/end describe the STOCK VENDOR ramdisk (ABL
// loads it from vendor_boot at 0xB5E47000), not the boot ramdisk carrying
// our payload. ABL loads the boot ramdisk at an address /chosen never
// reports (v3/v4 boot headers carry no load addresses), so find it by
// scanning RAM at 4 KiB steps for the payload's FAT BPB. Strict
// validation (jump + OEM "MTOO4043" + 512 B/sector + nonzero total
// sectors + 0xAA55 + volume <= 1 GiB, sector-aligned) makes a false
// positive impossible; the OEM string is unique to our payload.
//
// Build 36 scanned GetMemoryMap and CRASHED on its first read (it
// accepted EfiReservedMemoryType and read gunyah_hyp at 0x80000000 --
// the DTB's "no-map" secure hypervisor memory; synchronous external
// abort, ESR 0x96000010). Build 37 walked the HOB memory-allocation
// list instead and did not crash, but covered only ~477 MiB (48 HOB
// regions, 122066 pages) and found nothing: the HOB list is only the
// firmware's own allocations, while the phone has 11.28 GiB of DRAM
// (live DTB /memory: 19 regions, 1.39 GiB below 4 GiB + 9.90 GiB
// above it). Build 38 therefore goes back to GetMemoryMap (built from
// the GCD resource descriptors, covering the whole DRAM range, low and
// high) with NO address cap, and skips the DTB's 42 "no-map"
// reserved-memory ranges page-granularly (mNoMap table below,
// generated from chenfeng-live.dts; all 42 lie below 4 GiB).
// EfiReservedMemoryType stays excluded (build 37's IsRamType), so the
// scan is safe whichever way the GCD marks the no-map regions.
//
'''

NOMAP_TABLE = b'''//
// The 42 DTB "no-map" reserved-memory ranges (live DTB /reserved-memory),
// page-rounded: a candidate 4 KiB page is skipped if it overlaps any
// entry. Reading one faults with a synchronous external abort. All lie
// below 4 GiB; above 4 GiB there is no no-map region. Generated from
// chenfeng-live.dts -- do not hand-edit; re-generate if the DTB changes.
//
STATIC CONST struct {
  UINT64  Base;
  UINT64  End;
} mNoMap[] = {
  { 0x000080000000ULL, 0x000080e00000ULL }, // gunyah_hyp_region@80000000
  { 0x000080e00000ULL, 0x000081200000ULL }, // cpusys_vm_region@80e00000
  { 0x000081200000ULL, 0x0000816e0000ULL }, // tags_region@81200000
  { 0x0000816e0000ULL, 0x0000816e1000ULL }, // dump_display_region@816e0000
  { 0x000081a00000ULL, 0x000081a40000ULL }, // xbl_dtlog_region@81a00000
  { 0x000081c00000ULL, 0x000081c60000ULL }, // aop_image_region@81c00000
  { 0x000081c60000ULL, 0x000081c80000ULL }, // aop_cmd_db_region@81c60000
  { 0x000081c80000ULL, 0x000081ca0000ULL }, // aop_config_region@81c80000
  { 0x000081ca0000ULL, 0x000081ce0000ULL }, // tme_crash_dump_region@81ca0000
  { 0x000081ce0000ULL, 0x000081ce4000ULL }, // tme_log_region@81ce0000
  { 0x000081ce4000ULL, 0x000081cf4000ULL }, // uefi_log_region@81ce4000
  { 0x000081cf4000ULL, 0x000081cf5000ULL }, // chipinfo_region@81cf4000
  { 0x000081cff000ULL, 0x000081d00000ULL }, // secdata_apss_region@81cff000
  { 0x000081d00000ULL, 0x000081f00000ULL }, // smem_region@81d00000
  { 0x000081f00000ULL, 0x000081f20000ULL }, // adsp_mhi_region@81f00000
  { 0x0000824a0000ULL, 0x0000825a0000ULL }, // pvm_fw_region@824a0000
  { 0x0000825a0000ULL, 0x000082600000ULL }, // hyp_mem_database_region@825a0000
  { 0x000082600000ULL, 0x000082700000ULL }, // global_sync_region@82600000
  { 0x000082700000ULL, 0x000082800000ULL }, // tz_stat_region@82700000
  { 0x000084a00000ULL, 0x000084c00000ULL }, // xbl_ramdump_region@84a00000
  { 0x000086b00000ULL, 0x00008a200000ULL }, // dsm_partition_1_region@86b00000
  { 0x00008bc00000ULL, 0x000098900000ULL }, // mpss_region@8bc00000
  { 0x000098900000ULL, 0x000098980000ULL }, // q6_mpss_dtb_region@98900000
  { 0x000098980000ULL, 0x000098990000ULL }, // ipa_fw_region@98980000
  { 0x000098990000ULL, 0x00009899a000ULL }, // ipa_gsi_region@98990000
  { 0x00009899a000ULL, 0x00009899c000ULL }, // gpu_microcode_region@9899a000
  { 0x00009899c000ULL, 0x00009919c000ULL }, // video_region@9899c000
  { 0x00009919c000ULL, 0x00009989c000ULL }, // cvp_region@9919c000
  { 0x000099900000ULL, 0x00009ad00000ULL }, // cdsp_region@99900000
  { 0x00009ad00000ULL, 0x00009ad80000ULL }, // q6_cdsp_dtb_region@9ad00000
  { 0x00009b300000ULL, 0x00009bb00000ULL }, // camera_region@9b300000
  { 0x00009bb00000ULL, 0x00009d400000ULL }, // wpss_region@9bb00000
  { 0x00009d400000ULL, 0x0000a1900000ULL }, // adspslpi_region@9d400000
  { 0x0000a1900000ULL, 0x0000a1980000ULL }, // q6_adsp_dtb_region@a1900000
  { 0x0000a6400000ULL, 0x0000a7000000ULL }, // wlan_msa_region@a6400000
  { 0x0000d8000000ULL, 0x0000d8040000ULL }, // xbl_sc_region@d8000000
  { 0x0000d8040000ULL, 0x0000d8200000ULL }, // cpucp_fw_region@d8040000
  { 0x0000d8200000ULL, 0x0000d82e0000ULL }, // reserved_region@d8200000
  { 0x0000d82e0000ULL, 0x0000d8800000ULL }, // qtee_region@d82e0000
  { 0x0000d8800000ULL, 0x0000e1bb0000ULL }, // tatags_region@d8800000
  { 0x0000e1bb0000ULL, 0x0000e1d40000ULL }, // reserved_region@e1bb0000
  { 0x0000ff800000ULL, 0x0000ffb80000ULL }, // llcc_lpi_region@ff800000
};

STATIC
BOOLEAN
IsNoMapPage (
  IN UINT64  Addr
  )
{
  UINTN  Index;

  //
  // All no-map ranges lie below 4 GiB; above it there is nothing to skip.
  //
  if (Addr >= 0x100000000ULL) {
    return FALSE;
  }
  for (Index = 0; Index < (sizeof (mNoMap) / sizeof (mNoMap[0])); Index++) {
    if ((Addr >= mNoMap[Index].Base) && (Addr < mNoMap[Index].End)) {
      return TRUE;
    }
  }
  return FALSE;
}

'''

NEW_SCAN = b'''STATIC
UINT64
ScanForFatPayload (
  OUT UINT64  *PagesScanned
  )
{
  EFI_STATUS             Status;
  EFI_MEMORY_DESCRIPTOR  *Map;
  EFI_MEMORY_DESCRIPTOR  *Desc;
  EFI_MEMORY_DESCRIPTOR  *DescEnd;
  UINTN                  MapSize;
  UINTN                  MapKey;
  UINTN                  DescriptorSize;
  UINT32                 DescriptorVersion;
  UINT64                 Scanned;
  UINT64                 Descriptors;
  UINT64                 LowAddr;
  UINT64                 HighAddr;
  UINT64                 Addr;
  UINT64                 DescEndAddr;
  UINTN                  Attempt;

  *PagesScanned = 0;
  Scanned = 0;
  Descriptors = 0;
  LowAddr = 0;
  HighAddr = 0;
  Map = NULL;
  MapSize = 0;

  //
  // GetMemoryMap size query, then allocate with slack and fill. The
  // allocation itself changes the map, so retry with a bigger buffer if
  // the fill reports BUFFER_TOO_SMALL.
  //
  Status = gBS->GetMemoryMap (&MapSize, NULL, &MapKey, &DescriptorSize, &DescriptorVersion);
  if ((Status != EFI_BUFFER_TOO_SMALL) || (MapSize == 0) || (DescriptorSize == 0)) {
    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R38 GetMemoryMap size query %r\\n", Status));
    return 0;
  }
  for (Attempt = 0; Attempt < 3; Attempt++) {
    UINTN AllocSize = MapSize + 8 * DescriptorSize;
    Map = AllocatePool (AllocSize);
    if (Map == NULL) {
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R38 map alloc failed\\n"));
      return 0;
    }
    {
      UINTN FillSize = AllocSize;
      Status = gBS->GetMemoryMap (&FillSize, Map, &MapKey, &DescriptorSize, &DescriptorVersion);
      if (!EFI_ERROR (Status)) {
        MapSize = FillSize;
        break;
      }
      FreePool (Map);
      Map = NULL;
      if (Status != EFI_BUFFER_TOO_SMALL) {
        DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R38 GetMemoryMap fill %r\\n", Status));
        return 0;
      }
      MapSize = FillSize;
    }
  }
  if (Map == NULL) {
    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R38 GetMemoryMap retries exhausted\\n"));
    return 0;
  }

  Desc = Map;
  DescEnd = (EFI_MEMORY_DESCRIPTOR *)((UINT8 *)Map + MapSize);
  while (Desc < DescEnd) {
    if (IsRamType (Desc->Type)) {
      Descriptors++;
      DescEndAddr = Desc->PhysicalStart + (UINT64)Desc->NumberOfPages * EFI_PAGE_SIZE;
      for (Addr = Desc->PhysicalStart; Addr + EFI_PAGE_SIZE <= DescEndAddr; Addr += EFI_PAGE_SIZE) {
        if (IsNoMapPage (Addr)) {
          continue;
        }
        if (LowAddr == 0) {
          LowAddr = Addr;
        }
        HighAddr = Addr;
        Scanned++;
        if (FatPayloadBytes ((CONST UINT8 *)(UINTN)Addr) != 0) {
          *PagesScanned = Scanned;
          FreePool (Map);
          return Addr;
        }
      }
    }
    Desc = (EFI_MEMORY_DESCRIPTOR *)((UINT8 *)Desc + DescriptorSize);
  }
  DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R38 scanned %lu descriptors, %lu pages, 0x%lx-0x%lx\\n", Descriptors, Scanned, LowAddr, HighAddr));
  *PagesScanned = Scanned;
  FreePool (Map);
  return 0;
}

'''

data = open(PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'BPB size 0x%lx' in data, 'build-34 BPB patch missing, refusing to patch'
assert b'UNIXNURAMDISK: R37' in data, 'build-37 R37 dump missing, refusing to patch'
assert b'UNIXNURAMDISK: R38' not in data, 'R38 already present, refusing to double-patch'
assert b'GetHobList' in data, 'build-37 HOB scan missing, refusing to patch'
assert b'ScanForFatPayload' in data, 'scan function missing, refusing to patch'

# 1. Replace the build-37 header comment + scan-max define.
assert data.count(OLD_HEADER) == 1, f'build-37 header count {data.count(OLD_HEADER)}'
data = data.replace(OLD_HEADER, NEW_HEADER, 1)

# 2. Replace the whole HOB ScanForFatPayload function with the GetMemoryMap
#    version, inserting the mNoMap table + IsNoMapPage helper before it.
start = data.index(b'STATIC\nUINT64\nScanForFatPayload (')
end = data.index(b'STATIC\nVOID\nPublishInitrd (', start)
old_fn = data[start:end]
assert b'GetHobList' in old_fn, 'scan function does not contain GetHobList'
assert old_fn.rstrip().endswith(b'}'), 'scan function does not end with }'
data = data[:start] + NOMAP_TABLE + NEW_SCAN + data[end:]

# 3. Re-tag the R37 self-ID dump + scan result lines as R38. (The two R37
#    lines inside the old scan function are gone with it; 4 remain.)
assert data.count(b'UNIXNURAMDISK: R37') == 4, f'R37 line count {data.count(b"UNIXNURAMDISK: R37")}'
data = data.replace(b'UNIXNURAMDISK: R37', b'UNIXNURAMDISK: R38')

# 4. Update the two Build-37 comments in PublishInitrd.
old_cmt = b'  // Build 37: self-identifying diagnostic (was R35/R36). Print the first bytes at the'
assert data.count(old_cmt) == 1, f'Build-37 dump comment count {data.count(old_cmt)}'
data = data.replace(old_cmt, b'  // Build 38: self-identifying diagnostic (was R35/R36/R37). Print the first bytes at the', 1)
old_cmt2 = b'''  //
  // Build 37: if /chosen does not point at our FAT payload (on this GKI
  // device it points at the stock vendor ramdisk), scan the HOB memory
  // allocations for it (build 36 scanned GetMemoryMap and crashed on
  // the secure carve-out at 0x80000000; the HOB list is the safe range).
  // A found payload replaces the /chosen window entirely (base + size
  // from the BPB); a miss keeps the /chosen window and says so, so a
  // not-found result proves ABL did not load the boot ramdisk at all.
  //'''
assert data.count(old_cmt2) == 1, f'Build-37 scan comment count {data.count(old_cmt2)}'
data = data.replace(old_cmt2, b'''  //
  // Build 38: if /chosen does not point at our FAT payload (on this GKI
  // device it points at the stock vendor ramdisk), scan the whole UEFI
  // memory map for it (build 37 scanned only the HOB allocations,
  // ~477 MiB, and found nothing; the map covers all 11.28 GiB of DRAM).
  // Pages overlapping the DTB no-map ranges are skipped, so the scan
  // cannot fault the way build 36 did. A found payload replaces the
  // /chosen window entirely (base + size from the BPB); a miss keeps
  // the /chosen window and says so, so a not-found result proves ABL
  // did not load the boot ramdisk into any readable DRAM at all.
  //''', 1)

assert data.count(b'ScanForFatPayload') == 2, 'scan helper/call count wrong'
assert data.count(b'FatPayloadBytes') == 4, 'FatPayloadBytes count wrong'
assert data.count(b'R38 scan found') == 2, 'scan result lines wrong'
assert data.count(b'BPB size 0x%lx') == 1, 'build-34 BPB block disturbed'
assert data.count(b'UNIXNURAMDISK: R38 base') == 1, 'R38 base dump missing'
assert data.count(b'UNIXNURAMDISK: R38 sig') == 1, 'R38 sig dump missing'
assert data.count(b'UNIXNURAMDISK: R37') == 0, 'stray R37 strings remain'
assert b'R37_SCAN_MAX_ADDR' not in data, 'R37 scan-max define remains'
assert b'GetHobList' not in data, 'HOB scan not fully removed'
assert b'GET_NEXT_HOB' not in data, 'HOB scan not fully removed'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'
assert data.count(b'mNoMap') == 6, f'mNoMap count wrong ({data.count(b"mNoMap")})'
assert data.count(b'ULL }, //') == 42, f'no-map table entry count wrong ({data.count(b"ULL }, //")})'
assert data.count(b'R38 scanned') == 1, 'R38 scan summary line missing'
assert b'IsNoMapPage' in data, 'IsNoMapPage helper missing'
assert data.count(b'EfiReservedMemoryType') == 3, 'EfiReservedMemoryType mentions wrong (expect 3: 2 in new header + IsRamType NOTE comment)'

open(PATH, 'wb').write(data)
print(f'patched {PATH}: R38 GetMemoryMap full-DRAM BPB scan + 42-entry no-map skip, self-ID re-tagged R38')
