// SPDX-License-Identifier: BSD-2-Clause-Patent
// Shared production command path. Included inside the root transport namespace.
// The host harness replaces only MMIO, DMA synchronization, clock and lock primitives.

// Build 6: physical segments of the host data region, filled by
// hostBringUp (see RootTransportLayout.h). count == 0 keeps the legacy
// single-entry PRDT at gHost.phys + kDataOffset (host test harness,
// whose buffer really is contiguous).
static DmaDataSegments gHostDataSegments;

// Build 7: physical address of the UCD page (virt + kUcdOffset), filled
// by hostBringUp. The DMA buffer is not physically contiguous, so the
// UCD page is not at gHost.phys + kUcdOffset; the UTRD entry carries
// this address explicitly. 0 keeps the legacy contiguous layout (host
// test harness).
static uint64_t gHostUcdPhys;

// Fill the PRDT at `prd` for `dataBytes` of the data region described
// by `segments` (or the single contiguous segment at `contigPhys` when
// segments->count == 0). Returns the entry count, or 0 if the segments
// do not cover dataBytes. Each entry is {base lo, base hi, 0, len-1}.
static unsigned buildDataPrdt (uint32_t *prd, const DmaDataSegments *segments,
                               uint64_t contigPhys, uint32_t dataBytes)
{
  if (!segments->count) {
    prd[0] = static_cast<uint32_t> (contigPhys);
    prd[1] = static_cast<uint32_t> (contigPhys >> 32);
    prd[2] = 0;
    prd[3] = dataBytes - 1;
    return 1;
  }
  unsigned entries = 0;
  uint32_t remaining = dataBytes;
  for (unsigned index = 0; index < segments->count && remaining; index++) {
    uint32_t length = segments->length[index];
    if (length > remaining) {
      length = remaining;
    }
    prd[entries * 4 + 0] = static_cast<uint32_t> (segments->phys[index]);
    prd[entries * 4 + 1] = static_cast<uint32_t> (segments->phys[index] >> 32);
    prd[entries * 4 + 2] = 0;
    prd[entries * 4 + 3] = length - 1;
    entries++;
    remaining -= length;
  }
  return remaining ? 0 : entries;
}
struct HardwareTransferPort {
  uint64_t deadline;
  // B57: UTRD slot this port polls (0 = the original single-lane path;
  // 1..3 = the extra pipelined lanes). Defaults to 0 so every existing
  // caller (hostSubmit, hostNop, hostQuery*, hostScsi*) is unchanged.
  // slotBit() is this lane's doorbell bit; completedOcs() reads this
  // lane's UTRD (slot N at gHost.virt + N*32, OCS at +8). The invalidate
  // covers all 4 UTRD slots (128 B) so any lane's OCS is fresh.
  uint32_t lane = 0;
  uint32_t slotBit () { return 1u << lane; }
  uint32_t doorbell () { return read32 (gHost.hc, 0x58); }
  uint32_t interrupt () { return read32 (gHost.hc, 0x20); }
  uint32_t completedOcs () {
    cacheInvalidate (gHost.virt, 128);
    return *reinterpret_cast<volatile uint32_t *> (gHost.virt + lane * 32 + 8) & 0xff;
  }
  bool expired () { return mach_absolute_time () >= deadline; }
  // B55: tight spin -- no IODelay pacing in the poll loop. IODelay
  // calls delay_for_interval, which can take the blocking path on
  // this port (build 50/51: IOSleep never returns; the timebase is
  // effectively frozen per build 52, so a delay primitive that waits
  // on a deadline is suspect here). The poll loop is already bounded
  // by the poll count (5M, TransferPoll.h) and the deadline, so a
  // no-op delay cannot spin forever; it only makes completion
  // detection as fast as the MMIO reads allow. The per-iteration
  // cost is now two MMIO reads + branches, so the old 500k poll
  // bound would have been ~0.125 s of wall time -- far too short
  // for a slow 512 KiB transfer -- which is why the bound is raised
  // to 5M alongside this (TransferPoll.h).
  void delay () { }
};

static void putBe32 (uint8_t *at, uint32_t value)
{
  at[0] = static_cast<uint8_t> (value >> 24);
  at[1] = static_cast<uint8_t> (value >> 16);
  at[2] = static_cast<uint8_t> (value >> 8);
  at[3] = static_cast<uint8_t> (value);
}

static uint32_t loadBe32 (const uint8_t *at)
{
  return (uint32_t (at[0]) << 24) | (uint32_t (at[1]) << 16) | (uint32_t (at[2]) << 8) | at[3];
}

