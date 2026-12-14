#!/usr/bin/env python3
"""Regression check: AppleImage4 lck_mtx_gate binds (build43, 6.211).

Build41/42 panicked deterministically at libignition: "Trying to
handoff a gate ... owned by <other> @locks.c:2533". Root cause was
three misbound fixture entries (GOT-alphabetical evidence is ambiguous
between alloc<close<destroy<free<handoff<wait and
alloc<close<open<steal<try_close<wait): original try_close was bound
to native gate_handoff, open to destroy, steal to free. Bodies prove
the true identities (try_close casa 0->TPIDR returning 0/5; open/steal
12-byte wrappers tailing shared gate_open/gate_steal). This check
asserts the corrected fixture entries and, when a built kernel is
present, the corresponding kernel.map.json binds.
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
FIXTURE = ROOT / "chenfeng/kits/XnuPrelink/fixtures/fileset-24A446-d17ap-symbols.json"
KERNEL_DIR = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel"
EXPECTED = {
    "0xfffffff00a20f95c": "_lck_mtx_gate_try_close",
    "0xfffffff00a20fbac": "_lck_mtx_gate_open",
    "0xfffffff00a20fbc8": "_lck_mtx_gate_steal",
}
FORBIDDEN = {"_lck_mtx_gate_handoff", "_lck_mtx_gate_destroy", "_lck_mtx_gate_free"}


def main():
    fixture = json.loads(FIXTURE.read_text())
    by_original = {e.get("original"): e for e in fixture["functions"]}
    for original, symbol in EXPECTED.items():
        entry = by_original.get(original)
        assert entry, f"fixture missing {original}"
        assert entry.get("native_symbol") == symbol, \
            f"{original} binds {entry.get('native_symbol')}, want {symbol}"
        print(f"fixture binds {original} -> {symbol}")
    for original in EXPECTED:
        assert by_original[original]["native_symbol"] not in FORBIDDEN

    map_path = KERNEL_DIR / "kernel.map.json"
    if map_path.exists():
        kmap = json.loads(map_path.read_text())
        for original, symbol in EXPECTED.items():
            bound = kmap["functions"].get(original)
            assert bound and bound["name"] == symbol, \
                f"kernel.map.json does not bind {original} -> {symbol}: {bound}"
            print(f"kernel.map.json binds {original} -> {bound['native']} ({bound['how']})")
    print("GATE BINDS CHECK PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
