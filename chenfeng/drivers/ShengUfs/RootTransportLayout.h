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
  kDmaBytes = kDataOffset + kDataMax,
};
