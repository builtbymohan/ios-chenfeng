#!/usr/bin/env python3
"""chenfeng build70 regression check (BUILD-ATTEMPT.md 6.238).

Build69 RAM test: graft verified (verify sys0 usr0 cache0 seg0
main0, graft ok, libignition complete) yet pid1 namei for
dyld_shared_cache_arm64e_x1 returned err=2, libSystem err=2,
dyld died Library not loaded, shared_region check_np -1
errno12, launchd fatal signal 6 -- and pid0 namei trace spam
(n=0..100+) buried the probe summary. Root cause: the build69
in-place _x1 removal had its bcopy arguments reversed
(bcopy(src, dst, len) copied FROM the _x1 TO after it,
overwriting the terminating NUL with '_' and leaving
...arm64e_x1_... as the lookup component), so every translated
lookup failed, pid0 x-probes and pid1 alike; only plain-name
probes succeeded.

Asserts the build70 fix: single gated helper
chenfeng_translate_dyld_cache_x1 with the correct bcopy
direction (suffix shifted left over the _x1), called from
namei copyin, volfs realpath and symlink expansion; per-pid
namei trace caps (pid0 8, pid1 96, other translated 32);
cryptex70 strings in the built kernel, no stale cryptex69.
FAILS on the build69 kernel, PASSES on build70.

Usage: check-dyld-cache-x1-pid1.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: cryptex70 namei",
    b"chenfeng: cryptex70 namei-ret",
    b"pid=%d n=%u x1=%d path=%s",
    b"chenfeng: cryptex70 probe ",
    b"lib=%d defx=%d cryx=%d prex=%d",
    b"segx=%d",
    b"chenfeng: cryptex70 shared_region",
    b"shared_region file=%u pid=%d",
    b"/System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e_x1",
    b"/System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e_x1.01",
    b"chenfeng-cryptex-mount",
]

ABSENT = [
    b"cryptex69",
]

PATCH_NEEDLES = [
    "chenfeng_translate_dyld_cache_x1(char *buf, u_int *pathlen)",
    # correct direction: src is after the _x1, dst is the _x1
    "bcopy(buf + chenfengM + 3, buf + chenfengM,",
    "chenfengNameiTracePid0",
    "chenfengNameiTracePid1",
    "chenfengNameiTraceOther",
    "chenfengLimit = 8;",
    "chenfengLimit = 96;",
    "chenfengLimit = 32;",
]

PATCH_ABSENT = [
    # the build69 reversed move
    "bcopy(cnp->cn_pnbuf +\n+\t\t\t\t\t    chenfengM,",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing string: {s!r}"
    for s in ABSENT:
        assert s not in data, f"stale string present: {s!r}"
    patch = (ROOT / "chenfeng/patches/xnu-12377/chenfeng-cryptex-mount.patch").read_text()
    for n in PATCH_NEEDLES:
        assert n in patch, f"patch missing: {n!r}"
    for n in PATCH_ABSENT:
        assert n not in patch, f"patch still has reversed bcopy: {n!r}"
    # helper definition + namei + volfs + symlink call sites
    assert patch.count("chenfeng_translate_dyld_cache_x1(") >= 4, \
        "helper call sites missing (namei/volfs/symlink)"
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, "chenfeng-build != BUILD_NUMBER"
    print(f"check-dyld-cache-x1-pid1 PASSED (build {build})")


if __name__ == "__main__":
    main()
