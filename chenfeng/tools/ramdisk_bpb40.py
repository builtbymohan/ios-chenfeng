#!/usr/bin/env python3
"""Build 40: map the fixed payload BEFORE the first read (was build 39).

Why (build-39 test, 2026-12-07 photo IMG20261207112913.jpg): the
driver faulted on its FIRST read of PAYLOAD_BASE 0xF0000000 --
translation fault, second level (ESR 0x96000006, FAR 0xF0000000,
ELR RamDiskDxe+0x1E58 ldrb w8,[x0], the first byte read of
FatPayloadBytes, called from PublishInitrd's fixed-address check at
+0x1520 mov w0,#0xF0000000; bl FatPayloadBytes, LR +0x1524; driver
base 0xC1AC3000 -- all verified by disassembly of the fd39 RamDiskDxe
PE32). 0xF0000000 is in NO GCD descriptor: chenfeng's MemoryMapLib
table covers DDR only to 0xE6440000 (end of Display_Reserved) and
declares nothing in 0xE6440000-0x100000000, so the CPU driver built no
page-table entry for it. The DTB /memory region is not the UEFI memory
map; the DTB saying "RAM" does not map it. The build-39 note claiming
a "RamManagerDxe mapped range 0xE6440000-0x100000000" had it
backwards: 0xE6440000 is where the map's coverage ENDS (other
platforms' maps have a "HW Fence" entry starting there). Peridot's map
has the same gap. RamManagerDxe, which maps the RAM-partition usable
ranges, is not in APRIORI and runs after RamDiskDxe. The shim's copy
runs with the MMU off, so it succeeded physically (the phone reached
DXE dispatch); 0xF0000000 is DRAM per the DTB /memory region
0xE34B0000-0xFF800000, and the payload BPB in the image (kernel offset
0x302000) verifies, so the payload is there -- only the UEFI page
table is missing. This is NOT the build-36 failure (synchronous
external abort at a mapped-but-secure address, ESR 0x96000010).

Fix (this script): MapFixedPayload() adds the region to the GCD as
system memory (write-back) and sets its attributes, which makes the
CPU driver create the page-table entry, and verifies the GCD
descriptor afterwards. Only then is the address read. If mapping
fails, the address is NOT read at all -- delivery falls through to
the /chosen window and the GetMemoryMap scan. The delivery is layered
and fault-proof: fixed-address (mapped first) -> /chosen window ->
GetMemoryMap scan, each validated with the strict BPB before use. A
page fault halts the whole boot, so there is no "try it and see" --
the mapping is established first. Placing the payload adjacent to the
FD instead was rejected: the only mapped space next to the FD is the
2 MiB UEFI_FD_Reserved (too small for 64 MiB) and the DXE heap, where
a fixed address could be clobbered by a DXE allocation before the
driver reserves it; 0xF0000000 is in a GCD gap, so nothing can ever
allocate over it.

Also re-tags the R39 self-ID dump as R40. The file is LF-only ASCII;
replacements are byte-exact with counts asserted. Run from anywhere;
paths are absolute. Refuses to double-patch. All replacements happen
in memory; the file is only written after every assertion passes.
The .inf gains DxeServicesTableLib (gDS) in [LibraryClasses]; the DSC
already maps it (SiliciumPkg.dsc.inc).
"""
import sys

C_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c'
INF_PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.inf'

