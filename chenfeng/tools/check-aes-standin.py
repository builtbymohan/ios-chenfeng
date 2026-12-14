#!/usr/bin/env python3
"""chenfeng build50 check (BUILD-ATTEMPT.md 6.216, 6.217, 6.218).

Asserts the NativeAES provider is linked into the built kernel and
the fail-closed base-class stand-in is gone. Build47 panicked
"encryption failed: 0xe00002c1" when AppleImage4 nonce entanglement
(selector 0x8a4) called performAES on the base-class stand-in;
build48 links NativeAES (software AES-CBC, selector keys derived
from /chosen/unique-chip-id) and instantiates it synchronously from
the chenfeng-aes-standin hook on first IOAESAccelerator wait.

Usage: check-aes-standin.py [kernel.macho]
Default: workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho
relative to the repo root (this file lives in chenfeng/tools/).
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: NativeAES registered",
    b"NativeAESSoftwareKeysOnly",
    b"UniXNU software AES key 0x8a4",
    b"chenfeng: NativeAES registerService upgraded to synchronous",
    b"chenfeng: NativeAES alloc class=%s",
    b"chenfeng: terminating competing IOAESAccelerator",
]
ABSENT = [
    b"ChenfengAESStandin",
    b"chenfeng: IOAESAccelerator stand-in registered",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing NativeAES string: {s!r}"
    for s in ABSENT:
        assert s not in data, f"stale base-class stand-in string present: {s!r}"
    # 6.218: slot-170 diagnostics must canonicalize the PAC-signed
    # vptr before dereferencing (build49 data abort at IOResources
    # wait return). No raw vptr deref may remain in either patch.
    for name in ("chenfeng-aes-standin.patch",
                 "chenfeng-image4-nvram-tc-inline.patch"):
        text = (ROOT / "chenfeng/patches/xnu-12377" / name).read_text()
        assert "((uintptr_t *)*(void **)" not in text, \
            f"raw signed-vptr deref remains in {name}"
        assert "0xfffffff000000000ULL" in text, \
            f"vptr canonicalization missing in {name}"
    print("check-aes-standin PASSED")


if __name__ == "__main__":
    main()
