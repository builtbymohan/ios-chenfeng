#!/usr/bin/env python3
"""Verify peridot-apfs-register.patch vfse constants against kernel.macho.

Build36 reached mountroot and data-aborted in vfs_fsadd dereferencing the
legacy iPadOS vfe_opvdescs address. This check re-derives the exact
vfs_fsentry install_apfs_vfs_fs builds in the pinned prelinked kernel
(vfsops / opvdescs adrp+add refs and the vopcnt/flags immediates in its
stack construction) and asserts the patch carries those values.
"""
import re
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "kits" / "XnuPrelink"))
from kc_image import Image, scan  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
PATCH = ROOT / "chenfeng/patches/xnu-12377/peridot-apfs-register.patch"
KERNEL = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"


def main():
    patch = PATCH.read_text()
    want = {}
    for field in ("vfe_vfsops", "vfe_opvdescs"):
        m = re.search(rf"\.{field} = .*?(0x[0-9a-fA-F]+)UL", patch)
        assert m, f"{field} not found in patch"
        want[field] = int(m.group(1), 16)
    m = re.search(r"\.vfe_flags = (0x[0-9a-fA-F]+)", patch)
    want["vfe_flags"] = int(m.group(1), 16)
    m = re.search(r"\.vfe_vopcnt = (\d+)", patch)
    want["vfe_vopcnt"] = int(m.group(1))

    data = KERNEL.read_bytes()
    root = Image(data)
    _, off = root.entries["com.apple.filesystems.apfs"]
    apfs = Image(data, off)
    text = next(s for s in apfs.sections if s["name"] == "__text")
    code = apfs.read(text["va"], text["size"])
    _, refs, _ = scan(code, text["va"])
    install = [here for here, tgt, _ in refs if apfs.cstring(tgt) == "install_apfs_vfs_fs"]
    assert install, "install_apfs_vfs_fs string refs not found"
    # The vfse stack construction sits just before the fsadd call, between
    # the last install-string ref and the failed-to-vfs_fsadd string ref.
    lo, hi = install[-1] - 0x60, install[-1] + 0x40
    window_refs = [(h, t) for h, t, _ in refs if lo <= h <= hi]
    seg = {s["name"]: (s["va"], s["va"] + s["size"]) for s in apfs.segments}
    got = {}
    for _, tgt in window_refs:
        if seg["__DATA_CONST"][0] <= tgt < seg["__DATA_CONST"][1]:
            got.setdefault("vfe_vfsops", tgt)
        if seg["__DATA"][0] <= tgt < seg["__DATA"][1]:
            got.setdefault("vfe_opvdescs", tgt)
    words = [struct.unpack_from("<I", apfs.read(lo, hi - lo), i)[0]
             for i in range(0, hi - lo, 4)]
    # mov w8, #6 (vopcnt) and mov/movk w8, flags in the construction.
    assert 0x528000c8 in words, "vopcnt mov w8,#6 not found"
    got["vfe_vopcnt"] = 6
    flags = None
    for a, b in zip(words, words[1:]):
        if a & 0xffe0001f == 0x52800008 and b & 0xffe0001f == 0x72a00008:
            flags = ((a >> 5) & 0xffff) | (((b >> 5) & 0xffff) << 16)
    assert flags is not None, "flags mov/movk not found"
    got["vfe_flags"] = flags

    ok = True
    for field in ("vfe_vfsops", "vfe_opvdescs", "vfe_vopcnt", "vfe_flags"):
        match = want[field] == got.get(field)
        ok &= match
        print(f"{field}: patch={want[field]:#x} kernel={got.get(field, 0):#x} "
              f"{'OK' if match else 'MISMATCH'}")
    print("APFS VFSE CHECK", "PASSED" if ok else "FAILED")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
