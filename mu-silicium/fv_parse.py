#!/usr/bin/env python3
"""UEFI Firmware Volume / FFS parser for Qualcomm abl/imagefv/uefi images.
Handles nested FVs and LZMA GUID-defined sections (via xz).
Usage: fv_parse.py <image> [outdir]"""
import os, struct, subprocess, sys, tempfile, uuid

LZMA_GUID = bytes.fromhex("98584eee143959429d6edc7bd79403cf")
GZIP_GUID = bytes.fromhex("e91f301d79be534391c2d23bc959ae0c")

def guid_str(b):
    return str(uuid.UUID(bytes_le=b)).upper()

FFS_TYPES = {0x01: "RAW", 0x02: "FREEFORM", 0x03: "SECURITY_CORE", 0x04: "PEI_CORE",
             0x05: "DXE_CORE", 0x06: "PEIM", 0x07: "DRIVER", 0x08: "COMBINED_PEIM_DRIVER",
             0x09: "APPLICATION", 0x0A: "SMM", 0x0B: "FIRMWARE_VOLUME_IMAGE",
             0x0C: "COMBINED_SMM_DXE", 0x0D: "SMM_CORE", 0x0E: "SMM_STANDALONE",
             0x0F: "SMM_CORE_STANDALONE", 0xF0: "FFS_PAD"}

SEC_TYPES = {0x01: "COMPRESSION", 0x02: "GUID_DEFINED", 0x03: "DISPOSABLE",
             0x10: "PE32", 0x11: "PIC", 0x12: "TE", 0x13: "DXE_DEPEX",
             0x14: "VERSION", 0x15: "USER_INTERFACE", 0x16: "COMPATIBILITY16",
             0x17: "FIRMWARE_VOLUME_IMAGE", 0x18: "FREEFORM_SUBTYPE_GUID",
             0x19: "RAW", 0x1A: "PEI_DEPEX", 0x1B: "SMM_DEPEX"}

def lzma_decompress(data):
    """data is a complete .lzma stream (13-byte header + raw LZMA1)."""
    with tempfile.NamedTemporaryFile(delete=False) as f:
        f.write(data)
        path = f.name
    try:
        r = subprocess.run(["xz", "-dc", "--format=lzma", path],
                           capture_output=True, timeout=120)
        if r.returncode != 0:
            raise RuntimeError(f"xz failed: {r.stderr.decode()[:200]}")
        return r.stdout
    finally:
        os.unlink(path)

def guid_decompress(guid, data):
    """Decompress a GUID-defined section payload."""
    import gzip
    if guid == LZMA_GUID:
        return lzma_decompress(data), "LZMA"
    if guid == GZIP_GUID:
        return gzip.decompress(data), "GZIP"
    raise RuntimeError(f"unknown GUID-defined compression {guid.hex()}")

def parse_sections(data, base_off, out, depth=0):
    """Parse sections in an FFS file body. Fills out dict with pe32/depex/raw.
    Returns list of (type, off, size). Recurses into GUID-defined LZMA sections."""
    secs = []
    off = 0
    while off + 4 <= len(data):
        size = int.from_bytes(data[off:off+3], "little")
        stype = data[off+3]
        if size == 0:
            break
        if size == 0xFFFFFF:
            size = int.from_bytes(data[off+4:off+8], "little")
            hdr = 8
        else:
            hdr = 4
        secs.append((SEC_TYPES.get(stype, f"0x{stype:02X}"), base_off + off, size))
        body = data[off+hdr:off+size]
        if stype == 0x10:
            out["pe32"] = body
        elif stype == 0x12:
            out["te"] = body
        elif stype == 0x13:
            out["depex"] = body
        elif stype == 0x19:
            out.setdefault("raw", []).append(body)
        elif stype == 0x02 and len(body) >= 24 and body[4:20] in (LZMA_GUID, GZIP_GUID):
            doff = int.from_bytes(body[20:22], "little")
            try:
                dec, kind = guid_decompress(body[4:20], body[doff:])
                out["compressed"] = kind
                parse_sections(dec, base_off + off, out, depth + 1)
            except Exception as e:
                out["decompress_error"] = str(e)
        elif stype == 0x01:  # compression section: skip (rare in these images)
            out["compressed_section"] = True
        off += (size + 3) & ~3
    return secs