// Issue the UPIU already placed at gHost.virt + kUcdOffset through request slot 0. `direction` is
// the UTRD data direction (0 none, 1 from host, 2 to host). Direction 1 is reachable only through hostWrite4k, which
// confines it to the persistent store window. Returns the overall command status
// (0 = completed) in *ocs. Timeout/fatal status quarantines the allocation.
static IOReturn hostSubmit (uint32_t direction, uint32_t dataBytes, uint32_t timeoutUs, uint32_t *ocs)
{
  *ocs = 15;
  if (!timeoutUs || dataBytes > kDataMax || (dataBytes & 3) ||
      (dataBytes ? (direction != 1 && direction != 2) : direction != 0)) return kIOReturnBadArgument;
  if (gHost.poisoned) return kIOReturnNotReady;
  // B57: check only THIS slot's doorbell bit (slot 0). The old != 0
  // poisoned if ANY slot was in flight; with 4 pipelined lanes that
  // would poison on every other lane's transfer. hostSubmit is only
  // ever called for slot 0 (the single-lane path), so & 1u is the
  // correct check for it.
  if (read32 (gHost.hc, 0x58) & 1u) {
    gHost.poisoned = true;
    gHost.ready = false;
    return recordTransport (kIOReturnBusy, *ocs);
  }
  if (read32 (gHost.hc, 0x20) & kUfsFatalStatus) {
    gHost.poisoned = true;
    gHost.ready = false;
    return recordTransport (kIOReturnIOError, *ocs);
  }
  gRootDiagnostic.command++;
  gRootDiagnostic.type = gHost.virt[kUcdOffset];
  gRootDiagnostic.lun = gHost.virt[kUcdOffset + 2];
  gRootDiagnostic.opcode = gHost.virt[kUcdOffset + (gRootDiagnostic.type == 1 ? 16 : 12)];
  gRootDiagnostic.scsi = 0xffff;
  gRootDiagnostic.response = 0;
  gRootDiagnostic.protocol = 0;
  gRootDiagnostic.residual = 0;
  gRootDiagnostic.sense = 0;
  uint8_t *utrd = gHost.virt;
  uint64_t ucdPhys = gHostUcdPhys ? gHostUcdPhys : gHost.phys + kUcdOffset;
  uint32_t *words = reinterpret_cast<uint32_t *> (utrd);
  for (unsigned index = 0; index < 8; index++) {
    words[index] = 0;
  }
  words[0] = 0x10000000U | (direction << 25);
  words[2] = 0x0fU;
  words[4] = static_cast<uint32_t> (ucdPhys);
  words[5] = static_cast<uint32_t> (ucdPhys >> 32);
  words[6] = (512U >> 2) | ((kRspOffset >> 2) << 16);
  words[7] = (kPrdtOffset >> 2) << 16;
  if (dataBytes) {
    uint32_t *prd = reinterpret_cast<uint32_t *> (gHost.virt + kUcdOffset + kPrdtOffset);
    unsigned entries = buildDataPrdt (prd, &gHostDataSegments,
                                      gHost.phys + kDataOffset, dataBytes);
    if (!entries) return kIOReturnBadArgument;
    words[7] |= entries;
  }
  cacheCivac (gHost.virt, kDataOffset + dataBytes);
  hostWrite (0x20, 1);  // Acknowledge completion only; preserve error evidence.
  HardwareTransferPort port;
  clock_interval_to_deadline (timeoutUs, kMicrosecondScale, &port.deadline);
  // B47: pre-ring state -- if NU-POLL-ENTER never follows, the stall is in
  // the doorbell write itself (its trailing dsb).
  IOLog ("NU-SUBMIT db=%08x is=%08x\n", read32 (gHost.hc, 0x58), read32 (gHost.hc, 0x20));
  hostWrite (0x58, 1);
  UfsTransferPoll state;
  UfsTransferEnd end = pollUfsTransfer (port, state);
  gRootDiagnostic.polls = state.polls;
  gRootDiagnostic.dbSeen = state.doorbellSeen;
  gRootDiagnostic.isSeen = state.interruptSeen;
  *ocs = state.ocs;
  if (end != UfsTransferEnd::Completed) {
    // No cancel/reset/retry: the controller may still own the buffer, even
    // with DB=0. Keep it allocated and prohibit all subsequent CPU writes.
    gHost.poisoned = true;
    gHost.ready = false;
    IOReturn result = recordTransport (end == UfsTransferEnd::Timeout ? kIOReturnTimeout : kIOReturnIOError, *ocs);
    // B47: make a failed command visible -- poll state + HC + SMMU fault
    // registers at the moment of failure (build 46 hung silently here).
    // Read fresh: gRootDiagnostic's register fields are only populated
    // when native-ufs-diagnostics=1, which this build does not set.
    uint32_t failHcs = read32 (gHost.hc, 0x30), failHce = read32 (gHost.hc, 0x34);
    uint32_t failDb = read32 (gHost.hc, 0x58), failIs = read32 (gHost.hc, 0x20);
    uint32_t failGfsr = gHost.smmu ? read32 (gHost.smmu, 0x48) : 0xffffffffU;
    uint32_t failFsr = gHost.cb ? read32 (gHost.cb, 0x58) : 0xffffffffU;
    uint64_t failFar = gHost.cb ? (uint64_t (read32 (gHost.cb, 0x60)) |
                                   (uint64_t (read32 (gHost.cb, 0x64)) << 32)) : 0xffffffffffffffffULL;
    IOLog ("NU-SUBMIT-FAIL end=%d polls=%u dbSeen=%08x isSeen=%08x ocs=%u hcs=%08x hce=%08x db=%08x is=%08x gfsr=%08x fsr=%08x far=%llx\n",
           (int) end, state.polls, state.doorbellSeen, state.interruptSeen, *ocs,
           failHcs, failHce, failDb, failIs, failGfsr, failFsr,
           (unsigned long long) failFar);
    return result;
  }
  cacheInvalidate (gHost.virt, kDataOffset + dataBytes);
  gRootDiagnostic.response = loadBe32 (gHost.virt + kUcdOffset + kRspOffset);
  return recordTransport (*ocs == 0 ? kIOReturnSuccess : kIOReturnIOError, *ocs);
}

static bool hostClearUcd (void)
{
  if (gHost.poisoned) return false;
  // Check before touching the command/response area, not just before ringing.
  // B57: check only slot 0's doorbell bit (same reason as hostSubmit).
  // hostClearUcd is only ever called for slot 0 (the single-lane path).
  if (read32 (gHost.hc, 0x58) & 1u) {
    gHost.poisoned = true;
    gHost.ready = false;
    recordTransport (kIOReturnBusy, 15);
    return false;
  }
  if (read32 (gHost.hc, 0x20) & kUfsFatalStatus) {
    gHost.poisoned = true;
    gHost.ready = false;
    recordTransport (kIOReturnIOError, 15);
    return false;
  }
  uint32_t *words = reinterpret_cast<uint32_t *> (gHost.virt + kUcdOffset);
  for (unsigned index = 0; index < (kPrdtOffset + 16) / 4; index++) {
    words[index] = 0;
  }
  return true;
}

