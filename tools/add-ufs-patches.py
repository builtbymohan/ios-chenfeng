#!/usr/bin/env python3
"""Fetch sweet UFS patches and add them to the chenfeng kernel build as 0069-0071.
0028 is adapted: its bsd/conf/files hunk is rewritten for chenfeng's file
(which has sweet_sample.c + chenfeng_log.c between memdev.c and mem.c).
0030 and 0034 are copied unchanged (they only touch sweet_ufs.c).
"""
import urllib.request
import re
import os

BASE = "https://raw.githubusercontent.com/dipa-studio/ios-sweet/main/xnu/patches"
PATCHES_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "xnu", "patches")

ADAPTED_FILES = (
    "diff --git a/bsd/conf/files b/bsd/conf/files\n"
    "--- a/bsd/conf/files\n"
    "+++ b/bsd/conf/files\n"
    "@@ -105,8 +105,9 @@\n"
    " bsd/dev/random/randomdev.c\t\tstandard\n"
    " \n"
    " bsd/dev/memdev.c\t\t\tstandard\n"
    " bsd/dev/sweet_sample.c\t\t\tstandard\n"
    " bsd/dev/chenfeng_log.c\t\t\tstandard\n"
    "+bsd/dev/sweet_ufs.c\t\t\tstandard\n"
    " bsd/dev/mem.c\t\t\t\tstandard\n"
    " bsd/dev/munge.c \t\t\toptional config_requires_u32_munging\n"
    " bsd/dev/unix_startup.c\t\t\tstandard\n"
)

def fetch(name):
    url = f"{BASE}/{name}"
    with urllib.request.urlopen(url, timeout=60) as r:
        return r.read().decode("utf-8")

def main():
    # 0028 -> 0069 (adapted)
    p28 = fetch("0028-sweet-ufs-root-device.patch")
    new28, n = re.subn(
        r"diff --git a/bsd/conf/files.*?((?=diff --git a/iokit)|$)",
        lambda m: ADAPTED_FILES,
        p28,
        count=1,
        flags=re.S,
    )
    assert n == 1, "bsd/conf/files section not found in 0028"
    assert "bsd/dev/sweet_ufs.c" in new28
    assert "bsd/dev/chenfeng_log.c" in new28
    out69 = os.path.join(PATCHES_DIR, "0069-sweet-ufs-root-device.patch")
    with open(out69, "w") as f:
        f.write(new28)
    print(f"wrote {out69} ({len(new28)} bytes)")

    # 0030 -> 0070, 0034 -> 0071 (unchanged)
    for src, dst in [
        ("0030-sweet-ufs-writes.patch", "0070-sweet-ufs-writes.patch"),
        ("0034-sweet-ufs-dma-above-4g.patch", "0071-sweet-ufs-dma-above-4g.patch"),
    ]:
        data = fetch(src)
        out = os.path.join(PATCHES_DIR, dst)
        with open(out, "w") as f:
            f.write(data)
        print(f"wrote {out} ({len(data)} bytes)")

if __name__ == "__main__":
    main()
