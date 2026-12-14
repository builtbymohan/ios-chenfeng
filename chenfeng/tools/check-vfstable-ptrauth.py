#!/usr/bin/env python3
"""Verify vfstable.vfc_mountroot ptrauth qualification (build38, 6.206).

Build37 panicked in native _vfs_mountroot branching blraaz (zero-context)
to APFS's vfc_mountroot, which install_apfs_vfs_fs stores pacia with
discriminator 0xbcad. This check re-derives that discriminator from the
APFS install code in kernel.macho, asserts the patch qualifies the field
with CHENFENG_SPTR, and asserts the built native _vfs_mountroot now
authenticates with a discriminator (blraa, not blraaz) at the
vfc_mountroot call site (ldr x8,[x21,#40] then branch).
"""
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "kits" / "XnuPrelink"))
from kc_image import Image, scan  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
PATCH = ROOT / "chenfeng/patches/xnu-12377/chenfeng-vfstable-ptrauth.patch"
KERNEL = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"


def words(img, va, length):
    code = img.read(va, length)
    return [struct.unpack_from("<I", code, i)[0] for i in range(0, length, 4)]


def main():
    patch = PATCH.read_text()
    assert "CHENFENG_SPTR(int (*)(mount_t, vnode_t, vfs_context_t)) vfc_mountroot" in patch, \
        "patch does not qualify vfc_mountroot"

    data = KERNEL.read_bytes()
    root = Image(data)

    # APFS side: pacia x16,#disc ; str x16,[x8,#40] in install_apfs_vfs_fs.
    _, off = root.entries["com.apple.filesystems.apfs"]
    apfs = Image(data, off)
    text = next(s for s in apfs.sections if s["name"] == "__text")
    _, refs, _ = scan(apfs.read(text["va"], text["size"]), text["va"])
    install = [h for h, t, _ in refs if apfs.cstring(t) == "install_apfs_vfs_fs"]
    assert install, "install_apfs_vfs_fs refs not found"
    disc = None
    ws = words(apfs, install[-1] - 0x40, 0x200)
    for a, b, c in zip(ws, ws[1:], ws[2:]):
        # mov x17,#imm16 ; pacia x16,x17 ; str x16,[x8,#40]
        if a & 0xffe0001f == 0xd2800011 and b == 0xdac10230 and c == 0xf9001510:
            disc = (a >> 5) & 0xffff
    assert disc is not None, "APFS pacia/str vfc_mountroot store not found"
    print(f"apfs vfc_mountroot discriminator: {disc:#x}")
    assert disc == 0xBCAD, f"unexpected discriminator {disc:#x}"

    # Native side: _vfs_mountroot must blraa (discriminator) not blraaz.
    _, off = root.entries["com.apple.kernel"]
    kern = Image(data, off)
    syms = kern.symbols()
    mountroot = next(a for a, names in syms.items() if "_vfs_mountroot" in names)
    ws = words(kern, mountroot, 0x800)
    sites = []
    for i, w in enumerate(ws):
        # ldr x8,[x21,#40]
        if w == 0xf94016a8:
            nxt = ws[i + 1:i + 20]
            sites.append((mountroot + 4 * i, nxt))
    assert sites, "ldr x8,[x21,#40] not found in _vfs_mountroot"
    ok = False
    for va, nxt in sites:
        # Qualified load+call is either blraa x8,x<disc> or
        # autia x8,x<disc> (+paciza) then blraaz x8. Bare blraaz with
        # no preceding autia/blraa is the build37 bug.
        authed = any(w & 0xfffffe00 == 0xd73f0800 or w & 0xffffffe0 in (0xdac11200, 0xdac11220)
                     for w in nxt)
        bare = any(w == 0xd63f091f for w in nxt)  # blraaz x8
        if authed:
            print(f"native call at {va:#x}: discriminator-authenticated")
            ok = True
        elif bare:
            print(f"native call at {va:#x}: blraaz x8 (ZERO-CONTEXT - BUG)")
    assert ok, "native _vfs_mountroot still zero-context at vfc_mountroot call"
    print("VFSTABLE PTRAUTH CHECK PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
