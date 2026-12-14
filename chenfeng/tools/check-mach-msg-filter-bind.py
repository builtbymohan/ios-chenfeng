#!/usr/bin/env python3
"""Regression check: _mach_msg_filter_register_callback bind (build39, 6.207).

Build38 regressed at Sandbox mpo_policy_init: the 6.206 callback-tables
patch qualified mach_msg_filter_callbacks fields, changing the native
shape of _mach_msg_filter_register_callback (autia per field), and the
matcher lost original 0xa1e1a10, leaving Sandbox's call unmapped.
The reviewed fixture now binds it explicitly. This check asserts the
fixture entry exists and, when a built kernel is present, that the map
binds 0xa1e1a10 to _mach_msg_filter_register_callback and kernel.json
no longer lists it as stubbed.
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
FIXTURE = ROOT / "chenfeng/kits/XnuPrelink/fixtures/fileset-24A446-d17ap-symbols.json"
KERNEL_DIR = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel"
ORIGINAL = "0xfffffff00a1e1a10"
SYMBOL = "_mach_msg_filter_register_callback"


def main():
    fixture = json.loads(FIXTURE.read_text())
    entries = [e for e in fixture["functions"]
               if e.get("original") == ORIGINAL]
    assert len(entries) == 1, f"fixture entries for {ORIGINAL}: {len(entries)}"
    entry = entries[0]
    assert entry.get("native_symbol") == SYMBOL, entry
    assert entry.get("original_size") == 160, entry
    print(f"fixture binds {ORIGINAL} -> {SYMBOL}")

    map_path = KERNEL_DIR / "kernel.map.json"
    json_path = KERNEL_DIR / "kernel.json"
    if map_path.exists():
        kmap = json.loads(map_path.read_text())
        bound = kmap["functions"].get(ORIGINAL)
        assert bound and bound["name"] == SYMBOL, \
            f"kernel.map.json does not bind {ORIGINAL}: {bound}"
        print(f"kernel.map.json binds {ORIGINAL} -> {bound['native']} ({bound['how']})")
    if json_path.exists():
        kjson = json.loads(json_path.read_text())
        for comp, targets in kjson.get("stubbed", {}).items():
            assert ORIGINAL not in targets, \
                f"{ORIGINAL} still stubbed for {comp}"
        print("kernel.json stubbed list does not contain the target")
    print("MACH MSG FILTER BIND CHECK PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
