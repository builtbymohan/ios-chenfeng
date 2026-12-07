// SPDX-License-Identifier: BSD-2-Clause-Patent
// Single-slot completion policy. Port supplies ordered MMIO, invalidate-only
// descriptor reads, a monotonic deadline and bounded pacing. No resubmission.
enum class UfsTransferEnd { Completed, Fatal, Timeout };
struct UfsTransferPoll {
  uint32_t polls = 0, doorbellSeen = 0, interruptSeen = 0, ocs = 15;
};
static constexpr uint32_t kUfsFatalStatus = 0x71880U;

template <class Port>
static UfsTransferEnd pollUfsTransfer(Port &port, UfsTransferPoll &state)
{
  // B47: build 46 proves the NOP never completes and never times out (no
  // panic, NU-HB-PWR never prints). Two suspects: the poll loop spins with
  // a broken time deadline, or a read32 inside the loop body stalls. Log
  // entry + every 100k polls so the test shows which, and bound the loop
  // by poll count as well as time so it always returns.
  IOLog ("NU-POLL-ENTER db=%08x is=%08x\n", port.doorbell(), port.interrupt());
  for (;;) {
    ++state.polls;
    uint32_t doorbell = port.doorbell();
    state.doorbellSeen |= doorbell;
    state.interruptSeen |= port.interrupt();
    if (state.interruptSeen & kUfsFatalStatus) return UfsTransferEnd::Fatal;
    if (!(doorbell & 1)) {
      state.ocs = port.completedOcs();
      // A zero doorbell alone does not prove that this command was accepted.
      // Also allow a completion so fast that software never observes DB=1.
      if (state.ocs != 15) return UfsTransferEnd::Completed;
    }
    if ((state.polls % 100000) == 0) {
      IOLog ("NU-POLL polls=%u db=%08x is=%08x ocs=%u\n", state.polls, doorbell, state.interruptSeen, state.ocs);
    }
    if (port.expired() || state.polls >= 500000) return UfsTransferEnd::Timeout;
    port.delay();
  }
}
