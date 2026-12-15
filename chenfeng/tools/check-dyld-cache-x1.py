#!/usr/bin/env python3
"""chenfeng build69 regression check (BUILD-ATTEMPT.md 6.237).

Build68 proved the SystemOS graft (probes def0 cry0 pre0 lib2,
libignition complete) yet dyld died Library not loaded libSystem:
pid1 namei showed dyld asks for dyld_shared_cache_arm64e_x1 while
the on-disk split cache is dyld_shared_cache_arm64e + .01-.77
segments, so the open ENOENTed with no plain-name fallback.

Asserts the build69 fix is in the built kernel: gated namei
_x1 -> plain cache-name translation (namei/namei-ret trace
strings, _x1 probe paths incl. the _x1.01 segment), 8-path probe
format (defx/cryx/prex/segx), shared_region filename print, and
no stale cryptex68 strings. FAILS on the build68 kernel, PASSES
on build69.

Usage: check-dyld-cache-x1.py [kernel.macho]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"

STRINGS = [
    b"chenfeng: cryptex69 namei",
    b"chenfeng: cryptex69 namei-ret",
    b"pid=%d n=%u x1=%d path=%s",
    b"dyld_shared_cache_arm64e_x1",
    b"/System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e_x1",
    b"/System/Cryptexes/OS/System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e_x1",
    b"/private/preboot/Cryptexes/OS/System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e_x1",
    b"/System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e_x1.01",
    b"lib=%d defx=%d cryx=%d prex=%d",
    b"segx=%d",
    b"chenfeng: cryptex69 shared_region",
    b"shared_region file=%u pid=%d",
    b"name=%s",
    b"chenfeng-cryptex-mount",
]

ABSENT = [
    b"cryptex68",
]


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    for s in STRINGS:
        assert s in data, f"missing string: {s!r}"
    for s in ABSENT:
        assert s not in data, f"stale string present: {s!r}"
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    board = (ROOT / "chenfeng/board.toml").read_text()
    assert f"chenfeng-build={build}" in board, "chenfeng-build != BUILD_NUMBER"
    print(f"check-dyld-cache-x1 PASSED (build {build})")


if __name__ == "__main__":
    main()
