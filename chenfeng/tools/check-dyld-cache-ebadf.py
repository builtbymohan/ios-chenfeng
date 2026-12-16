#!/usr/bin/env python3
"""chenfeng build73 regression check (BUILD-ATTEMPT.md 6.241).

Build72 RAM-only video proved SystemOS mount + graft + negpurge +
cachehdr + grade sub=2 all succeeded, yet pid 1 preflightMainCacheFile
openat(dirfd=0) failed with EBADF (9) on both
dyld_shared_cache_arm64e_x1 (n=2) and plain dyld_shared_cache_arm64e
(n=3). Disassembly of iOS 27 dyld (24A446) proved why: build72
injected DYLD_SHARED_CACHE_DIR into pid 1's init_envp, causing
dyld::CacheFinder to open() the cache directory BEFORE _ignite() while
pid 1's fd table was empty (assigning fd=0, n=1 err=0); _ignite()
(getpid() == 1) then called __open_as(0..2) (dup2 clobbering fd 0)
and close(0..2) on exit, leaving cacheDirFD=0 dangling so every later
openat(cacheDirFD, ...) returned EBADF (9). Build72's namei-retry
only handled ENOENT, never EBADF.

Asserts the build73 fix in kernel.macho + patches:
(1) pid 1 init_envp no longer injects DYLD_SHARED_CACHE_DIR (or the
non-existent DYLD_SHARED_CACHE_DONT_VALIDATE=1), keeping
DYLD_FALLBACK_LIBRARY_PATH so CacheFinder runs _ignite() first and opens
/System/Library/Caches/com.apple.dyld/ cleanly after close(0..2);
(2) namei canonical retry rescues (error == ENOENT || error == EBADF);
(3) cryptex73 strings present, no stale cryptex72.
FAILS on the build71/build72 kernels, PASSES on build73.

Usage: check-dyld-cache-ebadf.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: cryptex73 dyld env set ",
    b"DYLD_FALLBACK_LIBRARY_PATH=/private/preboot/Cryptexes/OS/usr/lib",
    b"chenfeng: cryptex73 namei-retry ",
    b"namei-retry-ret pid=%d",
]

ABSENT = [
    b"cryptex72",
    b"DYLD_SHARED_CACHE_DIR=/private/preboot/Cryptexes/OS/System/Library/Caches/com.apple.dyld",
    b"DYLD_SHARED_CACHE_DONT_VALIDATE=1",
]

CRY_NEEDLES = [
    "(error == ENOENT || error == EBADF) && chenfengRetryEligible",
    "DYLD_FALLBACK_LIBRARY_PATH=/private/preboot/Cryptexes/OS/usr/lib",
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
    kern_exec_sec = cry.split("--- a/bsd/kern/kern_exec.c", 1)[1].split("diff --git", 1)[0]
    assert "DYLD_SHARED_CACHE_DIR=" not in kern_exec_sec, "kern_exec still injects DYLD_SHARED_CACHE_DIR"
    assert "DYLD_SHARED_CACHE_DONT_VALIDATE=" not in kern_exec_sec, "kern_exec still injects DYLD_SHARED_CACHE_DONT_VALIDATE"
    board = (ROOT / "chenfeng/board.toml").read_text()
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert f"chenfeng-build={build}" in board, "chenfeng-build != BUILD_NUMBER"
    print(f"check-dyld-cache-ebadf PASSED (build {build})")


if __name__ == "__main__":
    main()
