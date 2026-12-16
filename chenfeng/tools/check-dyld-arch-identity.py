#!/usr/bin/env python3
"""chenfeng build72 regression check (BUILD-ATTEMPT.md 6.240).

Build70 RAM test: graft verified (verify sys0 usr0 cache0 seg0,
probes def0 cry0 pre0, graft ok, libignition complete) yet pid1
namei dyld_shared_cache_arm64e_x1, libSystem err2, shared_region
check_np -1 errno12, dyld Library not loaded, launchd signal 6,
no shared_region file= line. arm64e_x1 is the A20+ slice (CPU
subtype 12); the d17ap SystemOS cache is plain arm64e. Every
arch-selection input on the Snapdragon host was wrong/unknown:
hw.cpufamily + commpage CPUFAMILY = UNKNOWN, FEAT_MTE/CSSC/HBC/
SME/SPECRES2/PACIMP advertised from ID registers (A15 has none),
no /product app-macho-architecture.

Asserts the build71 fix: gated (chenfeng-a15-identity=1) A15
Blizzard/Avalanche cpufamily + HP subfamily, x1 FEAT mask,
explicit subtype-12 grade reject + grade log, shared_region
check/map prints, ADT app-macho-architecture=arm64e in board +
profile, cryptex72 strings, no stale cryptex70.
FAILS on the build70 kernel, PASSES on build71.

Usage: check-dyld-arch-identity.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: cryptex72 cpufamily=",
    b"a15-blizzard-avalanche",
    b"chenfeng: cryptex72 feat-mask ",
    b"afp=%d gpi=%d bits=%llx",
    b"chenfeng: cryptex72 grade sub=%d",
    b"chenfeng: cryptex72 grade-x1-reject",
    b"chenfeng: cryptex72 shared_region ",
    b"check_np pid=%d",
    b"map-enter ",
    b"map-setup ",
    b"chenfeng: cryptex72 cachehdr ",
    b"chenfeng-a15-identity",
]

ABSENT = [
    b"cryptex71",
]

PATCH_NEEDLES = [
    "CPUFAMILY_ARM_BLIZZARD_AVALANCHE",
    "CPUSUBFAMILY_ARM_HP",
    "gARM_FEAT_MTE = 0;",
    "gARM_FEAT_CSSC = 0;",
    "gARM_FEAT_HBC = 0;",
    "gARM_FEAT_AFP = 0;",
    "kHasFeatAFP | kHasArmv8GPI",
    "gARM_FEAT_SME = 0;",
    "execsubtype == 12",
    "chenfeng-a15-identity",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing string: {s!r}"
    for s in ABSENT:
        assert s not in data, f"stale string present: {s!r}"
    patch = (ROOT / "chenfeng/patches/xnu-12377/chenfeng-dyld-arch-identity.patch").read_text()
    for n in PATCH_NEEDLES:
        assert n in patch, f"patch missing: {n!r}"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text()
    assert "chenfeng-dyld-arch-identity.patch" in series, "patch not in series"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert '"chenfeng-a15-identity=1"' in board, "gate not in board kernel_args"
    assert 'app-macho-architecture = "arm64e"' in board, "board ADT arch missing"
    profile = (ROOT / "chenfeng/profiles/os/ios-27.0.1-24A446/profile.toml").read_text()
    assert '"app-macho-architecture" = "arm64e"' in profile, "profile ADT arch missing"
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert f"chenfeng-build={build}" in board, "chenfeng-build != BUILD_NUMBER"
    print(f"check-dyld-arch-identity PASSED (build {build})")


if __name__ == "__main__":
    main()