static IOReturn hostProtocolError (uint32_t reason)
{
  gRootDiagnostic.protocol = reason;
  gHost.ready = false;
  gHost.poisoned = true;
  return recordTransport (kIOReturnIOError, gRootDiagnostic.ocs);
}

// Validate a completed response before interpreting zero-filled status bytes.
// Protocol codes: 1 type, 2 task tag, 3 LUN, 4 length/EHS, 5 query echo,
// 6 short/overrun transfer, 7 nonzero NOP result.
// B57: lane parameter (default 0 = the single-lane path, unchanged).
// The pipelined read validates each lane's own response area
// (gLanes[lane], set up in hostBringUp); lane 0's area IS gHost's.
// gLanes is defined in NativeUfs.cpp right after gHost, before this
// file is included, and gLanes[0] is set before any hostScsiDir call,
// so this is always valid when called.
static IOReturn hostResponseHeader (uint8_t type, uint8_t lun, uint8_t tag, unsigned lane = 0)
{
  const uint8_t *rsp = gLanes[lane].virt + kUcdOffset + kRspOffset;
  if (rsp[0] != type) return hostProtocolError (1);
  if (rsp[3] != tag) return hostProtocolError (2);
  if (rsp[2] != lun) return hostProtocolError (3);
  unsigned length = (unsigned (rsp[10]) << 8) | rsp[11];
  if (rsp[8] || length > 512 - 32) return hostProtocolError (4);
  return kIOReturnSuccess;
}

// B50: retry-mode UCD clear -- zeroes the command/response area WITHOUT
// re-reading the HC registers. Build 49 proved the retry loop stalls after
// try=0's NU-NOP-RESULT (no try=1, no panic, kernel otherwise alive): the
// stall is in IOSleep(50) or in hostClearUcd()'s read32(0x58)/read32(0x20).
// B51 correction: IOSleep is NOT a spin -- it calls delay_for_interval,
// which BLOCKS the thread when ml_delay_should_spin is false, and the
// deadline wakeup never arrives on this port (build 50 proved it: RETRY
// try=1 printed, WAKE try=1 never did). The retry delay now uses
// hostDelayMsRetry (timer-independent spin). The remaining suspect
// for a stall on retries is a
// stalled MMIO read -- the HC register block stops answering after the
// ABORTED transfer (the build-45/46 failure mode: a clock-gated register
// block never answers the bus). The poll loop just read those same
// registers successfully moments ago, so re-reading them on a retry adds
// no information and risks the stall. Skip the reads on retries; the
// poisoned flag is plain memory (safe to read), and hostSubmit's own
// entry check still guards the re-submit. If the stall was the MMIO
// read, the retry now proceeds; if it was the delay, the NU-NOP-RETRY /
// NU-NOP-WAKE logs below prove it on-device.
static bool hostClearUcdRetry (void)
{
  if (gHost.poisoned) return false;
  uint32_t *words = reinterpret_cast<uint32_t *> (gHost.virt + kUcdOffset);
  for (unsigned index = 0; index < (kPrdtOffset + 16) / 4; index++) {
    words[index] = 0;
  }
  return true;
}

// B51: timer-independent delay for the NOP retry loop. Build 50 proved
// IOSleep never returns on this port: NU-NOP-RETRY try=1 printed and
// NU-NOP-WAKE try=1 never did (on screen ~30 s of video), while the rest
// of the kernel kept running (nvram sync, AppleImage4). IOSleep is NOT a
// spin despite the "Spin for indicated number of milliseconds" comment
// in IOLib.cpp: it calls delay_for_interval, and
// _clock_delay_until_deadline_with_leeway BLOCKS the thread
// (assert_wait_deadline + thread_block) whenever ml_delay_should_spin
// is false, preemption_level is 0 and interrupts are enabled -- and the
// deadline wakeup never arrives on this port (the timer interrupt does
// not deliver in this bring-up state). Spin on mach_absolute_time()
// instead -- the same primitive machine_delay_until uses and the same
// shape as hostWaitRegister (RootQueue.h), which runs during bring-up.
// Bound the spin by iterations too, so it terminates even if the
// timebase were frozen (then the bound gives a roughly-right wall-time
// delay; the device initializes on its own clock regardless). No
// IODelay/IOSleep inside the loop: a small delay_for_interval call
// could itself take the blocking path. No hardware register is touched.
static void hostDelayMsRetry (unsigned ms)
{
  uint64_t deadline;
  uint64_t iters = 0;
  // ~250k iterations per ms: at ~2.5 GHz and tens of cycles per
  // iteration (timebase read + compare + increment), the deadline
  // governs when the timebase runs; the count only bites if the
  // timebase is frozen, terminating the spin after a few x the
  // nominal delay.
  uint64_t maxIters = (uint64_t) ms * 250000ULL;
  clock_interval_to_deadline (ms, kMillisecondScale, &deadline);
  while (mach_absolute_time () < deadline && iters < maxIters) {
    iters++;
    __asm__ volatile ("" ::: "memory");
  }
}