OLD_HEADER = b'''//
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

NEW_HEADER = b'''//
// Build 40: map the fixed payload before reading it (was build 39).
// Build 39 faulted on its FIRST read of PAYLOAD_BASE 0xF0000000:
// translation fault, second level (ESR 0x96000006, FAR 0xF0000000,
// ELR RamDiskDxe+0x1E58 ldrb w8,[x0], the first byte read of
// FatPayloadBytes, called from PublishInitrd's fixed-address check
// at +0x1520 mov w0,#0xF0000000; bl FatPayloadBytes, LR +0x1524;
// driver base 0xC1AC3000 -- all verified by disassembly of the fd39
// RamDiskDxe PE32). 0xF0000000 is in NO GCD descriptor: chenfeng's
// MemoryMapLib table covers DDR only to 0xE6440000 (end of
// Display_Reserved) and declares nothing in 0xE6440000-0x100000000,
// so the CPU driver built no page-table entry for it. (The DTB
// /memory region is not the UEFI memory map; the DTB saying "RAM"
// does not map it. The build-39 note claiming a "RamManagerDxe
// mapped range 0xE6440000-0x100000000" had it backwards: 0xE6440000
// is where the map's coverage ENDS. Peridot's map has the same gap.
// RamManagerDxe, which maps the RAM-partition usable ranges, is not
// in APRIORI and runs after RamDiskDxe.) The shim's copy runs with
// the MMU off, so it succeeded physically (the phone reached DXE
// dispatch); 0xF0000000 is DRAM per the DTB /memory region
// 0xE34B0000-0xFF800000, and the payload BPB in the image (kernel
// offset 0x302000) verifies, so the payload is there -- only the UEFI
// page table is missing.
// Fix: MapFixedPayload() adds the region to the GCD as system memory
// (write-back) and sets its attributes, which makes the CPU driver
// create the page-table entry, and verifies the GCD descriptor
// afterwards. Only then is the address read. If mapping fails, the
// address is NOT read at all -- delivery falls through to the
// /chosen window and the GetMemoryMap scan (build 38, unchanged:
// no address cap, skips the DTB's 42 no-map ranges page-granularly
// via the mNoMap table below). The delivery is layered and
// fault-proof: fixed-address (mapped first) -> /chosen -> scan, each
// validated with the strict BPB before use. A page fault halts the
// whole boot, so there is no "try it and see" -- the mapping is
// established first. EfiReservedMemoryType stays excluded (build
// 37's IsRamType; build 36's IsRamType accepted EfiReservedMemoryType
// and its scan faulted on the secure hypervisor memory), so the scan
// is safe whichever way the GCD marks the no-map regions.'''

OLD_INCLUDE = b'#include <Library/DebugLib.h>\n'

NEW_INCLUDE = b'''#include <Library/DebugLib.h>
#include <Library/DxeServicesTableLib.h>
'''

OLD_DEFINE = b'''//
// Build 39: fixed payload address (peridot model). The BootShim copies
// the 64 MiB FAT payload from the kernel section to PAYLOAD_BASE; the
// driver reads it from there first (see the Build 39 comment in
// PublishInitrd). 0xF0000000 is inside the DTB /memory region
// 0xE34B0000-0xFF800000 and overlaps no no-map range.
//
#define PAYLOAD_BASE  0xF0000000ULL
'''

NEW_DEFINE = b'''//
// Build 40: fixed payload address and size (peridot model). The
// BootShim copies the 64 MiB FAT payload from the kernel section to
// PAYLOAD_BASE; the driver maps the region first (MapFixedPayload),
// then reads it (see the Build 40 comment in PublishInitrd).
// 0xF0000000 is inside the DTB /memory region 0xE34B0000-0xFF800000
// and overlaps no no-map range, and the shim's MMU-off copy proves
// it is physically writable DRAM -- but it is in NO GCD descriptor,
// so it must be mapped before the first read (build 39 faulted).
//
#define PAYLOAD_BASE  0xF0000000ULL
#define PAYLOAD_SIZE  0x4000000ULL
'''

