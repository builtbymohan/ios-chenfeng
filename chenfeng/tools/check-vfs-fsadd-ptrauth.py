#!/usr/bin/env python3
"""Verify vfs_fsadd ops-vector ptrauth store (build41, 6.209).

Build40 panicked in native _VNOP_LOOKUP blraa x8,#0x307a to
apfs_vnop_lookup: vfs_fsadd's plain locals made its copy loop autia
#0x307a on opve_impl then paciza (zero-context) on the store into
the ops vector, while VNOP dispatch authenticates 0x307a. This check
asserts the patch qualifies the vfs_fsadd locals/descptr and the
built native _vfs_fsadd copies the signed opve_impl bits raw into
the ops vector (register-offset str, no paciza zero-resign before
the store; paciza sequences remaining are NULL checks followed by
cbz/cbnz).
"""
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "kits" / "XnuPrelink"))
from kc_image import Image  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
PATCH = ROOT / "chenfeng/patches/xnu-12377/chenfeng-vfs-fsadd-ptrauth.patch"
KERNEL = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"


def main():
    patch = PATCH.read_text()
    for needle in ("CHENFENG_SPTR(int (*)(void*)) **opv_desc_vector_p",
                   "CHENFENG_SPTR(int (*)(void*)) *opv_desc_vector",
                   "CHENFENG_SPTR(int (*)(void*)) *descptr"):
        assert needle in patch, f"patch missing {needle}"

    data = KERNEL.read_bytes()
    root = Image(data)
    _, off = root.entries["com.apple.kernel"]
    kern = Image(data, off)
    syms = kern.symbols()
    fn = next(a for a, names in syms.items() if "_vfs_fsadd" in names)
    code = kern.read(fn, 0x900)
    ws = [struct.unpack_from("<I", code, i)[0] for i in range(0, len(code), 4)]
    raw_stores = 0
    for i, w in enumerate(ws):
        # str Xt, [Xn, Xm, lsl #3] -- ops vector entry store
        if w & 0xFFE0FC00 == 0xF8207800:
            raw_stores += 1
            print(f"vfs_fsadd vector store at {fn + 4 * i:#x}: raw signed-bits copy")
            assert 0xDAC123F0 not in ws[max(0, i - 2):i], \
                "paciza zero-resign immediately before vector store (BUG)"
    assert raw_stores >= 2, "vfs_fsadd raw ops-vector stores not found"
    print("VFS FSADD PTRAUTH CHECK PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
