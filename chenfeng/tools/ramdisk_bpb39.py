#!/usr/bin/env python3
"""Build 39: RamDisk reads the payload at a FIXED ADDRESS (peridot model).

Why (build-38 test, 2026-12-06 video): outcome (b) PROVED. The R38
GetMemoryMap scan covered all 11.28 GiB of readable DRAM (60
descriptors, ~2,779,130 pages, 0x80000000-0xB00000000) and found NO FAT
payload; the /chosen window is the stock vendor ramdisk (head
02 21 4C 18 F2 FE 24 00, sig 0x1F00, bps 12343, tot32 50331952).
ABL never loaded the boot ramdisk into any readable DRAM at all.
The boot ramdisk is not a lookup problem -- it is a delivery problem.

Fix (this script): the payload now travels INSIDE the kernel section
and the BootShim copies it to PAYLOAD_BASE 0xF0000000 (peridot's fixed
address; the fork's xnuloader/loader.c reads the payload from there,
mkxnuimg.py puts it there). The driver checks the fixed address FIRST
with the same strict BPB validation (jump + OEM "MTOO4043" + 512
B/sector + nonzero total sectors + 0xAA55 + volume <= 1 GiB,
sector-aligned), reserves the 64 MiB region with AllocatePages
(AllocateAddress) so UEFI allocations cannot clobber it between DXE
and BDS (best-effort: if the GCD already marks it reserved the call
fails and we proceed anyway, the BPB already validated), and falls
back to the /chosen window and the build-38 GetMemoryMap scan
(unchanged: no address cap, skips the DTB's 42 no-map ranges
page-granularly). 0xF0000000 is inside the DTB /memory region
0xE34B0000-0xFF800000 and overlaps none of the 42 no-map ranges (all
below 0xA7000000 except llcc_lpi at 0xFF800000), so reading it cannot
fault the way build 36's 0x80000000 read did.

Also re-tags the R38 self-ID dump as R39 so the next phone test proves
build 39 ran. The file is LF-only ASCII; replacements are byte-exact
with counts asserted. Run from anywhere; paths are absolute. Refuses
to double-patch. All replacements happen in memory; the file is only
written after every assertion passes.
"""
import sys

PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'

OLD_HEADER = b'''//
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
// scan is safe whichever way the GCD marks the no-map regions.'''

NEW_HEADER = b'''//
// Build 39: fixed-address payload (peridot model; was build 38).
// Build 38 proved the GKI vendor ABL does not load the boot ramdisk
// at all: its GetMemoryMap scan covered all 11.28 GiB of readable
// DRAM (~2,779,130 pages) and found NO FAT payload, and the /chosen
// window is the stock vendor ramdisk (0xB5E47000). So the payload now
// travels INSIDE the kernel section and the BootShim copies it to
// PAYLOAD_BASE 0xF0000000, the fixed address peridot's loader reads
// (fork: xnuloader/loader.c PAYLOAD_BASE, mkxnuimg.py). The driver
// checks the fixed address first (strict BPB validation: jump + OEM
// "MTOO4043" + 512 B/sector + nonzero total sectors + 0xAA55 +
// volume <= 1 GiB, sector-aligned), reserves the region so UEFI
// allocations cannot clobber it before BDS, and falls back to the
// /chosen window and the GetMemoryMap scan (build 38, unchanged:
// no address cap, skips the DTB's 42 no-map ranges page-granularly
// via the mNoMap table below).
// 0xF0000000 is inside the DTB /memory region 0xE34B0000-0xFF800000
// and overlaps none of the 42 no-map ranges (all below 0xA7000000
// except llcc_lpi at 0xFF800000), so reading it cannot fault the way
// build 36's 0x80000000 read did (its IsRamType accepted
// EfiReservedMemoryType). EfiReservedMemoryType stays excluded (build
// 37's IsRamType), so the scan is safe whichever way the GCD marks
// the no-map regions.'''

OLD_DEFINE = b'#define RAM_BLOCK_SIZE  512\n'

NEW_DEFINE = b'''#define RAM_BLOCK_SIZE  512

//
// Build 39: fixed payload address (peridot model). The BootShim copies
// the 64 MiB FAT payload from the kernel section to PAYLOAD_BASE; the
// driver reads it from there first (see the Build 39 comment in
// PublishInitrd). 0xF0000000 is inside the DTB /memory region
// 0xE34B0000-0xFF800000 and overlaps no no-map range.
//
#define PAYLOAD_BASE  0xF0000000ULL
'''