def parse_fv(data, fv_off):
    sig = data[fv_off+0x28:fv_off+0x2C]
    assert sig == b"_FVH", f"no _FVH at {fv_off:#x}: {sig!r}"
    fv_len = int.from_bytes(data[fv_off+0x20:fv_off+0x28], "little")
    hdr_len = int.from_bytes(data[fv_off+0x30:fv_off+0x32], "little")
    ext_off = int.from_bytes(data[fv_off+0x34:fv_off+0x36], "little")
    if ext_off:
        ext_size = int.from_bytes(data[fv_off+ext_off+16:fv_off+ext_off+20], "little")
        start = fv_off + ext_off + ext_size
        start = (start + 7) & ~7
    else:
        start = fv_off + hdr_len
    files = []
    off = start
    end = fv_off + fv_len
    while off + 24 <= end:
        name = data[off:off+16]
        ftype = data[off+18]
        size = int.from_bytes(data[off+20:off+23], "little")
        if ftype == 0xF0:  # PAD file: skip it
            if size < 24:
                break
            off += (size + 7) & ~7
            continue
        if name in (b"\xff" * 16, b"\x00" * 16):
            break
        if size < 24:
            break
        body = data[off+24:off+size]
        info = {"guid": guid_str(name), "type": FFS_TYPES.get(ftype, f"0x{ftype:02X}"),
                "off": off, "size": size}
        if ftype in (0x07, 0x09, 0x0A, 0x06, 0x05, 0x04, 0x03):
            parse_sections(body, off + 24, info)
        elif ftype == 0x01:
            info["raw"] = body
        elif ftype == 0x0B:
            # nested FV image: body is sections; first is usually LZMA GUID-defined
            tmp = {}
            parse_sections(body, off + 24, tmp)
            if "lzma" in tmp:
                # decompressed content is itself sections or an FV; re-parse raw
                pass
            info["sections"] = tmp
        files.append(info)
        off += (size + 7) & ~7
    return files, fv_len

def walk_fv(data, fv_off, out_files, depth=0):
    files, fv_len = parse_fv(data, fv_off)
    for f in files:
        out_files.append(f)
        if f["type"] == "FIRMWARE_VOLUME_IMAGE":
            # decompress its LZMA section to get the inner FV bytes
            tmp = {}
            # re-parse sections of the body to find decompressed FV
            body = data[f["off"]+24:f["off"]+f["size"]]
            parse_sections(body, f["off"]+24, tmp)
            # the decompressed FV bytes are not retained by parse_sections; redo here
            secs = []
            off = 0
            while off + 4 <= len(body):
                size = int.from_bytes(body[off:off+3], "little")
                stype = body[off+3]
                if size == 0:
                    break
                hdr = 8 if size == 0xFFFFFF else 4
                if size == 0xFFFFFF:
                    size = int.from_bytes(body[off+4:off+8], "little")
                if stype == 0x02 and body[off+4:off+20] in (LZMA_GUID, GZIP_GUID):
                    doff = int.from_bytes(body[off+20:off+22], "little")
                    dec, _kind = guid_decompress(body[off+4:off+20], body[off+doff:off+size])
                    inner = dec.find(b"_FVH")
                    if inner != -1:
                        walk_fv(dec, inner - 0x28, out_files, depth + 1)
                off += (size + 3) & ~3
    return out_files

def main():
    img = sys.argv[1]
    outdir = sys.argv[2] if len(sys.argv) > 2 else None
    data = open(img, "rb").read()
    offs = []
    i = data.find(b"_FVH")
    while i != -1:
        offs.append(i - 0x28)
        i = data.find(b"_FVH", i + 1)
    print(f"{img}: {len(data)} bytes, FVs at {[hex(o) for o in offs]}")
    all_files = []
    for fv_off in offs:
        try:
            walk_fv(data, fv_off, all_files)
        except AssertionError as e:
            print(f"  FV at {fv_off:#x}: {e}")
    print(f"  total {len(all_files)} FFS files (incl. nested)")
    for f in all_files:
        extra = []
        if "pe32" in f:
            extra.append(f"PE32 {len(f['pe32'])}B")
        if "depex" in f:
            extra.append(f"DEPEX {len(f['depex'])}B")
        if f.get("compressed"):
            extra.append(f["compressed"])
        if f.get("decompress_error"):
            extra.append(f"DECOMP-ERR {f['decompress_error'][:60]}")
        print(f"    {f['guid']} {f['type']:10s} {f['size']:>8}B  {' '.join(extra)}")
    if outdir:
        os.makedirs(outdir, exist_ok=True)
        n = 0
        for f in all_files:
            if "pe32" in f:
                open(os.path.join(outdir, f["guid"] + ".efi"), "wb").write(f["pe32"])
                n += 1
            if "depex" in f:
                open(os.path.join(outdir, f["guid"] + ".depex"), "wb").write(f["depex"])
            if "te" in f:
                open(os.path.join(outdir, f["guid"] + ".te"), "wb").write(f["te"])
            if "raw" in f and isinstance(f["raw"], list):
                for i, r in enumerate(f["raw"]):
                    open(os.path.join(outdir, f["guid"] + f".raw{i}"), "wb").write(r)
        print(f"  extracted {n} PE32 images to {outdir}")

if __name__ == "__main__":
    main()
