#!/usr/bin/env python3
"""chenfeng build59 check (BUILD-ATTEMPT.md 6.227).

Asserts the SystemOS cryptex mount is in the built kernel: ramfs at
/private/preboot + Cryptexes/OS mkdirs + owner-blob APFS mount of
/dev/nu1, mode1+anon+name@0x14 first and mode5 second, mount err=0
accepted outright (no post-mount path probes -- build57 hung in
them), graft symlinks at every dyld search path with per-step
prints and bindfs only on non-EEXIST symlink failure, gated
shared_region diagnostics, gated by chenfeng-cryptex-mount=1 in
board.toml matching chenfeng-build.

Usage: check-cryptex-mount.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: cryptex59 try=%u mode=%u",
    b"chenfeng: cryptex59 mount-ret",
    b"chenfeng: cryptex59 helper err=%d",
    b"chenfeng: cryptex59 alloc=%d ram=%d",
    b"chenfeng: cryptex59 dyld env set",
    b"chenfeng: cryptex59 graft ok=%d",
    b"chenfeng: cryptex59 graft-step",
    b"preboot-System",
    b"preboot-usr",
    b"system-cache-dyld",
    b"system-cache-dyld-bindfs",
    b"system-library-dyld",
    b"system-private",
    b"system-cryptex-os",
    b"/System/Library/Caches/com.apple.dyld",
    b"/System/Library/dyld",
    b"/System/private",
    b"bindfs",
    b"chenfeng: cryptex59 shared_region",
    b"chenfeng: cryptex59 load_init_program",
    b"DYLD_SHARED_CACHE_DIR=/private/preboot/Cryptexes/OS/System/Library/Caches/com.apple.dyld",
    b"Rave24A446.D17SystemCryptex",
    b"chenfeng-cryptex-mount",
]

ABSENT = [
    b"cryptex58",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing string: {s!r}"
    for s in ABSENT:
        assert s not in data, f"stale string present: {s!r}"
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert '"chenfeng-cryptex-mount=1"' in board, "chenfeng-cryptex-mount=1 not in board kernel_args"
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert f"chenfeng-build={build}" in board, "chenfeng-build != BUILD_NUMBER"
    series = (ROOT / "chenfeng/patches/xnu-12377/series").read_text()
    assert "chenfeng-cryptex-mount.patch" in series, "patch not in series"
    print(f"check-cryptex-mount PASSED (build {build})")


if __name__ == "__main__":
    main()
