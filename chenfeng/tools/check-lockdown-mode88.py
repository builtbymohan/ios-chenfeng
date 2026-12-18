#!/usr/bin/env python3
"""Build88 regression check (BUILD-ATTEMPT.md 6.256): security.mac.lockdown_mode_state_public.

Build87 hardware video (WA_1797618263496.mp4) passed launchd_cache_loader[24]
and init-exclavekit[25], then launchd[1] aborted (SIGABRT, reason_code=0x6)
in libsystem_darwin's ___os_lockdown_mode_enabled_block_invoke because
sysctlbyname("security.mac.lockdown_mode_state_public", &val, &sz=8, ...)
returned ENOENT on XNU 12377.

FAILS on build87, PASSES on build88.
"""
from __future__ import annotations

import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
UNSTRIPPED = ROOT / (
    "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/tree/"
    "build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/mach.development.bcm2837.unstripped.noctf"
)
PATCH_NAME = "chenfeng-lockdown-mode-public88.patch"


def main() -> int:
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert int(build) >= 88, f"BUILD_NUMBER {build} < 88"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, f"chenfeng-build={build} missing in board.toml"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text().splitlines()
    assert PATCH_NAME in series, f"{PATCH_NAME} missing in series"
    patch = (ROOT / "chenfeng/patches/xnu-12377" / PATCH_NAME).read_text()
    for needle in [
        "lockdown_mode_state_public",
        "CTLTYPE_QUAD | CTLFLAG_RD | CTLFLAG_LOCKED | CTLFLAG_ANYBODY",
        "get_lockdown_mode_state()",
    ]:
        assert needle in patch, f"missing {needle!r} in {PATCH_NAME}"
    if UNSTRIPPED.exists():
        raw = UNSTRIPPED.read_bytes()
        for sym in [
            b"lockdown_mode_state_public\x00",
            b"Lockdown Mode state (public)\x00",
        ]:
            assert sym in raw, f"native XNU missing {sym!r}"
    print(f"check-lockdown-mode88 PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