OLD_SCAN = b'''  //
  // Build 38: if /chosen does not point at our FAT payload (on this GKI
  // device it points at the stock vendor ramdisk), scan the whole UEFI
  // memory map for it (build 37 scanned only the HOB allocations,
  // ~477 MiB, and found nothing; the map covers all 11.28 GiB of DRAM).
  // Pages overlapping the DTB no-map ranges are skipped, so the scan
  // cannot fault the way build 36 did. A found payload replaces the
  // /chosen window entirely (base + size from the BPB); a miss keeps
  // the /chosen window and says so, so a not-found result proves ABL
  // did not load the boot ramdisk into any readable DRAM at all.
  //
  if (FatPayloadBytes (mRamBase) == 0) {
    UINT64  Found;
    UINT64  Pages;
    Found = ScanForFatPayload (&Pages);
    if (Found != 0) {
      UINT64  VolumeBytes = FatPayloadBytes ((CONST UINT8 *)(UINTN)Found);
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R38 scan found FAT at 0x%lx after %lu pages, size 0x%lx\\n", Found, Pages, VolumeBytes));
      Start = Found;
      mRamBase = (UINT8 *)(UINTN)Found;
      mSourceBytes = (UINTN)VolumeBytes;
      mLogicalBytes = VolumeBytes;
    } else {
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R38 scan found no FAT payload after %lu pages; using /chosen window\\n", Pages));
    }
  }
'''

NEW_SCAN = b'''  //
  // Build 39: fixed-address payload (peridot model). Build 38 proved
  // ABL does not load the boot ramdisk at all: the GetMemoryMap scan
  // covered all 11.28 GiB of readable DRAM (~2,779,130 pages) and found
  // NO FAT payload, and the /chosen window is the stock vendor ramdisk.
  // So the payload now travels INSIDE the kernel section and the
  // BootShim copies it to PAYLOAD_BASE 0xF0000000 (peridot's
  // PAYLOAD_BASE; the fork's xnuloader reads the payload from there).
  // Check the fixed address FIRST with the same strict BPB validation.
  // 0xF0000000 is inside the DTB /memory region 0xE34B0000-0xFF800000
  // and overlaps none of the 42 no-map ranges (all below 0xA7000000
  // except llcc_lpi at 0xFF800000), so reading it cannot fault the way
  // build 36's 0x80000000 read did. The /chosen window and the
  // GetMemoryMap scan remain as fallbacks. A found payload replaces
  // the /chosen window entirely (base + size from the BPB).
  //
  if (FatPayloadBytes (mRamBase) == 0) {
    UINT64  VolumeBytes = FatPayloadBytes ((CONST UINT8 *)(UINTN)PAYLOAD_BASE);
    if (VolumeBytes != 0) {
      EFI_PHYSICAL_ADDRESS  ReserveAddr = PAYLOAD_BASE;
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R39 fixed payload at 0x%lx, size 0x%lx\\n", (UINT64)PAYLOAD_BASE, VolumeBytes));
      //
      // Reserve the region so UEFI allocations cannot clobber the
      // payload between DXE and BDS (the UniXNU app reads it then).
      // Best-effort: if the GCD already marks it reserved the call
      // fails and we proceed anyway (the BPB already validated).
      //
      Status = gBS->AllocatePages (AllocateAddress, EfiBootServicesData, (UINTN)(VolumeBytes / EFI_PAGE_SIZE), &ReserveAddr);
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R39 reserve %r\\n", Status));
      Start = PAYLOAD_BASE;
      mRamBase = (UINT8 *)(UINTN)PAYLOAD_BASE;
      mSourceBytes = (UINTN)VolumeBytes;
      mLogicalBytes = VolumeBytes;
    } else {
      UINT64  Found;
      UINT64  Pages;
      Found = ScanForFatPayload (&Pages);
      if (Found != 0) {
        VolumeBytes = FatPayloadBytes ((CONST UINT8 *)(UINTN)Found);
        DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R39 scan found FAT at 0x%lx after %lu pages, size 0x%lx\\n", Found, Pages, VolumeBytes));
        Start = Found;
        mRamBase = (UINT8 *)(UINTN)Found;
        mSourceBytes = (UINTN)VolumeBytes;
        mLogicalBytes = VolumeBytes;
      } else {
        DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R39 scan found no FAT payload after %lu pages; using /chosen window\\n", Pages));
      }
    }
  }
'''

