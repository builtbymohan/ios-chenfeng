#!/usr/bin/env python3
"""chenfeng build64 check (BUILD-ATTEMPT.md 6.232).

Asserts every NativeUfsBlock vtable slot is a chained fixup the boot
loader will sign, with the same key/diversity/address-diversity as the
Apple IOBlockStorageDevice slot at the same index, and that no
authenticated pointer to a bound original is left unchained anywhere in
native __NDATA_CONST (the NativeAES slots had the same defect).

Build63 failed this: the 7 slots inherited from the N_ABS-bound
IOBlockStorageDevice originals (init, getProperty, setProperties,
requestIdle, doUnmap, doSetPriority, doGetProvisionStatus) carried
auth-rebase-shaped words but no chain entry, so device->init(nullptr)
PAC-faulted in native_ufs_bootstrap_systemos_media+0x148. Build64
chains them in XnuPrelink relocate_native().

Usage: check-ufs-vtable-chain.py [kernel.macho]
"""
import pathlib
import struct
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"
sys.path.insert(0, str(ROOT / "chenfeng/kits/XnuPrelink"))

import native_prelink as np  # noqa: E402
from kc_image import Image  # noqa: E402

SLOTS = 190
INIT_SLOT = 21


def main():
    path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    data = path.read_bytes()
    image = Image(data)
    fixups = image.fixups()
    exports = {}
    for va, names in np.exports(data, np.macho(data)).items():
        for name in names:
            exports.setdefault(name, va)

    native_vt = exports["__ZTV14NativeUfsBlock"]
    # The bound __ZTV20IOBlockStorageDevice value is the address point
    # (prefix + 16); the prefix itself is 16 bytes earlier.
    apple_vt = exports["__ZTV20IOBlockStorageDevice"] - 16

    def signing(prefix, slot):
        word, = struct.unpack("<Q", image.read(prefix + 16 + slot * 8, 8))
        return (word >> 63, (word >> 49) & 3, (word >> 32) & 0xffff,
                (word >> 48) & 1)

    missing = [slot for slot in range(SLOTS)
               if native_vt + 16 + slot * 8 not in fixups]
    assert not missing, \
        f"NativeUfsBlock vtable slots not in chained fixups: {missing}"
    mismatched = [slot for slot in range(SLOTS)
                  if signing(native_vt, slot) != signing(apple_vt, slot)]
    assert not mismatched, \
        f"NativeUfsBlock slot signing differs from Apple: {mismatched}"
    init = fixups[native_vt + 16 + INIT_SLOT * 8]
    apple_init = fixups[apple_vt + 16 + INIT_SLOT * 8]
    assert init[0] == apple_init[0], \
        f"init slot target {init[0]:#x} != Apple init {apple_init[0]:#x}"
    assert init[1:] == (1, 0, 0x43aa, 1), f"init slot signing {init[1:]}"

    # Class-wide: no unchained auth-shaped word (step 0, address-diversified,
    # nonzero diversity, aligned target in collection text) may remain in
    # native constants. Build63 had 15 (7 NativeUfsBlock + 8 NativeAES).
    text = next(s for s in image.segments if s["name"] == "__TEXT_EXEC")
    unchained = []
    for segment in image.segments:
        # Native constants live in __NDATA_CONST (relocated layout);
        # collection __DATA_CONST is Apple kext constants, not scanned.
        if segment["name"] != "__NDATA_CONST" or not segment["filesize"]:
            continue
        blob = image.read(segment["va"], segment["filesize"])
        for offset in range(0, len(blob) - 7, 8):
            site = segment["va"] + offset
            if site in fixups:
                continue
            word, = struct.unpack_from("<Q", blob, offset)
            if not word >> 63 or (word >> 62) & 1 \
                    or (word >> 51) & 0xfff or not (word >> 48) & 1 \
                    or not (word >> 32) & 0xffff \
                    or (word >> 32) & 0xffff == 0xffff \
                    or (word >> 30) & 3:
                continue
            target = image.base + (word & 0x3fffffff)
            if target % 4 == 0 and text["va"] <= target \
                    < text["va"] + text["filesize"]:
                unchained.append((site, target))
    assert not unchained, \
        "unchained authenticated pointers in native constants: " + \
        ", ".join(f"{site:#x}->{target:#x}" for site, target in unchained)

    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    print(f"check-ufs-vtable-chain PASSED (build {build}, "
          f"{SLOTS}/{SLOTS} NativeUfsBlock slots chained, "
          f"init->{init[0]:#x} diversity 0x43aa, 0 unchained)")


if __name__ == "__main__":
    main()
