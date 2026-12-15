#!/usr/bin/env python3
"""chenfeng build65 check (BUILD-ATTEMPT.md 6.233).

Build64 PAC-faulted at NativeUfsBlock::doAsyncReadWrite+0x1c0:
`blraaz x8` on completion->action. IOStorageFamily signs the
IOStorageCompletion action IA with type discriminator 0xe90c (no
address diversity) when it builds a completion, and
IOStorage::complete authenticates exactly that; the public header
declares the field plain, so the native call authenticated a zero
discriminator. Build65 calls through a __ptrauth(0, 0, 0xe90c)
overlay (completeStorage in NativeUfs.cpp).

Asserts:
1. doAsyncReadWrite contains no blraaz/braaz and does contain a
   `mov xN, #0xe90c` + `blraa` completion call.
2. Class-wide auth audit: no unchained authenticated-pointer-shaped
   word (auth=1, bind=0, step=0, any key/address-diversity/diversity,
   target in collection __TEXT_EXEC) in the live native data
   segments (__NDATA_CONST/__NDATA, i.e. the kernel entry's
   __DATA_CONST/__DATA) or in any retained bundle's
   __DATA_CONST/__DATA. Words in the dead original-kernel slots of
   the root __DATA_CONST/__DATA (in no entry segment) are not live
   and are not counted.

Usage: check-storage-completion-pac.py [kernel.macho]
"""
import pathlib
import struct
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"
sys.path.insert(0, str(ROOT / "chenfeng/kits/XnuPrelink"))

from kc_image import Image  # noqa: E402

DISCRIMINATOR = 0xE90C
DO_ASYNC = ("__ZN14NativeUfsBlock16doAsyncReadWriteEP18IOMemoryDescriptor"
            "yyP19IOStorageAttributesP19IOStorageCompletion")


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    image = Image(data)
    fixups = image.fixups()

    va, off = image.entries["com.apple.kernel"]
    kernel = Image(data, off)
    symbols = {}
    for addr, names in kernel.symbols().items():
        for name in names:
            symbols.setdefault(name, addr)
    # doAsyncReadWrite plus the completeStorage helper if the compiler
    # kept it out of line.
    starts = [symbols[DO_ASYNC]] + [addr for name, addr in symbols.items()
                                    if "completeStorage" in name]
    words = []
    start = starts[0]
    for fn in starts:
        end = min(addr for addr in symbols.values() if addr > fn)
        code = image.read(fn, end - fn)
        words += [struct.unpack_from("<I", code, i)[0]
                  for i in range(0, len(code) - 3, 4)]
    zero_branch = [hex(w) for w in words
                   if w & ~0x3E0 in (0xD63F081F, 0xD61F081F)]
    assert not zero_branch, (
        "doAsyncReadWrite still authenticates a completion with a zero "
        f"discriminator (blraaz/braaz at {zero_branch}); IOStorageFamily "
        "signs the action IA/0xe90c")
    # mov xN, #0xe90c (movz) followed by blraa x?, xN
    found = False
    for at, word in enumerate(words):
        if word & ~31 == 0xD2800000 | (DISCRIMINATOR << 5):
            reg = word & 31
            if any(w & ~0x3E0 == 0xD73F0800 | reg
                   for w in words[at:at + 4]):
                found = True
    assert found, "no `mov xN, #0xe90c` + `blraa x?, xN` in doAsyncReadWrite"

    text = next(s for s in image.segments if s["name"] == "__TEXT_EXEC")

    def unchained(name, seg_va, size):
        found = []
        if not size:
            return found
        blob = image.read(seg_va, size)
        for offset in range(0, len(blob) - 7, 8):
            site = seg_va + offset
            if site in fixups:
                continue
            word, = struct.unpack_from("<Q", blob, offset)
            if not word >> 63 or (word >> 62) & 1 \
                    or (word >> 51) & 0x7FF or ((word >> 49) & 3) > 2:
                continue
            target = image.base + (word & 0xFFFFFFFF)
            if target % 4 == 0 and text["va"] <= target \
                    < text["va"] + text["filesize"]:
                found.append((name, site, target))
        return found

    bad = []
    for segment in image.segments:
        if segment["name"] in ("__NDATA_CONST", "__NDATA"):
            bad += unchained("native " + segment["name"],
                             segment["va"], segment["filesize"])
    retained = 0
    for name, (_, entry_off) in image.entries.items():
        if name == "com.apple.kernel":
            continue
        retained += 1
        entry = Image(data, entry_off)
        for segment in entry.segments:
            if segment["name"] in ("__DATA_CONST", "__DATA"):
                bad += unchained(f"{name} {segment['name']}",
                                 segment["va"], segment["filesize"])
    assert not bad, "unchained authenticated pointers: " + ", ".join(
        f"{name} {site:#x}->{target:#x}" for name, site, target in bad[:16])

    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    print(f"check-storage-completion-pac PASSED (build {build}, "
          f"doAsyncReadWrite blraa IA/0xe90c, 0 unchained auth pointers "
          f"in native data + {retained} retained bundles)")


if __name__ == "__main__":
    main()
