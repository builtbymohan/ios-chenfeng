#!/usr/bin/env python3
"""chenfeng build72 regression check (BUILD-ATTEMPT.md 6.240).

Build71 RAM test: SystemOS mount verified, graft ok, libignition
complete, grade sub=2, yet pid1 namei
dyld_shared_cache_arm64e_x1 err=2, libSystem err=2,
shared_region check_np -1 errno12, dyld Library not loaded.
pid1 ENOENTs while pid0 kernel probes err=0: graft fallbacks
ran only when def AND cry both failed, bind/ramfs skips keyed
on the plain probe only, negative name-cache entries from
pre-graft probes may shadow the graft, DYLD env was conditional
on init_envp being unset, and AFP/GPI commpage bits survived
the build71 FEAT mask.

Asserts the build72 fix in the built kernel + patches:
(1) namei canonical retry -- user LOOKUP/OPEN only
(cn_nameiop == LOOKUP, never CREATE/DELETE/RENAME, pid > 0)
of a dyld_shared_cache_arm64e* component or
/usr/lib/libSystem.B.dylib that ENOENTs is re-driven once at
the canonical preboot cryptex path (plain, _x1 stripped),
saved ndp state restored; namei-retry/namei-retry-ret prints.
(2) Graft forcing: direct-APFS + union-root while def OR cry
fails; ramfs/bind skips require the _x1 probe too.
(3) cache_purge_negatives over the graft/cache directories.
(4) Dyld env always set: DYLD_SHARED_CACHE_DIR +
DYLD_SHARED_CACHE_DONT_VALIDATE=1 + DYLD_FALLBACK_LIBRARY_PATH
to the cryptex usr/lib.
(5) AFP/GPI cleared (gARM_FEAT_AFP, gARMv8Gpi, kHasFeatAFP,
kHasArmv8GPI) with afp=/gpi=/bits= in the feat-mask print.
cryptex72 strings, no stale cryptex71.
FAILS on the build71 kernel, PASSES on build72.

Usage: check-dyld-cache-retry.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: cryptex72 namei-retry ",
    b"namei-retry-ret pid=%d",
    b"chenfeng: cryptex72 negpurge ",
    b"dirs=%d/12 err=%d",
    b"chenfeng: cryptex72 dyld env set ",
    b"prev=%llx",
    b"DYLD_SHARED_CACHE_DIR=/private/preboot/Cryptexes/OS/System/Library/Caches/com.apple.dyld",
    b"DYLD_SHARED_CACHE_DONT_VALIDATE=1",
    b"DYLD_FALLBACK_LIBRARY_PATH=/private/preboot/Cryptexes/OS/usr/lib",
    b"chenfeng: cryptex72 feat-mask ",
    b"afp=%d gpi=%d bits=%llx",
    b"chenfeng: cryptex72 probe ",
    b"chenfeng: cryptex72 graft ok=%d",
]

ABSENT = [
    b"cryptex71",
]

CRY_NEEDLES = [
    "chenfeng_dyld_canonical_path",
    "cnp->cn_nameiop == LOOKUP",
    "ndp->ni_op == OP_LOOKUP",
    "ndp->ni_op == OP_OPEN",
    "p->p_pid > 0",
    "error == ENOENT && chenfengRetryEligible",
    "!chenfengRetried",
    "goto vnode_recycled;",
    "chenfengSavedDirp",
    "chenfengSavedSeg",
    "CAST_USER_ADDR_T(chenfengRetryPath)",
    "UIO_SYSSPACE",
    "chenfengProbeErr[0] != 0 ||",
    "chenfengBindProbeX[5] = {4, 4, 5, 5, 6}",
    "cache_purge_negatives(",
    "DYLD_SHARED_CACHE_DONT_VALIDATE=1",
    "if (chenfengCryEnv == 1) {",
]

ID_NEEDLES = [
    "gARM_FEAT_AFP = 0;",
    "kHasFeatAFP | kHasArmv8GPI",
    "afp=%d gpi=%d bits=%llx",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing string: {s!r}"
    for s in ABSENT:
        assert s not in data, f"stale string present: {s!r}"
    cry = (ROOT / "chenfeng/patches/xnu-12377/chenfeng-cryptex-mount.patch").read_text()
    for n in CRY_NEEDLES:
        assert n in cry, f"cryptex patch missing: {n!r}"
    # the retry must never fire for CREATE/DELETE/RENAME: the
    # eligibility gate is cn_nameiop == LOOKUP and the canonical
    # helper is only reached through it
    assert "cn_nameiop == CREATE" not in cry
    assert "cn_nameiop == DELETE" not in cry
    assert "cn_nameiop == RENAME" not in cry
    ident = (ROOT / "chenfeng/patches/xnu-12377/chenfeng-dyld-arch-identity.patch").read_text()
    for n in ID_NEEDLES:
        assert n in ident, f"identity patch missing: {n!r}"
    board = (ROOT / "chenfeng/board.toml").read_text()
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert f"chenfeng-build={build}" in board, "chenfeng-build != BUILD_NUMBER"
    print(f"check-dyld-cache-retry PASSED (build {build})")


if __name__ == "__main__":
    main()