// B52: fDeviceInit handshake (Linux ufshcd_complete_dev_init flow).
// Build 51 proved all 5 NOP tries fail identically (ocs=6 ABORTED,
// rsp=3f FAILURE) with the spin working, so timing is RULED OUT. The
// NOP is the first command after link startup and this driver never
// does the device-init handshake: the UFS spec / Linux driver sets
// fDeviceInit (QUERY SET FLAG, IDN 0x00) after link startup and polls
// READ FLAG fDeviceInit until the device clears it to 0
// (initialization done) before sending any command. Peridot's device
// self-initializes (fDeviceInit already 0 at NOP time, per the
// 2026-10-17 hardware note), so the NOP answers there; chenfeng's
// device evidently does not, and refuses the NOP with ABORTED/FAILURE.
// Do the handshake here, before the NOP. It is NON-POISONING: the
// response checks are inlined (never hostResponseHeader /
// hostProtocolError), so a handshake failure (e.g. a QUERY response
// code this device does not use) only logs and lets the caller
// proceed to the NOP retry loop, which is the fallback -- a failed
// handshake must not quarantine a transport the NOP might still use.
// SET FLAG opcode 0x06, READ FLAG opcode 0x05, fDeviceInit IDN 0x00;
// query function 0x02 (standard write) for SET, 0x01 (standard read)
// for READ. Response codes accepted: 0x36 (peridot convention) or
// 0x17 (standard QUERY RESPONSE).
static IOReturn hostQueryFlagNoPoison (uint8_t opcode, uint8_t idn, uint32_t *value)
{
  if (!value || (opcode != 0x05 && opcode != 0x06)) return kIOReturnBadArgument;
  if (!hostClearUcd ()) return kIOReturnNotReady;
  uint8_t *ucd = gHost.virt + kUcdOffset;
  ucd[0] = 0x16;                      // QUERY REQUEST
  ucd[3] = 1;                          // task tag
  ucd[5] = opcode == 0x06 ? 0x02 : 0x01;   // standard write (SET) / read (READ) request
  ucd[12] = opcode;
  ucd[13] = idn;
  uint32_t ocs = 0xf;
  IOReturn status = hostSubmit (0, 0, 200000, &ocs);
  const uint8_t *rsp = ucd + kRspOffset;
  // B53: log the full 24-byte QUERY RESPONSE (header + opcode/IDN echo +
  // length + value) -- build 52 proved the first 8 bytes are well-formed
  // except rsp[6]=0xff, so the value field is the ground truth and the
  // opcode/IDN echo must be visible, not just checked.
  IOLog ("NU-DEVINIT-Q op=%02x idn=%02x ocs=%u rsp=%02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x\n",
         opcode, idn, ocs, rsp[0], rsp[1], rsp[2], rsp[3], rsp[4], rsp[5], rsp[6], rsp[7],
         rsp[8], rsp[9], rsp[10], rsp[11], rsp[12], rsp[13], rsp[14], rsp[15],
         rsp[16], rsp[17], rsp[18], rsp[19], rsp[20], rsp[21], rsp[22], rsp[23]);
  if (status != kIOReturnSuccess) return status;
  if (rsp[0] != 0x36 && rsp[0] != 0x17) return kIOReturnIOError;
  if (rsp[3] != 1 || rsp[2] != 0) return kIOReturnIOError;
  unsigned length = (unsigned (rsp[10]) << 8) | rsp[11];
  if (rsp[8] || length > 512 - 32) return kIOReturnIOError;
  if (rsp[12] != opcode || rsp[13] != idn || rsp[14] || rsp[15]) return kIOReturnIOError;
  // B53: this device returns rsp[6]=0xff for QUERY (build 52: SET and
  // every READ FLAG poll, ocs=0, tag/LUN/function/opcode/IDN echo and
  // length all correct -- the ONLY failing check, kIOReturnError
  // 0xE00002BC). 0xff is this device's QUERY response byte; accept it
  // alongside 0x00 and let the VALUE field decide (flag==0 means init
  // done). The value was never read before because this check fired
  // first.
  if (rsp[6] != 0 && rsp[6] != 0xff) return kIOReturnError;
  *value = loadBe32 (rsp + 20);
  return kIOReturnSuccess;
}

static IOReturn hostDeviceInit (void)
{
  uint32_t value = 0xffffffffU;
  IOReturn setStatus = hostQueryFlagNoPoison (0x06, 0x00, &value);
  IOLog ("NU-DEVINIT-SET result=%d\n", (int) setStatus);
  for (unsigned poll = 0; poll < 50; poll++) {
    uint32_t flag = 0xffffffffU;
    IOReturn pollStatus = hostQueryFlagNoPoison (0x05, 0x00, &flag);
    if (pollStatus == kIOReturnSuccess && flag == 0) {
      IOLog ("NU-DEVINIT-POLL poll=%u v=0 done\n", poll);
      return kIOReturnSuccess;
    }
    if ((poll % 10) == 0) IOLog ("NU-DEVINIT-POLL poll=%u result=%d v=%u\n", poll, (int) pollStatus, flag);
    hostDelayMsRetry (100);
  }
  IOLog ("NU-DEVINIT-POLL timeout v!=0\n");
  return kIOReturnError;
}