OLD_SCAN = b'''  //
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

NEW_SCAN = b'''  //
  // Build 40: layered, fault-proof payload delivery (was build 39).
  // Order: fixed-address (mapped first) -> /chosen window ->
  // GetMemoryMap scan. Each path is validated with the strict BPB
  // before use, and a failed path falls through to the next one
  // instead of crashing. The fixed-address path is first because it
  // is the one the BootShim was built to deliver; the /chosen window
  // is the stock vendor ramdisk on this GKI device (never FAT), and
  // the scan is the last resort (build 38 proved ABL loads the boot
  // ramdisk into no readable DRAM at all).
  //
  // The fixed-address read is NEVER attempted on an unmapped
  // address. Build 39 read PAYLOAD_BASE directly and faulted:
  // translation fault, second level (ESR 0x96000006, FAR 0xF0000000,
  // ELR RamDiskDxe+0x1E58 ldrb w8,[x0] -- the first byte read of
  // FatPayloadBytes). 0xF0000000 is in NO GCD descriptor: chenfeng's
  // MemoryMapLib table covers DDR only to 0xE6440000 (end of
  // Display_Reserved) and declares nothing in 0xE6440000-0x100000000,
  // so the CPU driver built no page-table entry for it. (The DTB
  // /memory region is not the UEFI memory map; the DTB saying "RAM"
  // does not map it. The build-39 note claiming a "RamManagerDxe
  // mapped range 0xE6440000-0x100000000" had it backwards: 0xE6440000
  // is where the map's coverage ENDS.) MapFixedPayload() adds the
  // region to the GCD as system memory and sets its attributes,
  // which makes the CPU driver create the page-table entry, and
  // verifies the GCD descriptor afterwards. Only then is the address
  // read. If mapping fails, the address is NOT read at all.
  //
  {
    BOOLEAN  Found = FALSE;
    UINT64   VolumeBytes;

    if (MapFixedPayload ()) {
      VolumeBytes = FatPayloadBytes ((CONST UINT8 *)(UINTN)PAYLOAD_BASE);
      if (VolumeBytes != 0) {
        EFI_PHYSICAL_ADDRESS  ReserveAddr = PAYLOAD_BASE;
        DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 fixed payload at 0x%lx, size 0x%lx\\n", (UINT64)PAYLOAD_BASE, VolumeBytes));
        //
        // Reserve the region so UEFI allocations cannot clobber the
        // payload between DXE and BDS (the UniXNU app reads it then).
        // This now succeeds: the region is in the GCD (MapFixedPayload
        // added it), so AllocatePages can reserve it.
        //
        Status = gBS->AllocatePages (AllocateAddress, EfiBootServicesData, (UINTN)(VolumeBytes / EFI_PAGE_SIZE), &ReserveAddr);
        DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 reserve %r\\n", Status));
        Start = PAYLOAD_BASE;
        mRamBase = (UINT8 *)(UINTN)PAYLOAD_BASE;
        mSourceBytes = (UINTN)VolumeBytes;
        mLogicalBytes = VolumeBytes;
        Found = TRUE;
      } else {
        DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 fixed payload not FAT (mapped, BPB invalid)\\n"));
      }
    } else {
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 fixed payload not mapped, skipping fixed address\\n"));
    }

    if (!Found && (FatPayloadBytes (mRamBase) != 0)) {
      //
      // /chosen window is a FAT payload. Not on this GKI device
      // (/chosen is the stock vendor ramdisk), but keep the path:
      // the BPB extension above already set mLogicalBytes from it,
      // and Start/mRamBase already point at it.
      //
      DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 using /chosen window 0x%lx size 0x%lx\\n", Start, mLogicalBytes));
      Found = TRUE;
    }

    if (!Found) {
      UINT64  FoundAddr;
      UINT64  Pages;
      FoundAddr = ScanForFatPayload (&Pages);
      if (FoundAddr != 0) {
        VolumeBytes = FatPayloadBytes ((CONST UINT8 *)(UINTN)FoundAddr);
        DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 scan found FAT at 0x%lx after %lu pages, size 0x%lx\\n", FoundAddr, Pages, VolumeBytes));
        Start = FoundAddr;
        mRamBase = (UINT8 *)(UINTN)FoundAddr;
        mSourceBytes = (UINTN)VolumeBytes;
        mLogicalBytes = VolumeBytes;
        Found = TRUE;
      } else {
        DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 scan found no FAT payload after %lu pages; using /chosen window\\n", Pages));
      }
    }
  }
