#!/usr/bin/env python3
"""Assert vm_reclaim gate ownership retry (BUILD-ATTEMPT.md 6.210).

Build41 panicked in gate_not_owned_panic during launchd/libignition:
vmdr_metadata_own_locked / vmdr_garbage_collect assumed gate_wait
always returns GATE_HANDOFF, but locks.c gate_wait may return
GATE_OPENED when another thread closes the gate before the waiter
wakes. The caller must retry; proceeding as owner makes the later
gate_handoff panic. This check asserts the patch carries both retry
loops and no assert-and-assume remains, and that the series includes
the patch. Usage: check-vm-reclaim-gate-retry.py [repo-root]
"""
import pathlib
import sys

root = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path(__file__).resolve().parents[2]
patch = root / "chenfeng/patches/xnu-12377/chenfeng-vm-reclaim-gate-retry.patch"
series = root / "chenfeng/patches/xnu-12377/series"
text = patch.read_text()
failures = []
for needle in (
    "while (!vmdr_metadata_try_own_locked(metadata))",
    "if (wait_result == GATE_HANDOFF)",
    "while ((kr = lck_mtx_gate_try_close(&reclaim_buffers_lock,",
    "if (wr == GATE_HANDOFF)",
):
    if needle not in text:
        failures.append(f"patch missing: {needle}")
for banned in ("assert(wait_result == GATE_HANDOFF)", "assert3u(wr, ==, GATE_HANDOFF)"):
    # The banned lines may only appear as removals.
    for line in text.splitlines():
        if banned in line and not line.startswith("-"):
            failures.append(f"assert-and-assume remains: {line}")
if "chenfeng-vm-reclaim-gate-retry.patch" not in series.read_text():
    failures.append("patch not in series")
if failures:
    print("FAIL check-vm-reclaim-gate-retry:")
    for f in failures:
        print(" -", f)
    sys.exit(1)
print("PASS check-vm-reclaim-gate-retry: both gate_wait callers retry on GATE_OPENED")
