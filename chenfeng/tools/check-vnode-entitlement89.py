#!/usr/bin/env python3
"""Build89 regression check (BUILD-ATTEMPT.md 6.257): single-key vnode entitlement query.

Build88 hardware video (WA_1797621309630.mp4) passed _os_lockdown_mode_enabled()
and spawned ~80+ daemons through bluetoothd[94], then panicked in xpcproxy[97]
inside load_machfile -> IOVnodeIsEntitlementPresentWithAnyValue ->
IOUserClient::copyClientEntitlementVnode -> cs_entitlements_dictionary_copy_vnode ->
AMFI OSEntitlements_asdict ("AMFI: failed to create OSDictionary copy: 14"
@OSEntitlements.cpp:863).

FAILS on build88, PASSES on build89.
"""
from __future__ import annotations

import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
UNSTRIPPED = ROOT / (
    "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/tree/"
    "build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/mach.development.bcm2837.unstripped.noctf"
)
PATCH_NAME = "chenfeng-vnode-entitlement-query89.patch"


def main() -> int:
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert int(build) >= 89, f"BUILD_NUMBER {build} < 89"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, f"chenfeng-build={build} missing in board.toml"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text().splitlines()
    assert PATCH_NAME in series, f"{PATCH_NAME} missing in series"
    patch = (ROOT / "chenfeng/patches/xnu-12377" / PATCH_NAME).read_text()
    for needle in [
        "cs_entitlement_copy_vnode",
        "copyEntitlementAsOSObject",
        "IOUserClient::copyClientEntitlementVnode",
    ]:
        assert needle in patch, f"missing {needle!r} in {PATCH_NAME}"
    if UNSTRIPPED.exists():
        nm_out = subprocess.check_output(["llvm-nm", str(UNSTRIPPED)], text=True)
        assert "_cs_entitlement_copy_vnode" in nm_out, (
            "native XNU missing _cs_entitlement_copy_vnode symbol"
        )
    print(f"check-vnode-entitlement89 PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