'''

MAP_HELPER_ANCHOR = b'''STATIC
VOID
PublishInitrd (
'''

MAP_HELPER = b'''//
// Build 40: map the fixed payload region before the first read.
// (Build 39 faulted reading PAYLOAD_BASE: the address is in NO GCD
// descriptor -- chenfeng's MemoryMapLib table covers DDR only to
// 0xE6440000 and declares nothing in 0xE6440000-0x100000000 -- so the
// CPU driver built no page-table entry for it and the read faulted
// with a translation fault, second level (ESR 0x96000006). The DTB
// /memory region is not the UEFI memory map. A page fault halts the
// whole boot, so the mapping is established FIRST: add the region to
// the GCD as system memory (write-back) and set its attributes, which
// makes the CPU driver create the page-table entry. Only then is the
// address read. If either step fails, the address is NOT read at all
// -- the caller falls through to the /chosen window and the scan.
// The shim's copy to 0xF0000000 runs with the MMU off, so it
// succeeded physically (the phone reached DXE dispatch); 0xF0000000
// is DRAM per the DTB /memory region 0xE34B0000-0xFF800000, and the
// payload BPB in the image (kernel offset 0x302000) verifies, so the
// payload is there -- only the UEFI page table is missing.)
//
STATIC
BOOLEAN
MapFixedPayload (
  VOID
  )
{
  EFI_STATUS                       Status;
  EFI_GCD_MEMORY_SPACE_DESCRIPTOR  GcdDesc;

  Status = gDS->GetMemorySpaceDescriptor (PAYLOAD_BASE, &GcdDesc);
  if (!EFI_ERROR (Status)) {
    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 fixed region already in GCD, type 0x%x attr 0x%lx\\n", GcdDesc.GcdMemoryType, GcdDesc.Attributes));
  } else {
    Status = gDS->AddMemorySpace (
                    EfiGcdMemoryTypeSystemMemory,
                    PAYLOAD_BASE,
                    PAYLOAD_SIZE,
                    EFI_MEMORY_WB
                    );
    DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 AddMemorySpace %r\\n", Status));
    if (EFI_ERROR (Status)) {
      return FALSE;
    }
  }

  Status = gDS->SetMemorySpaceAttributes (PAYLOAD_BASE, PAYLOAD_SIZE, EFI_MEMORY_WB);
  DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 SetMemorySpaceAttributes %r\\n", Status));
  if (EFI_ERROR (Status)) {
    return FALSE;
  }

  Status = gDS->GetMemorySpaceDescriptor (PAYLOAD_BASE, &GcdDesc);
  DEBUG ((DEBUG_ERROR, "UNIXNURAMDISK: R40 GCD verify %r type 0x%x attr 0x%lx\\n", Status, GcdDesc.GcdMemoryType, GcdDesc.Attributes));
  return !EFI_ERROR (Status) && ((GcdDesc.Attributes & EFI_MEMORY_WB) != 0);
}

STATIC
VOID
PublishInitrd (
'''

OLD_INF_LIBS = b'''[LibraryClasses]
  BaseLib
  BaseMemoryLib
  DebugLib
  FdtLib
'''

NEW_INF_LIBS = b'''[LibraryClasses]
  BaseLib
  BaseMemoryLib
  DebugLib
  DxeServicesTableLib
  FdtLib
'''

data = open(C_PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'
assert b'BPB size 0x%lx' in data, 'build-34 BPB patch missing, refusing to patch'
assert b'UNIXNURAMDISK: R39' in data, 'build-39 R39 dump missing, refusing to patch'
assert b'UNIXNURAMDISK: R40' not in data, 'R40 already present, refusing to double-patch'
assert b'MapFixedPayload' not in data, 'MapFixedPayload already present, refusing to double-patch'
assert b'PAYLOAD_SIZE' not in data, 'PAYLOAD_SIZE already present, refusing to double-patch'
assert b'DxeServicesTableLib' not in data, 'DxeServicesTableLib already in .c, refusing to double-patch'
assert b'ScanForFatPayload' in data, 'scan function missing, refusing to patch'
assert b'GetHobList' not in data, 'HOB scan present (expected removed in build 38)'

# Capture counts of things this patch must not change.
reserved_before = data.count(b'EfiReservedMemoryType')
nomap_before = data.count(b'mNoMap')
nomap_entries_before = data.count(b'ULL }, //')
r39_before = data.count(b'UNIXNURAMDISK: R39')
assert r39_before == 11, f'R39 string count {r39_before} != 11'

# 1. Replace the build-39 header comment with the build-40 one.
assert data.count(OLD_HEADER) == 1, f'build-39 header count {data.count(OLD_HEADER)}'
data = data.replace(OLD_HEADER, NEW_HEADER, 1)

# 2. Add the DxeServicesTableLib include (gDS) after DebugLib.
assert data.count(OLD_INCLUDE) == 1, f'DebugLib include count {data.count(OLD_INCLUDE)}'
data = data.replace(OLD_INCLUDE, NEW_INCLUDE, 1)

# 3. Replace the PAYLOAD_BASE define block (adds PAYLOAD_SIZE, corrects the mapping claim).
assert data.count(OLD_DEFINE) == 1, f'PAYLOAD_BASE define block count {data.count(OLD_DEFINE)}'
data = data.replace(OLD_DEFINE, NEW_DEFINE, 1)

# 4. Insert the MapFixedPayload helper before PublishInitrd.
assert data.count(MAP_HELPER_ANCHOR) == 1, f'PublishInitrd anchor count {data.count(MAP_HELPER_ANCHOR)}'
data = data.replace(MAP_HELPER_ANCHOR, MAP_HELPER, 1)

# 5. Replace the build-39 delivery block with the build-40 layered block.
assert data.count(OLD_SCAN) == 1, f'build-39 scan block count {data.count(OLD_SCAN)}'
data = data.replace(OLD_SCAN, NEW_SCAN, 1)

# 6. Re-tag the remaining R39 self-ID/scan lines as R40. The four R39
#    lines inside the old scan block are gone with it; 7 remain.
assert data.count(b'UNIXNURAMDISK: R39') == 7, f'R39 line count {data.count(b"UNIXNURAMDISK: R39")}'
data = data.replace(b'UNIXNURAMDISK: R39', b'UNIXNURAMDISK: R40')

# 7. Update the Build-39 dump comment in PublishInitrd.
old_cmt = b'  // Build 39: self-identifying diagnostic (was R35/R36/R37/R38). Print the first bytes at the'
assert data.count(old_cmt) == 1, f'Build-39 dump comment count {data.count(old_cmt)}'
data = data.replace(old_cmt, b'  // Build 40: self-identifying diagnostic (was R35/R36/R37/R38/R39). Print the first bytes at the', 1)

# 8. Assertions: new content present, old content gone, untouched counts.
assert data.count(b'ScanForFatPayload') == 2, 'scan helper/call count wrong'
assert data.count(b'FatPayloadBytes') == 8, f'FatPayloadBytes count wrong ({data.count(b"FatPayloadBytes")})'  # def + scan call + 3 block calls + 3 comment mentions
assert data.count(b'MapFixedPayload') == 6, f'MapFixedPayload count wrong ({data.count(b"MapFixedPayload")})'  # def + call + 4 comment mentions
assert data.count(b'R40 scan found') == 2, 'scan result lines wrong'
assert data.count(b'BPB size 0x%lx') == 1, 'build-34 BPB block disturbed'
assert data.count(b'UNIXNURAMDISK: R40 base') == 1, 'R40 base dump missing'
assert data.count(b'UNIXNURAMDISK: R40 sig') == 1, 'R40 sig dump missing'
assert data.count(b'UNIXNURAMDISK: R39') == 0, 'stray R39 strings remain'
assert data.count(b'UNIXNURAMDISK: R40') == 18, f'R40 string count wrong ({data.count(b"UNIXNURAMDISK: R40")})'
assert data.count(b'UNIXNURAMDISK: R40 fixed payload at') == 1, 'R40 fixed-payload line missing'
assert data.count(b'UNIXNURAMDISK: R40 fixed payload not FAT') == 1, 'R40 fixed-not-FAT line missing'
assert data.count(b'UNIXNURAMDISK: R40 fixed payload not mapped') == 1, 'R40 fixed-not-mapped line missing'
assert data.count(b'UNIXNURAMDISK: R40 reserve') == 1, 'R40 reserve line missing'
assert data.count(b'UNIXNURAMDISK: R40 AddMemorySpace') == 1, 'R40 AddMemorySpace line missing'
assert data.count(b'UNIXNURAMDISK: R40 SetMemorySpaceAttributes') == 1, 'R40 SetMemorySpaceAttributes line missing'
assert data.count(b'UNIXNURAMDISK: R40 GCD verify') == 1, 'R40 GCD verify line missing'
assert data.count(b'R40 scanned') == 1, 'R40 scan summary line missing'
assert data.count(b'#define PAYLOAD_BASE  0xF0000000ULL') == 1, 'PAYLOAD_BASE define missing'
assert data.count(b'#define PAYLOAD_SIZE  0x4000000ULL') == 1, 'PAYLOAD_SIZE define missing'
assert data.count(b'DxeServicesTableLib') == 1, 'DxeServicesTableLib include missing'
assert b'AllocatePages (AllocateAddress, EfiBootServicesData' in data, 'reserve call missing'
assert b'GetHobList' not in data, 'HOB scan reappeared'
assert b'gBS->GetMemoryMap' in data, 'GetMemoryMap scan missing'
assert b'gDS->AddMemorySpace' in data, 'AddMemorySpace call missing'
assert b'gDS->SetMemorySpaceAttributes' in data, 'SetMemorySpaceAttributes call missing'
assert b'gDS->GetMemorySpaceDescriptor' in data, 'GetMemorySpaceDescriptor call missing'
assert b'EfiGcdMemoryTypeSystemMemory' in data, 'GCD system-memory type missing'
assert data.count(b'mNoMap') == nomap_before, f'mNoMap count changed ({data.count(b"mNoMap")} vs {nomap_before})'
assert data.count(b'ULL }, //') == nomap_entries_before, f'no-map table entry count changed ({data.count(b"ULL }, //")} vs {nomap_entries_before})'
assert data.count(b'EfiReservedMemoryType') == reserved_before, f'EfiReservedMemoryType count changed ({data.count(b"EfiReservedMemoryType")} vs {reserved_before})'
assert b'IsNoMapPage' in data, 'IsNoMapPage helper missing'

open(C_PATH, 'wb').write(data)

# 9. Patch the .inf: add DxeServicesTableLib to [LibraryClasses].
inf = open(INF_PATH, 'rb').read()
assert b'\r' not in inf, 'unexpected CR in .inf'
assert b'DxeServicesTableLib' not in inf, 'DxeServicesTableLib already in .inf'
assert inf.count(OLD_INF_LIBS) == 1, f'.inf LibraryClasses block count {inf.count(OLD_INF_LIBS)}'
inf = inf.replace(OLD_INF_LIBS, NEW_INF_LIBS, 1)
assert inf.count(b'DxeServicesTableLib') == 1, 'DxeServicesTableLib not added to .inf'
open(INF_PATH, 'wb').write(inf)

print('ramdisk_bpb40.py: patched OK')
print(f'  R40 strings: {data.count(b"UNIXNURAMDISK: R40")}, FatPayloadBytes: {data.count(b"FatPayloadBytes")}, MapFixedPayload: {data.count(b"MapFixedPayload")}, EfiReservedMemoryType: {data.count(b"EfiReservedMemoryType")} (unchanged)')
print('  .inf: DxeServicesTableLib added to [LibraryClasses]')
