#!/usr/bin/env python3
"""chenfeng build67 check (BUILD-ATTEMPT.md 6.235).

Asserts the SystemOS cryptex mount is in the built kernel: ramfs at
/private/preboot + Cryptexes/OS mkdirs + owner-blob APFS mount of
/dev/nu1, mode5+anon+name@0x14 first and mode1 second, mount err=0
accepted outright (no post-mount path probes -- build57 hung in
them), graft = bindfs UNION mounts over existing sealed dirs only
(build59 mkdir/symlink graft failed EEXIST/EROFS/ENOENT on the RO
root) with per-step prints and plain-bind retry, optional ramfs
union over /System/Library/Caches first, gated shared_region
diagnostics, gated by chenfeng-cryptex-mount=1 in board.toml
matching chenfeng-build.

Usage: check-cryptex-mount.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: cryptex67 try=%u dev=%s",
    b"chenfeng: cryptex67 media-bootstrap",
    b"chenfeng: cryptex67 media-poll=%u",
    b"chenfeng: cryptex67 try-enter",
    b"NU-ASYNC-REJECT",
    b"NU-SYSOS-MEDIA started",
    b"NU-SYSOS-MEDIA deferred",
    b"NU-SYSOS-MEDIA bootstrap-enter",
    b"NU-DEVFS nodes=%d",
    b"chenfeng: cryptex67 devfs nodes=%d",
    b"NU-SYSOS-MEDIA pick=%s",
    b"NU-SYSOS-MEDIA rematch",
    b"NU8 open-reject",
    b"empty-unmount-enter",
    b"chenfeng: cryptex67 mount-ret",
    b"chenfeng: cryptex67 verify",
    b"empty-unmount try=%u",
    b"chenfeng: cryptex67 helper-verify",
    b"chenfeng: cryptex67 helper err=%d",
    b"chenfeng: cryptex67 alloc=%d ram=%d",
    b"chenfeng: cryptex67 dyld env set",
    b"chenfeng: cryptex67 graft ok=%d",
    b"chenfeng: cryptex67 graft-step",
    b"chenfeng: cryptex67 bind-ret",
    b"chenfeng: cryptex67 bind-retry-ret",
    b"chenfeng: cryptex67 ramfs-caches-ret",
    b"preboot-System",
    b"preboot-usr",
    b"ramfs-caches-union",
    b"bind-caches",
    b"bind-library",
    b"bind-cryptexes",
    b"bind-cryptex-os",
    b"bind-usr",
    b"/System/Library/Caches/com.apple.dyld",
    b"/System/Library/Caches",
    b"/System/Library",
    b"/System/Cryptexes/OS",
    b"/System/Cryptexes",
    b"/private/preboot/Cryptexes/OS/System/Library/Caches",
    b"/private/preboot/Cryptexes/OS/usr",
    b"bindfs",
    b"chenfeng: cryptex67 shared_region",
    b"chenfeng: cryptex67 load_init_program",
    b"DYLD_SHARED_CACHE_DIR=/private/preboot/Cryptexes/OS/System/Library/Caches/com.apple.dyld",
    b"Rave24A446.D17SystemCryptex",
    b"chenfeng-cryptex-mount",
]

ABSENT = [
    b"cryptex66",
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