static IOReturn hostNop (void)
{
  // B49: build 48 proved the NOP OUT is well-formed and reaches the
  // device (NU-NOP-OUT ucd0=20 tag=1, doorbell rings, poll returns
  // Completed), yet the device actively refuses it: NU-NOP-RESULT
  // ocs=6 (ABORTED) rsp=3f 00 00 01 00 00 01 00 00 00 00 00. The
  // response echoes our task tag (1) and LUN (0), so the DMA/SMMU/UCD
  // path works -- the device received the NOP and replied with a
  // failure (rsp[6]=1) and a non-standard transaction code (0x3f is
  // none of NOP IN 0x21, RESPONSE 0x24, QUERY RSP 0x29, REJECT 0x2A).
  // The NOP UPIU and the UTRD are well-formed, so this is a
  // device/protocol refusal, not a DMA fault. Most likely cause is
  // timing: the device has not finished initializing after link
  // startup, and the Linux driver retries NOPs in exactly this window.
  // Retry the same NOP up to 5 times with increasing delays; a later
  // attempt succeeding proves timing, while 5 identical 0x3f refusals
  // rule timing out. hostSubmit on a Completed transfer with ocs!=0
  // does not poison, and the response checks below are inlined (not
  // hostResponseHeader) so an intermediate failure does not call
  // hostProtocolError and abort the retry loop; only the final
  // failure poisons, with the same reason code as before. NOP is
  // idempotent (a link test), so re-sending it is safe.
  static const unsigned delaysMs[5] = { 0, 50, 200, 500, 1000 };
  IOReturn lastResult = kIOReturnIOError;
  uint32_t lastProtocol = 0;
  for (unsigned attempt = 0; attempt < 5; attempt++) {
    // B50: pinpoint the retry stall -- RETRY before the delay, WAKE after
    // it, CLEAR after the UCD clear. Build 49 logged try=0's result and
    // then went silent (no try=1, no panic), so the stall is in the delay
    // or in hostClearUcd()'s MMIO reads; these three lines show which.
    IOLog ("NU-NOP-RETRY try=%u\n", attempt);
    // B51: IOSleep never returns on this port (build 50: RETRY try=1
    // printed, WAKE try=1 never did) -- it blocks on a deadline whose
    // wakeup never arrives. Use the timer-independent spin instead.
    if (delaysMs[attempt]) hostDelayMsRetry (delaysMs[attempt]);
    IOLog ("NU-NOP-WAKE try=%u\n", attempt);
    // B50: on retries, clear without re-reading the HC registers (see
    // hostClearUcdRetry). Attempt 0 keeps the full hostClearUcd check.
    if (attempt == 0) { if (!hostClearUcd ()) return kIOReturnNotReady; }
    else if (!hostClearUcdRetry ()) return kIOReturnNotReady;
    IOLog ("NU-NOP-CLEAR try=%u\n", attempt);
    // B54 CORRECTION -- the B47 "fix" was wrong, and it is the reason
    // the NOP has been refused ever since: NOP OUT's transaction code
    // is 0x00, NOT 0x20. Peridot's working hostNop (same SM8635 UFS
    // host controller, boots to launchd) never sets ucd[0]: after
    // hostClearUcd() zeroes the UCD, ucd[0] stays 0x00, and the
    // response is validated with hostResponseHeader(0x20, 0, 1) --
    // i.e. it sends NOP OUT 0x00 and expects NOP IN 0x20 back.
    // Peridot's query lambda says the same ("ucd[0] = 0x00; // NOP
    // OUT"), and the UPIU scheme is request+0x20=response
    // (COMMAND 0x01 -> RESPONSE 0x21, QUERY REQ 0x16 -> QUERY RSP
    // 0x36, NOP OUT 0x00 -> NOP IN 0x20). Build 47's 0x20 write sent
    // a RESPONSE-type UPIU as a command -- a protocol violation --
    // which is why the device rejects every NOP with 0x3f/FAILURE
    // and the HC aborts the transfer (ocs=6), regardless of
    // handshake, tag, or timing (builds 47-53). Build 46's hang with
    // ucd[0]=0x00 was the missing fDeviceInit handshake (the device
    // was uninitialized and ignored the NOP) and/or a stalled MMIO
    // read -- both fixed since (handshake builds 52/53, spins,
    // retry-mode clear). With the handshake now completing
    // (NU-HB-DEVINIT result=0, poll=0 v=0, build 53), a 0x00 NOP
    // should be answered. Do NOT write ucd[0] here; the zeroed UCD
    // already holds 0x00. The NU-NOP-OUT log prints ucd0, so the
    // test shows 00 on-device.
    // B52: vary the task tag -- attempts 0-2 use tag 1 (proven on
    // peridot), attempts 3-4 use tag 0, in case this device rejects
    // tag 1. The NU-NOP-OUT log prints the tag, so the test shows
    // which attempt (if any) the device answers.
    uint8_t tag = attempt < 3 ? 1 : 0;
    gHost.virt[kUcdOffset + 3] = tag;
    IOLog ("NU-NOP-OUT try=%u ucd0=%02x tag=%u\n", attempt, gHost.virt[kUcdOffset], gHost.virt[kUcdOffset + 3]);
    uint32_t ocs = 15;
    IOReturn result = hostSubmit (0, 0, 200000, &ocs);
    // B48: log the OCS and the full 12-byte response header on every
    // attempt, so the test shows exactly what the device returned and
    // whether a later attempt differs.
    const uint8_t *rspLog = gHost.virt + kUcdOffset + kRspOffset;
    IOLog ("NU-NOP-RESULT try=%u ocs=%u rsp=%02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x %02x\n",
           attempt, ocs, rspLog[0], rspLog[1], rspLog[2], rspLog[3], rspLog[4], rspLog[5],
           rspLog[6], rspLog[7], rspLog[8], rspLog[9], rspLog[10], rspLog[11]);
    if (result != kIOReturnSuccess) { lastResult = result; lastProtocol = 0; continue; }
    // B54 correction to the B48 comment above: NOP OUT is 0x00 and NOP
    // IN is 0x20 (RESPONSE is 0x21); the B47 0x20 write sent a NOP IN
    // as a command. The correct response to a 0x00 NOP OUT is a NOP IN
    // (0x20) with rsp[6]==0. Accept 0x20/0x21/0x3f below (0x3f kept so
    // a refusal stays visible instead of failing on the code alone),
    // then run the usual tag/LUN/length checks on whichever one
    // arrived. Inlined from hostResponseHeader (reasons 1-4) plus the
    // B48 length/result checks (reasons 4/7) so an intermediate
    // failure does not poison; the final failure poisons below.
    uint8_t rspType = rspLog[0];
    // B53: this device answers NOP OUT with transaction code 0x3f (build
    // 48-52: every try, ocs=6, rsp[6]=1), just as it answers QUERY with
    // 0x36 (already accepted). Accept 0x3f alongside 0x20/0x21 so a NOP
    // that returns rsp[6]==0 is not rejected on the code alone. rsp[6]
    // is still the success/failure gate (protocol 7 below) -- a FAILURE
    // is still a failure.
    if (rspType != 0x20 && rspType != 0x21 && rspType != 0x3f) { lastResult = kIOReturnIOError; lastProtocol = 1; continue; }
    if (rspLog[3] != tag) { lastResult = kIOReturnIOError; lastProtocol = 2; continue; }
    if (rspLog[2] != 0) { lastResult = kIOReturnIOError; lastProtocol = 3; continue; }
    unsigned length = (unsigned (rspLog[10]) << 8) | rspLog[11];
    if (rspLog[8] || length > 512 - 32) { lastResult = kIOReturnIOError; lastProtocol = 4; continue; }
    if (rspLog[10] || rspLog[11]) { lastResult = kIOReturnIOError; lastProtocol = 4; continue; }
    if (rspLog[6] || rspLog[7]) { lastResult = kIOReturnIOError; lastProtocol = 7; continue; }
    return kIOReturnSuccess;
  }
  if (lastProtocol) return hostProtocolError (lastProtocol);
  return lastResult;
}

