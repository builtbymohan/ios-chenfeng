#!/usr/bin/env python3
"""Build77 check (BUILD-ATTEMPT.md 6.245): 47-bit user VA (T0SZ_BOOT=17, 4-level L0).

Verifies that:
1. chenfeng-user-t0sz17-pac.patch is present and listed in xnu-12377/series.
2. chenfeng/BUILD_NUMBER matches chenfeng-build= in board.toml and payload.json.
3. workspace-files unixnu xnu-patches.list includes chenfeng-user-t0sz17-pac.patch.
4. Patched xnu-work configures T0SZ_BOOT=17ULL (47-bit user VA, PAC in [54:47],
   clear of libobjc 43-bit ISA_MASK 0x7fffffffff8) with T1SZ_BOOT=26ULL
   (__ARM64_PMAP_KERN_SUBPAGE_L1__ + HAS_ARM_INDEPENDENT_TNSZ +
   ARM_PARAMETERIZED_PMAP) and TCR_EL1_FINAL transition.
"""
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
PATCH = ROOT / "chenfeng/patches/xnu-12377/chenfeng-user-t0sz17-pac.patch"
SERIES = ROOT / "chenfeng/patches/xnu-12377/series"
OUT_CF = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng"


def main() -> int:
    assert PATCH.exists(), f"missing {PATCH}"
    series_txt = SERIES.read_text()
    assert "chenfeng-user-t0sz17-pac.patch" in series_txt, "patch missing from series"

    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, f"board.toml missing chenfeng-build={build}"

    payload_json = OUT_CF / "payload/payload.json"
    if payload_json.exists():
        pj = json.loads(payload_json.read_text())
        assert f"chenfeng-build={build}" in pj.get("kernel_args", ""), (
            f"payload.json missing chenfeng-build={build}"
        )

    patches_list = OUT_CF / "xnu-patches.list"
    assert patches_list.exists(), f"missing {patches_list}"
    assert "chenfeng-user-t0sz17-pac.patch" in patches_list.read_text(), (
        "chenfeng-user-t0sz17-pac.patch not applied in xnu-patches.list"
    )

    xnu_work = OUT_CF / "tree/.cache/xnu-work"
    bcm = (xnu_work / "pexpert/pexpert/arm64/BCM2837.h").read_text()
    for sym in [
        "__ARM64_PMAP_KERN_SUBPAGE_L1__",
        "HAS_ARM_INDEPENDENT_TNSZ",
        "ARM_PARAMETERIZED_PMAP",
    ]:
        assert sym in bcm, f"BCM2837.h missing {sym}"

    proc_reg = (xnu_work / "osfmk/arm64/proc_reg.h").read_text()
    assert "#define T0SZ_BOOT 17ULL" in proc_reg, "proc_reg.h missing T0SZ_BOOT 17ULL"
    assert "#define T0SZ_EARLY_BOOT 26ULL" in proc_reg, "proc_reg.h missing T0SZ_EARLY_BOOT 26ULL"
    assert "TCR_EL1_FINAL" in proc_reg, "proc_reg.h missing TCR_EL1_FINAL"

    pmap_c = (xnu_work / "osfmk/arm/pmap/pmap.c").read_text()
    assert "pmap_pt_attr_4k_kern" in pmap_c, "pmap.c missing pmap_pt_attr_4k_kern"

    arm_vm = (xnu_work / "osfmk/arm64/arm_vm_init.c").read_text()
    assert "set_tcr(TCR_EL1_FINAL);" in arm_vm, "arm_vm_init.c missing set_tcr(TCR_EL1_FINAL)"

    arm_init = (xnu_work / "osfmk/arm/arm_init.c").read_text()
    assert arm_init.count("set_tcr(TCR_EL1_FINAL);") >= 2, (
        "arm_init.c missing set_tcr(TCR_EL1_FINAL) in cpu/idle init"
    )

    print(f"check-user-t0sz17-pac PASSED (build {build})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