data = open(PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'BPB size 0x%lx' in data, 'build-34 BPB patch missing, refusing to patch'
assert b'UNIXNURAMDISK: R38' in data, 'build-38 R38 dump missing, refusing to patch'
assert b'UNIXNURAMDISK: R39' not in data, 'R39 already present, refusing to double-patch'
assert b'PAYLOAD_BASE' not in data, 'PAYLOAD_BASE already present, refusing to double-patch'
assert b'ScanForFatPayload' in data, 'scan function missing, refusing to patch'
assert b'GetHobList' not in data, 'HOB scan present (expected removed in build 38)'

# Capture counts of things this patch must not change.
reserved_before = data.count(b'EfiReservedMemoryType')
nomap_before = data.count(b'mNoMap')
nomap_entries_before = data.count(b'ULL }, //')

# 1. Replace the build-38 header comment with the build-39 one.
assert data.count(OLD_HEADER) == 1, f'build-38 header count {data.count(OLD_HEADER)}'
data = data.replace(OLD_HEADER, NEW_HEADER, 1)

# 2. Add the PAYLOAD_BASE define after RAM_BLOCK_SIZE.
assert data.count(OLD_DEFINE) == 1, f'RAM_BLOCK_SIZE define count {data.count(OLD_DEFINE)}'
data = data.replace(OLD_DEFINE, NEW_DEFINE, 1)

# 3. Replace the build-38 scan block with the fixed-address-first version.
assert data.count(OLD_SCAN) == 1, f'build-38 scan block count {data.count(OLD_SCAN)}'
data = data.replace(OLD_SCAN, NEW_SCAN, 1)

# 4. Re-tag the remaining R38 self-ID/scan lines as R39. The two R38
#    lines inside the old scan block are gone with it; 7 remain.
assert data.count(b'UNIXNURAMDISK: R38') == 7, f'R38 line count {data.count(b"UNIXNURAMDISK: R38")}'
data = data.replace(b'UNIXNURAMDISK: R38', b'UNIXNURAMDISK: R39')

# 5. Update the Build-38 dump comment in PublishInitrd.
old_cmt = b'  // Build 38: self-identifying diagnostic (was R35/R36/R37). Print the first bytes at the'
assert data.count(old_cmt) == 1, f'Build-38 dump comment count {data.count(old_cmt)}'
data = data.replace(old_cmt, b'  // Build 39: self-identifying diagnostic (was R35/R36/R37/R38). Print the first bytes at the', 1)

# 6. Assertions: new content present, old content gone, untouched counts.
assert data.count(b'ScanForFatPayload') == 2, 'scan helper/call count wrong'
assert data.count(b'FatPayloadBytes') == 5, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'
assert data.count(b'R39 scan found') == 2, 'scan result lines wrong'
assert data.count(b'BPB size 0x%lx') == 1, 'build-34 BPB block disturbed'
assert data.count(b'UNIXNURAMDISK: R39 base') == 1, 'R39 base dump missing'
assert data.count(b'UNIXNURAMDISK: R39 sig') == 1, 'R39 sig dump missing'
assert data.count(b'UNIXNURAMDISK: R38') == 0, 'stray R38 strings remain'
assert data.count(b'UNIXNURAMDISK: R39') == 11, f'R39 string count wrong ({data.count(b"UNIXNURAMDISK: R39")})'
assert data.count(b'UNIXNURAMDISK: R39 fixed payload') == 1, 'R39 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R39 reserve') == 1, 'R39 reserve line missing'
assert data.count(b'R39 scanned') == 1, 'R39 scan summary line missing'
assert data.count(b'#define PAYLOAD_BASE  0xF0000000ULL') == 1, 'PAYLOAD_BASE define missing'
assert b'AllocatePages (AllocateAddress, EfiBootServicesData' in data, 'reserve call missing'
assert b'GetHobList' not in data, 'HOB scan reappeared'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'
assert data.count(b'mNoMap') == nomap_before, f'mNoMap count changed ({data.count(b"mNoMap")} vs {nomap_before})'
assert data.count(b'ULL }, //') == nomap_entries_before, f'no-map table entry count changed ({data.count(b"ULL }, //")} vs {nomap_entries_before})'
assert data.count(b'EfiReservedMemoryType') == reserved_before, f'EfiReservedMemoryType count changed ({data.count(b"EfiReservedMemoryType")} vs {reserved_before})'
assert b'IsNoMapPage' in data, 'IsNoMapPage helper missing'

open(PATH, 'wb').write(data)
print('ramdisk_bpb39.py: patched OK')
print(f'  R39 strings: {data.count(b"UNIXNURAMDISK: R39")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}, EfiReservedMemoryType: {data.count(b"EfiReservedMemoryType")} (unchanged)')