// Run a SCSI command. direction 0: no data, 1: host -> device from the DMA data area (already filled by the caller), 2: device
// -> host into the DMA data area. Callers other than hostWrite4k never pass direction 1.
static IOReturn hostScsiDir (uint8_t lun, const uint8_t *cdb, unsigned cdbLength, unsigned direction, uint32_t dataBytes,
                             uint32_t timeoutUs, uint32_t *scsiStatus)
{
  *scsiStatus = 0xffff;
  if (!cdb || !cdbLength || cdbLength > 16 || dataBytes > kDataMax || direction > 2 ||
      (dataBytes & 3) || (dataBytes ? !direction : direction)) return kIOReturnBadArgument;
  if (!hostClearUcd ()) return kIOReturnNotReady;
  uint8_t *ucd = gHost.virt + kUcdOffset;
  ucd[0] = 0x01;                      // COMMAND UPIU
  ucd[1] = direction == 2 ? 0x40 : direction == 1 ? 0x20 : 0x00;   // R: data in, W: data out
  ucd[2] = lun;
  putBe32 (ucd + 12, dataBytes);
  for (unsigned index = 0; index < cdbLength; index++) {
    ucd[16 + index] = cdb[index];
  }
  uint32_t ocs = 0xf;
  IOReturn status = hostSubmit (direction ? direction : 0U, dataBytes, timeoutUs, &ocs);
  if (status != kIOReturnSuccess) return status;
  // B52: accept the standard RESPONSE (0x23) as well as the peridot
  // convention (0x21). The request code stays 0x01: the peridot fork
  // (which boots to launchd) defines UPIU_COMMAND 0x01 /
  // UPIU_RESPONSE 0x21, so 0x01 is the working code on this hardware.
  const uint8_t *rsp0 = ucd + kRspOffset;
  if (rsp0[0] != 0x21 && rsp0[0] != 0x23) return hostProtocolError (1);
  status = hostResponseHeader (rsp0[0], lun, 0);
  if (status != kIOReturnSuccess) return status;
  const uint8_t *rsp = ucd + kRspOffset;
  *scsiStatus = (uint32_t (rsp[6]) << 8) | rsp[7];
  gRootDiagnostic.scsi = *scsiStatus;
  gRootDiagnostic.residual = loadBe32 (rsp + 12);
  unsigned length = (unsigned (rsp[10]) << 8) | rsp[11];
  if (length) {
    unsigned senseLength = (unsigned (rsp[32]) << 8) | rsp[33];
    if (length < 2 || senseLength > length - 2) return hostProtocolError (4);
    const uint8_t *sense = rsp + 34;
    if (senseLength >= 14 && ((sense[0] & 0x7f) == 0x70 || (sense[0] & 0x7f) == 0x71))
      gRootDiagnostic.sense = (uint32_t (sense[2] & 15) << 16) | (uint32_t (sense[12]) << 8) | sense[13];
    else if (senseLength >= 4 && ((sense[0] & 0x7f) == 0x72 || (sense[0] & 0x7f) == 0x73))
      gRootDiagnostic.sense = (uint32_t (sense[1] & 15) << 16) | (uint32_t (sense[2]) << 8) | sense[3];
  }
  if (!*scsiStatus && ((rsp[1] & 0x60) || gRootDiagnostic.residual)) return hostProtocolError (6);
  IOReturn result = *scsiStatus == 0 ? kIOReturnSuccess : kIOReturnNotReady;
  gRootDiagnostic.result = static_cast<uint32_t> (result);
  return result;
}

// The original read-only entry point: data, when present, always flows device -> host.
static IOReturn hostScsi (uint8_t lun, const uint8_t *cdb, unsigned cdbLength, bool toHost, uint32_t dataBytes,
                          uint32_t timeoutUs, uint32_t *scsiStatus)
{
  if (dataBytes && !toHost) { *scsiStatus = 0xffff; return kIOReturnBadArgument; }
  return hostScsiDir (lun, cdb, cdbLength, dataBytes ? 2U : 0U, dataBytes, timeoutUs, scsiStatus);
}

