#!/usr/bin/env python3
"""Build87 regression check (BUILD-ATTEMPT.md 6.255): IOExternalMethodDispatch ptrauth.

Build86 hardware video (WA_1797616627704.mp4) passed tzinit[19],
FinishRestoreFromBackup[20], finish_demo_restore[21], sysstatuscheck[22],
and prng_seedctl[23], then panicked in launchd_cache_loader[24] inside
IOUserClient::externalMethod (braaz x3, zero-context) calling
AppleMobileFileIntegrityUserClient::isCdhashInTrustCache, whose AMFI
__DATA_CONST chained fixup is signed IA with discriminator 0xbcad
(48301 = ptrauth_type_discriminator(IOExternalMethodAction)).

FAILS on build86, PASSES on build87.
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
PATCH_NAME = "chenfeng-iouserclient-dispatch-ptrauth87.patch"


def main() -> int:
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert int(build) >= 87, f"BUILD_NUMBER {build} < 87"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, f"chenfeng-build={build} missing in board.toml"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text().splitlines()
    assert PATCH_NAME in series, f"{PATCH_NAME} missing in series"
    patch = (ROOT / "chenfeng/patches/xnu-12377" / PATCH_NAME).read_text()
    assert patch.count("IOExternalMethodAction CHENFENG_SPTR(IOExternalMethodAction) function;") == 2, (
        "expected both IOExternalMethodDispatch and IOExternalMethodDispatch2022 qualified"
    )

    if UNSTRIPPED.exists():
        nm_out = subprocess.check_output(["llvm-nm", "-n", str(UNSTRIPPED)], text=True)
        target = "__ZN12IOUserClient14externalMethodEjP25IOExternalMethodArgumentsP24IOExternalMethodDispatchP8OSObjectPv"
        start = None
        stop = None
        lines = nm_out.splitlines()
        for i, line in enumerate(lines):
            parts = line.split()
            if len(parts) >= 3 and parts[2] == target:
                start = int(parts[0], 16)
                for j in range(i + 1, len(lines)):
                    p2 = lines[j].split()
                    if len(p2) >= 3 and int(p2[0], 16) > start:
                        stop = int(p2[0], 16)
                        break
                break
        assert start is not None and stop is not None, f"symbol {target} not found"
        dis = subprocess.check_output(
            ["llvm-objdump", "-d", f"--start-address={hex(start)}", f"--stop-address={hex(stop)}", str(UNSTRIPPED)],
            text=True,
        )
        assert "#48301" in dis or "#0xbcad" in dis, (
            f"IOUserClient::externalMethod missing 0xbcad (48301) ptrauth discriminator:\n{dis[:1200]}"
        )
        assert "7f 08 1f d6" not in dis, (
            "IOUserClient::externalMethod still contains zero-context braaz x3 (7f 08 1f d6)"
        )
        # Also verify IOUserClient2022::dispatchExternalMethod
        target2 = "__ZN16IOUserClient202222dispatchExternalMethodEjP31IOExternalMethodArgumentsOpaquePK28IOExternalMethodDispatch2022mP8OSObjectPv"
        start2 = stop2 = None
        for i, line in enumerate(lines):
            parts = line.split()
            if len(parts) >= 3 and parts[2] == target2:
                start2 = int(parts[0], 16)
                for j in range(i + 1, len(lines)):
                    p2 = lines[j].split()
                    if len(p2) >= 3 and int(p2[0], 16) > start2:
                        stop2 = int(p2[0], 16)
                        break
                break
        if start2 is not None and stop2 is not None:
            dis2 = subprocess.check_output(
                ["llvm-objdump", "-d", f"--start-address={hex(start2)}", f"--stop-address={hex(stop2)}", str(UNSTRIPPED)],
                text=True,
            )
            assert "#48301" in dis2 or "#0xbcad" in dis2, (
                f"IOUserClient2022::dispatchExternalMethod missing 0xbcad (48301) ptrauth discriminator:\n{dis2[:1200]}"
            )
    print(f"check-iouserclient-dispatch87 PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
