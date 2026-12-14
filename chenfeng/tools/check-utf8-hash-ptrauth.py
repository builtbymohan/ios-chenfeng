#!/usr/bin/env python3
"""Verify utf8 hash_func ptrauth authentication (build40, 6.208).

Build39 mounted the APFS root volume then panicked in native
_utf8_normalizeOptCaseFoldAndHash branching blraaz (zero-context) to
the hash_func callback, which APFS signs IA with discriminator
0xc231 = ptrauth_type_discriminator(void (*)(void *, size_t, void *)).
This check re-derives that discriminator from the APFS call sites in
kernel.macho, asserts the patch normalizes + calls through a
CHENFENG_SPTR-qualified local, and asserts the built native function
authenticates with the discriminator (blraa #0xc231, not blraaz).
"""
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "kits" / "XnuPrelink"))
from kc_image import Image, scan  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
PATCH = ROOT / "chenfeng/patches/xnu-12377/chenfeng-utf8-hash-ptrauth.patch"
KERNEL = ROOT / "workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"
CALLBACK = 0xFFFFFFF00A05D878


def words(img, va, length):
    code = img.read(va, length)
    return [struct.unpack_from("<I", code, i)[0] for i in range(0, length, 4)]


def main():
    patch = PATCH.read_text()
    assert "CHENFENG_SPTR(chenfeng_hash_func_t) hash_fn" in patch, \
        "patch does not qualify hash_fn local"
    assert "CHENFENG_NORM(chenfeng_hash_func_t, hash_func)" in patch, \
        "patch does not normalize hash_func"

    data = KERNEL.read_bytes()
    root = Image(data)

    # APFS side: adrp/add callback; mov x17,#disc; pacia x16,x17; mov x3,x16.
    _, off = root.entries["com.apple.filesystems.apfs"]
    apfs = Image(data, off)
    text = next(s for s in apfs.sections if s["name"] == "__text")
    _, refs, _ = scan(apfs.read(text["va"], text["size"]), text["va"])
    sites = [h for h, t, _ in refs if t == CALLBACK]
    assert sites, "APFS hash callback references not found"
    discs = set()
    for site in sites:
        ws = words(apfs, site, 0x14)
        # mov x17,#imm16 ; pacia x16,x17 ; mov x3,x16
        if ws[1] & 0xFFE0001F == 0xD2800011 and ws[2] == 0xDAC10230 \
                and ws[3] == 0xAA1003E3:
            discs.add((ws[1] >> 5) & 0xFFFF)
    assert discs, "APFS pacia hash_func store not found"
    print(f"apfs hash_func discriminator(s): {[hex(d) for d in sorted(discs)]}")
    assert discs == {0xC231}, f"unexpected discriminator(s) {discs}"

    # Native side: _utf8_normalizeOptCaseFoldAndHash must blraa with
    # #0xc231, not blraaz, at the hash call.
    _, off = root.entries["com.apple.kernel"]
    kern = Image(data, off)
    syms = kern.symbols()
    fn = next(a for a, names in syms.items()
              if "_utf8_normalizeOptCaseFoldAndHash" in names)
    ws = words(kern, fn, 0x800)
    ok = False
    for i, w in enumerate(ws):
        # mov x17,#0xc231 followed within 4 insns by blraa x?,x17
        if w & 0xFFE0001F == 0xD2800011 and ((w >> 5) & 0xFFFF) == 0xC231:
            for v in ws[i + 1:i + 5]:
                # blraa Xn, x17 (modifier in bits 4:0, Rn in bits 9:5)
                if v & ~0x3E0 == 0xD73F0811:
                    print(f"native call at {fn + 4 * i:#x}: blraa #0xc231")
                    ok = True
        if w & 0xFFFFFC1F == 0xD63F081F:
            print(f"native blraaz at {fn + 4 * i:#x} (ZERO-CONTEXT - BUG)")
    assert ok, "native utf8 hash call still zero-context"
    print("UTF8 HASH PTRAUTH CHECK PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