// Query read request (opcode 0x03 READ ATTRIBUTE / 0x05 READ FLAG). Returns the value field.
static IOReturn hostQueryRead (uint8_t opcode, uint8_t idn, uint32_t *value)
{
  if (!value || (opcode != 3 && opcode != 5)) return kIOReturnBadArgument;
  if (!hostClearUcd ()) return kIOReturnNotReady;
  uint8_t *ucd = gHost.virt + kUcdOffset;
  ucd[0] = 0x16;                      // QUERY REQUEST
  ucd[3] = 1;
  ucd[5] = 0x01;                      // standard read request (header dword 1, byte 1)
  ucd[12] = opcode;
  ucd[13] = idn;
  uint32_t ocs = 0xf;
  IOReturn status = hostSubmit (0, 0, 200000, &ocs);
  if (status != kIOReturnSuccess) {
    return status;
  }
  // B52: accept the standard QUERY RESPONSE (0x17) as well as the
  // peridot convention (0x36). The QUERY REQUEST code (0x16) is
  // already standard; only the response code may differ by device.
  const uint8_t *rsp0 = ucd + kRspOffset;
  if (rsp0[0] != 0x36 && rsp0[0] != 0x17) return hostProtocolError (1);
  status = hostResponseHeader (rsp0[0], 0, 1);
  if (status != kIOReturnSuccess) return status;
  const uint8_t *rsp = ucd + kRspOffset;
  if (rsp[10] || rsp[11]) return hostProtocolError (4);
  if (rsp[12] != opcode || rsp[13] != idn || rsp[14] || rsp[15]) return hostProtocolError (5);
  // B53: same 0xff QUERY response byte as hostQueryFlagNoPoison (build 52).
  // The PWR query right after the NOP would fail on it otherwise.
  if (rsp[6] != 0 && rsp[6] != 0xff) {
    gRootDiagnostic.result = static_cast<uint32_t> (kIOReturnError);
    return kIOReturnError;
  }
  *value = loadBe32 (rsp + 20);
  return kIOReturnSuccess;
}

// B54: non-poisoning QUERY read (READ ATTRIBUTE / READ FLAG). Same UPIU
// construction as hostQueryRead, but the response checks are inlined and
// never call hostProtocolError, so a diagnostic query can never
// quarantine the transport. Used for the pre-NOP power-mode probe: the
// value field is the ground truth (a real power mode like 0x11 Active /
// 0x22 Sleep / 0x33 PowerDown proves the QUERY path returns device data,
// not just echoes). rsp[6]==0xff is accepted (this device's QUERY
// response byte, build 53). Length must be 0 (attribute reads carry
// the value in the header, same as hostQueryRead).
static IOReturn hostQueryReadNoPoison (uint8_t opcode, uint8_t idn, uint32_t *value)
{
  if (!value || (opcode != 3 && opcode != 5)) return kIOReturnBadArgument;
  if (!hostClearUcd ()) return kIOReturnNotReady;
  uint8_t *ucd = gHost.virt + kUcdOffset;
  ucd[0] = 0x16;                      // QUERY REQUEST
  ucd[3] = 1;                         // task tag
  ucd[5] = 0x01;                      // standard read request
  ucd[12] = opcode;
  ucd[13] = idn;
  uint32_t ocs = 0xf;
  IOReturn status = hostSubmit (0, 0, 200000, &ocs);
  const uint8_t *rsp = ucd + kRspOffset;
  IOLog ("NU-DEVINIT-PWR-Q op=%02x idn=%02x ocs=%u rsp=%02x %02x %02x %02x %02x %02x %02x %02x\n",
         opcode, idn, ocs, rsp[0], rsp[1], rsp[2], rsp[3], rsp[4], rsp[5], rsp[6], rsp[7]);
  if (status != kIOReturnSuccess) return status;
  if (rsp[0] != 0x36 && rsp[0] != 0x17) return kIOReturnIOError;
  if (rsp[3] != 1 || rsp[2] != 0) return kIOReturnIOError;
  if (rsp[10] || rsp[11]) return kIOReturnIOError;
  if (rsp[12] != opcode || rsp[13] != idn || rsp[14] || rsp[15]) return kIOReturnIOError;
  if (rsp[6] != 0 && rsp[6] != 0xff) return kIOReturnError;
  *value = loadBe32 (rsp + 20);
  return kIOReturnSuccess;
}

// Read `blocks` (<= kDataMax / 4096) 4096-byte blocks of LUN `lun` starting at `lba` into dst.
static IOReturn hostRead4k (uint8_t lun, uint64_t lba, uint32_t blocks, void *dst)
{
  if (!gHost.ready || !dst || !blocks || blocks > kDataMax / 4096 || lba > 0xffffffffULL - (blocks - 1)) {
    return kIOReturnBadArgument;
  }
  IOLockLock (gHost.lock);
  gRootDiagnostic.lba = lba;
  uint8_t cdb[10] = { 0x28, 0, uint8_t (lba >> 24), uint8_t (lba >> 16), uint8_t (lba >> 8), uint8_t (lba),
                      0, uint8_t (blocks >> 8), uint8_t (blocks), 0 };
  uint32_t scsi = 0;
  IOReturn status = hostScsi (lun, cdb, 10, true, blocks * 4096U, 1000000, &scsi);
  if (status == kIOReturnSuccess) {
    memcpy (dst, gHost.virt + kDataOffset, blocks * 4096U);
  }
  IOLockUnlock (gHost.lock);
  return status;
}

