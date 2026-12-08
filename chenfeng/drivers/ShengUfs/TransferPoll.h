// SPDX-License-Identifier: BSD-2-Clause-Patent
// Single-slot completion policy. Port supplies ordered MMIO, invalidate-only
// descriptor reads, a monotonic deadline and a poll-count bound. No resubmission.
// B55: port.delay() is a no-op (tight spin, RootCommands.h) -- there is no
// pacing in the poll loop anymore; the poll-count bound is the terminator.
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
  // B55: the bound is now 5M polls (was 500k) and port.delay() is a
  // no-op (tight spin, RootCommands.h). Build 54 proved the loop does
  // return -- each NU-SUBMIT follows a completed transfer -- but a
  // 500k bound at ~250 ns/iteration is only ~0.125 s of wall time,
  // far too short for a slow 512 KiB transfer, so a tight spin needs
  // the higher bound. The Timeout path now also logs NU-POLL-NOPROG
  // when the doorbell is still rung (device never completed), so a
  // dead transfer fails fast with a named diagnostic instead of a
  // silent wall.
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
    if (port.expired() || state.polls >= 5000000) {
      // B55: no-progress diagnostic (see the B55 note above).
      // Doorbell still rung = the controller never completed the
      // transfer: no interrupt, no OCS, no descriptor update.
      // hostSubmit poisons and logs NU-SUBMIT-FAIL with the full
      // register state; this line names the condition so the test
      // shows a dead transfer, not a slow one.
      if (doorbell & 1) IOLog ("NU-POLL-NOPROG polls=%u db=%08x is=%08x ocs=%u\n", state.polls, doorbell, state.interruptSeen, state.ocs);
      return UfsTransferEnd::Timeout;
    }
    port.delay();
  }
}
