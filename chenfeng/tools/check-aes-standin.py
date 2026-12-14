#!/usr/bin/env python3
"""chenfeng build51 check (BUILD-ATTEMPT.md 6.216-6.219).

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
import json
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
    # 6.219: direct-branch (BRANCH26) originals must go through a
    # native BTI c; B stub + N_ABS <stub>.original symbol, or the
    # branch displacement is stale after XnuPrelink moves native
    # text (build50: NativeAES::MetaClass::alloc branched to the
    # unmapped 0xfffffff00c753174 instead of IOAESAccelerator C2).
    bindings = (ROOT / "chenfeng/scripts/data"
                / "native-aes-original-bindings.S").read_text()
    stubs = (ROOT / "chenfeng/scripts/data"
             / "native-aes-original-stubs.S").read_text()
    for sym in ("__ZN16IOAESAcceleratorC2EPK11OSMetaClass",
                "__ZN16IOAESAcceleratorD2Ev"):
        assert f"{sym}:\n\tbti c\n\tb {sym}.original" in stubs, \
            f"missing BTI/B stub for {sym}"
        assert f".set {sym}.original," in bindings, \
            f"missing .original target for {sym}"
        assert f".set {sym}," not in bindings, \
            f"plain absolute binding remains for {sym}"
    ufs = (ROOT / "chenfeng/scripts/build-ufs-bindings.py").read_text()
    assert "direct_branch_originals" in ufs, \
        "UFS direct-branch stub logic missing"
    assert 'destructor = "_unixnu_fileset_unmapped"' in ufs, \
        "UFS D2 must bind the native unmapped stub by name"
    # The prelink report beside the kernel must show XnuPrelink
    # retargeted exactly the three original-code stubs (AES C2/D2,
    # UFS C2; UFS D2 is the native unmapped stub, no retarget).
    report_path = path.with_name("kernel.json")
    if report_path.is_file():
        report = json.loads(report_path.read_text())
        rebound = report["statistics"]["native_original_branches_rebound"]
        assert rebound == 3, \
            f"native_original_branches_rebound={rebound}, expected 3"
        symbols = {entry["symbol"]
                   for entry in report["native_original_branches"]}
        assert symbols == {
            "__ZN16IOAESAcceleratorC2EPK11OSMetaClass",
            "__ZN16IOAESAcceleratorD2Ev",
            "__ZN20IOBlockStorageDeviceC2EPK11OSMetaClass",
        }, f"unexpected rebound original branches: {symbols}"
    print("check-aes-standin PASSED")


if __name__ == "__main__":
    main()