// ---- Persistent store and log windows ------------------------------------------------------------------------------
// The only place this driver writes. At most two windows of 4096-byte LBAs on LUN 0 (the Data store and the diagnostic log),
// each opened once by its integration after it has proved that the window lies inside the userdata partition and clear of the
// root image; every write is checked against them again here, so nothing outside them can be written even if a caller is wrong.
static bool gStoreOpen = false, gLogOpen = false;
static uint64_t gStoreFirst = 0, gStoreBlocks = 0, gLogFirst = 0, gLogBlocks = 0;
// The writable media window: opened by the APFS-container publication (probe 18) so the block
// device the storage stack exposes can actually accept writes. Same bounds discipline as the
// store and log windows: only the range handed over here may leave the host.
static bool gMediaOpen = false;
static uint64_t gMediaFirst = 0, gMediaBlocks = 0;
static bool hostMediaOpen (uint64_t first, uint64_t blocks)
{
  if (!blocks || first > 0xffffffffULL || blocks > 0xffffffffULL - first) return false;
  gMediaFirst = first;
  gMediaBlocks = blocks;
  gMediaOpen = true;
  return true;
}

// The install target window: a second, disjoint range of userdata (probe 37) that the install
// flow will format/restore into. Same discipline as the media window: writes may only leave the
// host inside an opened range.
static bool gTargetOpen = false;
static uint64_t gTargetFirst = 0, gTargetBlocks = 0;
static bool hostTargetOpen (uint64_t first, uint64_t blocks)
{
  if (!blocks || first > 0xffffffffULL || blocks > 0xffffffffULL - first) return false;
  if (gMediaOpen && first < gMediaFirst + gMediaBlocks && gMediaFirst < first + blocks) return false;
  gTargetFirst = first;
  gTargetBlocks = blocks;
  gTargetOpen = true;
  return true;
}

static bool hostLogOpen (uint64_t first, uint64_t blocks)
{
  if (gLogOpen || !blocks || first > 0xffffffffULL || blocks > 0xffffffffULL - first) return false;
  if (gStoreOpen && first < gStoreFirst + gStoreBlocks && gStoreFirst < first + blocks) return false;
  gLogFirst = first;
  gLogBlocks = blocks;
  gLogOpen = true;
  return true;
}

static bool hostInWindow (uint64_t lba, uint32_t blocks)
{
  if (gStoreOpen && lba >= gStoreFirst && lba - gStoreFirst < gStoreBlocks && blocks <= gStoreBlocks - (lba - gStoreFirst)) return true;
  if (gLogOpen && lba >= gLogFirst && lba - gLogFirst < gLogBlocks && blocks <= gLogBlocks - (lba - gLogFirst)) return true;
  if (gTargetOpen && lba >= gTargetFirst && lba - gTargetFirst < gTargetBlocks && blocks <= gTargetBlocks - (lba - gTargetFirst)) return true;
  return gMediaOpen && lba >= gMediaFirst && lba - gMediaFirst < gMediaBlocks && blocks <= gMediaBlocks - (lba - gMediaFirst);
}

static bool hostStoreOpen (uint64_t first, uint64_t blocks)
{
  if (gStoreOpen || !blocks || first > 0xffffffffULL || blocks > 0xffffffffULL - first) return false;
  if (gLogOpen && first < gLogFirst + gLogBlocks && gLogFirst < first + blocks) return false;
  gStoreFirst = first;
  gStoreBlocks = blocks;
  gStoreOpen = true;
  return true;
}

// Set once by the panic path (native_ufs_log_panic): the CPUs that still run may hold the host lock forever, so it is tried for 200 ms
// and the command is then issued without it. Commands only poll (TransferPoll.h), so they also run with interrupts masked.
static bool gHostPanic = false;

static bool hostLock (void)
{
  if (!gHostPanic) {
    IOLockLock (gHost.lock);
    return true;
  }
  for (unsigned tries = 0; tries < 200000; tries++) {
    if (IOLockTryLock (gHost.lock)) return true;
    IODelay (1);
  }
  return false;
}

static void hostUnlock (bool held)
{
  if (held) IOLockUnlock (gHost.lock);
}

// WRITE(10) of `blocks` 4096-byte blocks from src to lba on LUN 0; the range must lie inside one open window.
static IOReturn hostWrite4k (uint8_t lun, uint64_t lba, uint32_t blocks, const void *src, bool fua = false)
{
  if (!gHost.ready || !src || !blocks || blocks > kDataMax / 4096 || lun != 0 || !hostInWindow (lba, blocks)) {
    return kIOReturnBadArgument;
  }
  const bool held = hostLock ();
  gRootDiagnostic.lba = lba;
  memcpy (gHost.virt + kDataOffset, src, blocks * 4096U);
  uint8_t cdb[10] = { 0x2a, uint8_t (fua ? 0x08 : 0), uint8_t (lba >> 24), uint8_t (lba >> 16), uint8_t (lba >> 8), uint8_t (lba),
                      0, uint8_t (blocks >> 8), uint8_t (blocks), 0 };
  uint32_t scsi = 0;
  IOReturn status = hostScsiDir (0, cdb, 10, 1, blocks * 4096U, 2000000, &scsi);
  hostUnlock (held);
  return status;
}

// SYNCHRONIZE CACHE(10) for the whole LUN: everything written so far is on the medium when this returns.
static IOReturn hostSyncCache (void)
{
  // The media and install-target windows are write paths too (probe 18/37 publish them to the
  // storage stack). Leaving the media window out of this gate made every IOBlockStorageDevice
  // write fail with kIOReturnNotReady after the data had already reached the device (audit
  // 2026-11-15, P0-1).
  if (!gHost.ready || (!gStoreOpen && !gLogOpen && !gMediaOpen && !gTargetOpen)) return kIOReturnNotReady;
  const bool held = hostLock ();
  uint8_t cdb[10] = { 0x35 };
  uint32_t scsi = 0;
  IOReturn status = hostScsiDir (0, cdb, 10, 0, 0, 10000000, &scsi);
  hostUnlock (held);
  return status;
}

