// SPDX-License-Identifier: BSD-2-Clause-Patent
enum : uint32_t {
  kUcdOffset = 4096,
  kRspOffset = 512,
  kPrdtOffset = 1024,
  kDataOffset = 8192,
  // B56: REVERTED to 128 KiB (was 512 KiB in B55). Build 55 proved
  // the 512 KiB bump breaks bring-up: kDmaBytes grew to 532,480 B
  // and the physically-contiguous DMA allocation in hostBringUp
  // never completed -- the build-55 test shows NU-HB-MAP at ~45 s
  // and then NO NU-HB-DMA for ~110 s, so the NOP never ran, part_find
  // never ran, and the rd-wait loop panicked @IOKitBSDInit.cpp:969.
  // The 139,264 B allocation (this value) completed in ~19 s in
  // builds 46/54, so it is the proven size. The read is back to
  // 1408 chunks; the rd-wait extension (B56, IOKitBSDInit.cpp) is
  // what gives it time to finish. A larger transfer size needs a
  // multi-entry PRDT over several smaller buffers, not a bigger
  // single contiguous allocation -- do not just raise this again.
  kDataMax = 131072,
  // B57: number of concurrent UFS lanes for the pipelined container
  // read. Build 56 measured the read at 1408 chunks x 128 KiB, ~0.60 s
  // per chunk (~213 KiB/s, ~14 min): the per-chunk latency is a fixed
  // device-side cost, not data-transfer time, so overlapping commands
  // gives roughly linear gains. 4 lanes x 128 KiB = 4 transfers in
  // flight, expected ~4x (847 s -> ~212 s). Each lane is a SEPARATE
  // 139,264 B physically-contiguous DMA allocation (the build-46/54
  // proven size) -- build 55 proved a single 532,480 B contiguous
  // allocation never completes, so the chunk size stays 128 KiB and
  // the gain comes from concurrency, not from a bigger chunk. A
  // multi-entry PRDT (one 512 KiB transfer over several buffers) was
  // considered and NOT done: it would consume the same 4 buffers the
  // pipeline uses, for the same ~4x gain, and combining both would
  // need 16 buffers (~300 s of bring-up allocation) which eats the
  // savings. The UTRD list lives in lane 0's buffer (4 slots x 32 B
  // = 128 B at +0); each lane has its own UCD (+4096) and data
  // buffer (+8192, 128 KiB) in its own DMA allocation.
  kNumLanes = 4,
  kDmaBytes = kDataOffset + kDataMax,
};

// Build 6/7 (iPhone 13 / iOS 27): the DMA buffer is no longer allocated
// physically contiguous. vm_page_find_contiguous() scans the page array
// for a relocatable run; on this 12 GiB device that took ~19 s for
// 139,264 B in the iPadOS builds, never completed for 532,480 B
// (build 55) or for the extra lane buffers (builds 57/58), and on
// iOS 27 it stalls hostBringUp between NU-HB-MAP and NU-HB-DMA
// (build5 >= 25 s, build6 >= 2 min). Build 6 removed the explicit
// kIOMemoryPhysicallyContiguous flag but passed alignment 16384, and
// this kernel's page_size is 4096 (no __ARM_16K_PG__, BCM2837 config):
// IOBufferMemoryDescriptor::initWithPhysicalMask turns alignment >
// page_size back into kIOMemoryPhysicallyContiguous, so build 6 still
// took the kmem_alloc_contig path and stalled identically. Build 7
// passes page alignment (4096) so the buffer is an ordinary wired
// allocation. Nothing needs physical adjacency: the UTRD page (+0)
// and the UCD page (+4096, holding command/response/PRDT) are each
// one physical page whose address is queried separately, and the
// data region is described to the controller with a multi-entry PRDT
// built from the buffer's physical segments. Segment table for the
// data region [kDataOffset, kDmaBytes), filled at bring-up; count == 0
// means the legacy single contiguous segment at phys + kDataOffset
// (host test harness). 128 KiB needs at most 32 segments at 4 KiB
// granularity; the PRDT area holds 192.
enum : uint32_t { kMaxDataSegments = 40 };
struct DmaDataSegments {
  uint64_t phys[kMaxDataSegments];
  uint32_t length[kMaxDataSegments];
  unsigned count;
};
