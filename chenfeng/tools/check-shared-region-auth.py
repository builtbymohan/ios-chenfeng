#!/usr/bin/env python3
"""Build76 regression check: auth-section subtype mask + diag.
FAIL on build75 patch set (exact subtype test, no diag), PASS build76."""
import pathlib, sys
root = pathlib.Path(__file__).resolve().parents[2]
patch = root / "chenfeng/patches/xnu-12377/chenfeng-shared-region-auth.patch"
series = (root / "chenfeng/patches/xnu-12377/series").read_text()
ok = True
if not patch.exists():
    print("FAIL: patch missing"); sys.exit(1)
t = patch.read_text()
for needle in ["(shared_region->sr_cpu_subtype & ~CPU_SUBTYPE_MASK) == CPU_SUBTYPE_ARM64E",
               "(sr->sr_cpu_subtype & ~CPU_SUBTYPE_MASK) == CPU_SUBTYPE_ARM64E",
               "cryptex76 auth-remap", "num_auth=%u", "use_ptr_auth=%d"]:
    if needle not in t:
        print(f"FAIL: missing {needle}"); ok = False
if "chenfeng-shared-region-auth.patch" not in series:
    print("FAIL: not in series"); ok = False
build = (root / "chenfeng/BUILD_NUMBER").read_text().strip()
if not build:
    print("FAIL: empty BUILD_NUMBER"); ok = False
if f"chenfeng-build={build}" not in (root / "chenfeng/board.toml").read_text():
    print(f"FAIL: board chenfeng-build != {build}"); ok = False
print(f"PASS build{build} shared-region auth" if ok else f"FAIL build{build}")
sys.exit(0 if ok else 1)
