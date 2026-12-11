#!/usr/bin/env python3
"""Zero the PAC discriminator at IIG dispatch call sites in the kernel.

The IORPC _Dispatch functions generated from .iig files call the _Impl
method through a handler pointer. With this toolchain's clang, the
generated code signs the impl address with the handler type's nonzero
ptrauth discriminator

    mov   x17, #<discriminator>
    pacia x16, x17
    mov   x8, x16            ; (or x9/x10)
    ...                      ; argument setup
    blraaz x8                ; authenticate with ZERO context

but authenticates the call with zero context (blraaz), like every other
indirect call in the kernel (there are no blraa-with-discriminator calls
in the image). Sign context != authenticate context, so the first
dispatch reached at boot FPAC-faults:

    panic: PAC failure from kernel with IA key while branching to x8
    in IOService::_Dispatch (build4, chenfeng build log 6.169)

Align the sign side with the kernel-wide zero-context call convention by
zeroing the discriminator immediate at exactly these sites. The pointer
stays IA-signed and authenticated at the call, same as the thousands of
other blraaz sites; PAC is not weakened.

Safety: a site is patched only if x17 is not referenced by any other
instruction between the discriminator load and the blraaz (conservative
register-field check). Any site matching the broad pattern but violating
the safety check fails the build loudly instead of being skipped, so a
codegen change gets human review. Idempotent: already-zero immediates
are left alone. Must run BEFORE the source-crypto seal, which HMACs
__text.
"""

import struct
import sys


def is_pacia_x16_x17(w):
    return w == 0xDAC10230


def is_blraaz(w):
    return (w & 0xFFFFFC1F) == 0xD63F081F


def is_movz_x17(w):
    # MOVZ X17, #imm16 (any hw): opcode bits [31:23] + Rd == 17.
    return (w & 0xFF80001F) == 0xD2800011


def reg_fields(w):
    return {w & 0x1F, (w >> 5) & 0x1F, (w >> 10) & 0x1F, (w >> 16) & 0x1F}


def find_text(data):
    """Return (file_offset, size) of __TEXT_EXEC,__text in a Mach-O 64."""
    magic = struct.unpack("<I", data[:4])[0]
    if magic != 0xFEEDFACF:
        raise SystemExit(f"not a Mach-O 64 file (magic {magic:#x})")
    ncmds = struct.unpack("<I", data[16:20])[0]
    off = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack("<II", data[off : off + 8])
        if cmd == 0x19:  # LC_SEGMENT_64
            nsects = struct.unpack("<I", data[off + 64 : off + 68])[0]
            for j in range(nsects):
                so = off + 72 + j * 80
                sname = data[so : so + 16].split(b"\x00")[0].decode()
                segname = data[so + 16 : so + 32].split(b"\x00")[0].decode()
                _saddr, ssize, soffset = struct.unpack(
                    "<QQI", data[so + 32 : so + 52]
                )
                if segname == "__TEXT_EXEC" and sname == "__text":
                    return soffset, ssize
        off += cmdsize
    raise SystemExit("__TEXT_EXEC,__text not found")


def patch_kernel(path):
    with open(path, "r+b") as f:
        data = bytearray(f.read())
    base_off, size = find_text(data)
    nwords = size // 4
    words = list(
        struct.unpack("<%dI" % nwords, data[base_off : base_off + nwords * 4])
    )

    patched = 0
    already_zero = 0
    for i, w in enumerate(words):
        if not is_blraaz(w):
            continue
        for j in range(max(0, i - 6), i):
            if not is_pacia_x16_x17(words[j]):
                continue
            movk = None
            for k in range(max(0, j - 3), j):
                if is_movz_x17(words[k]):
                    movk = k
            if movk is None:
                raise SystemExit(
                    f"{path}: pacia x16,x17 at word {j} before blraaz at "
                    f"word {i} has no movz x17 discriminator load; "
                    "codegen changed, review patch-iig-dispatch-pac.py"
                )
            # x17 must be referenced only by the mov and the pacia.
            for m in range(movk + 1, i):
                if m == j:
                    continue
                if 17 in reg_fields(words[m]):
                    raise SystemExit(
                        f"{path}: x17 referenced between discriminator "
                        f"load (word {movk}) and blraaz (word {i}) by "
                        f"instruction {words[m]:#010x}; refusing to patch, "
                        "review patch-iig-dispatch-pac.py"
                    )
            imm = (words[movk] >> 5) & 0xFFFF
            if imm == 0:
                already_zero += 1
            else:
                words[movk] &= ~(0xFFFF << 5)  # movz x17, #0
                patched += 1
            break

    if patched:
        data[base_off : base_off + nwords * 4] = struct.pack(
            "<%dI" % nwords, *words
        )
        with open(path, "r+b") as f:
            f.write(data)
    print(
        f"patch-iig-dispatch-pac: {path}: zeroed {patched} dispatch "
        f"discriminator(s), {already_zero} already zero"
    )
    return patched


def main(argv):
    if len(argv) < 2:
        raise SystemExit("usage: patch-iig-dispatch-pac.py <kernel> [...]")
    for path in argv[1:]:
        patch_kernel(path)


if __name__ == "__main__":
    main(sys.argv)
