#!/usr/bin/env python3
"""Deterministically build and validate the iOS 27.0.1 (24A446) TrustCache bundle.

Reads the Apple-signed IPSW manifest components for iPhone14,5 (d17ap, 24A446):
  0. StaticTrustCache           (IM4P 'trst', v2, 3757 entries) -> kTCTypeStatic
  1. Cryptex1,SystemTrustCache  (IM4P 'trcs', v2,  130 entries) -> kTCTypeEngineering
  2. Cryptex1,AppTrustCache     (IM4P 'trca', v2,   34 entries) -> kTCTypeEngineering
  3. RestoreTrustCache          (IM4P 'rtsc', v1,  372 entries -> v2) -> kTCTypeEngineering

Every entry's cdhash and metadata from Apple's modules is preserved; only the v1
RestoreTrustCache header/entry layout is zero-extended to v2 (matching
convert-restore-trust.py and XNU's TrustCacheEntry2_t layout).
"""

from __future__ import annotations

import argparse
import hashlib
import json
import plistlib
import struct
import zipfile
from pathlib import Path

BUILD_VERSION = "24A446"
DEVICE_CLASS = "d17ap"
RESTORE_BEHAVIOR = "Erase"
IPSW_FILENAME = "iPhone14,5_27.0.1_24A446_Restore.ipsw"
DEFAULT_BUNDLE_SHA256 = "898594b109aaf040a65803787ba4c892c14b481e7dadf1877d2f9d70e7d43f6a"

COMPONENTS = (
    ("StaticTrustCache", b"trst"),
    ("Cryptex1,SystemTrustCache", b"trcs"),
    ("Cryptex1,AppTrustCache", b"trca"),
    ("RestoreTrustCache", b"rtsc"),
)


def _der_read(data: bytes, pos: int) -> tuple[int, bytes, int]:
    """Read one ASN.1 DER TLV item starting at `pos`."""
    if pos + 2 > len(data):
        raise ValueError("Truncated DER element")
    tag = data[pos]
    length = data[pos + 1]
    pos += 2
    if length & 0x80:
        nbytes = length & 0x7F
        if not 1 <= nbytes <= 4 or pos + nbytes > len(data):
            raise ValueError("Invalid DER length encoding")
        length = int.from_bytes(data[pos : pos + nbytes], "big")
        pos += nbytes
    if pos + length > len(data):
        raise ValueError("DER element exceeds input length")
    return tag, data[pos : pos + length], pos + length


def unwrap_im4p(raw: bytes, expected_fourcc: bytes) -> bytes:
    """Validate and unwrap an IM4P DER container, returning its raw payload."""
    tag, seq, end = _der_read(raw, 0)
    if tag != 0x30 or end != len(raw):
        raise ValueError("Top-level object is not an exact DER SEQUENCE")
    fields: list[tuple[int, bytes]] = []
    cur = 0
    while cur < len(seq):
        kind, value, cur = _der_read(seq, cur)
        fields.append((kind, value))
    if [k for k, _ in fields[:4]] != [0x16, 0x16, 0x16, 0x04] or fields[0][1] != b"IM4P":
        raise ValueError("Unexpected IM4P field layout")
    if fields[1][1] != expected_fourcc:
        raise ValueError(f"Expected IM4P fourcc {expected_fourcc!r}, got {fields[1][1]!r}")
    return fields[3][1]


def convert_v1_to_v2(module: bytes) -> bytes:
    """Convert a v1 trust cache module (22B entries) to v2 (24B entries)."""
    version = struct.unpack_from("<I", module, 0)[0]
    if version != 1:
        raise ValueError(f"Expected v1 module, got v{version}")
    uuid = module[4:20]
    count = struct.unpack_from("<I", module, 20)[0]
    expected_len = 24 + count * 22
    if len(module) != expected_len:
        raise ValueError(f"v1 module length {len(module)} != {expected_len}")
    out = bytearray(struct.pack("<I16sI", 2, uuid, count))
    for i in range(count):
        entry = module[24 + i * 22 : 24 + (i + 1) * 22]
        out.extend(entry)
        out.extend(b"\x00\x00")
    return bytes(out)


def validate_v2_module(module: bytes, label: str = "module") -> int:
    """Verify a v2 TrustCache module satisfies DarwinBoot ValidTrustCaches()."""
    if len(module) < 24 or (len(module) % 4) != 0:
        raise ValueError(f"{label}: invalid module length {len(module)}")
    version, count = struct.unpack_from("<I16xI", module, 0)
    if version != 2:
        raise ValueError(f"{label}: expected v2 module, got v{version}")
    expected_len = 24 + count * 24
    if len(module) != expected_len:
        raise ValueError(f"{label}: byte length {len(module)} != {expected_len}")
    prev_cdhash: bytes | None = None
    for i in range(count):
        off = 24 + i * 24
        cdhash = module[off : off + 20]
        hash_type = module[off + 20]
        if not 1 <= hash_type <= 4:
            raise ValueError(f"{label}[{i}]: invalid hashType {hash_type}")
        if prev_cdhash is not None and prev_cdhash >= cdhash:
            raise ValueError(f"{label}[{i}]: cdhash is not strictly ascending")
        prev_cdhash = cdhash
    return count


def validate_bundle(bundle: bytes) -> list[dict[str, object]]:
    """Validate an assembled multi-module TrustCache bundle per DarwinBoot rules."""
    if len(bundle) < 8 or (len(bundle) % 4) != 0:
        raise ValueError(f"Invalid bundle length {len(bundle)}")
    mod_count = struct.unpack_from("<I", bundle, 0)[0]
    if not 1 <= mod_count <= 128:
        raise ValueError(f"Invalid module count {mod_count}")
    hdr_end = 4 * (1 + mod_count)
    if len(bundle) < hdr_end:
        raise ValueError("Truncated bundle offset table")
    offsets = list(struct.unpack_from(f"<{mod_count}I", bundle, 4))
    summary: list[dict[str, object]] = []
    for idx, start in enumerate(offsets):
        end = offsets[idx + 1] if idx + 1 < mod_count else len(bundle)
        if start < hdr_end or (start % 4) != 0 or end <= start or end > len(bundle):
            raise ValueError(f"Module {idx}: invalid slice [{start}, {end})")
        mod = bundle[start:end]
        entries = validate_v2_module(mod, label=f"module[{idx}]")
        summary.append(
            {
                "index": idx,
                "offset": start,
                "bytes": len(mod),
                "entries": entries,
                "uuid": mod[4:20].hex(),
            }
        )
    return summary


def build_bundle_from_ipsw(ipsw_path: Path) -> tuple[bytes, list[dict[str, object]]]:
    """Extract, verify, convert, and pack all 4 IPSW trust caches."""
    if not ipsw_path.is_file():
        raise FileNotFoundError(f"IPSW not found: {ipsw_path}")
    modules: list[bytes] = []
    meta: list[dict[str, object]] = []
    with zipfile.ZipFile(ipsw_path) as archive:
        manifest = plistlib.loads(archive.read("BuildManifest.plist"))
        if manifest.get("ProductBuildVersion") != BUILD_VERSION:
            raise ValueError(
                f"Expected IPSW build {BUILD_VERSION}, got {manifest.get('ProductBuildVersion')}"
            )
        identities = [
            ident
            for ident in manifest.get("BuildIdentities", [])
            if ident.get("Info", {}).get("DeviceClass") == DEVICE_CLASS
            and ident.get("Info", {}).get("RestoreBehavior") == RESTORE_BEHAVIOR
        ]
        if len(identities) != 1:
            raise ValueError(f"Expected 1 {DEVICE_CLASS}/{RESTORE_BEHAVIOR} identity, got {len(identities)}")
        manifest_map = identities[0]["Manifest"]
        for name, fourcc in COMPONENTS:
            entry = manifest_map[name]
            im4p_raw = archive.read(entry["Info"]["Path"])
            digest = entry.get("Digest")
            if digest is not None and hashlib.sha384(im4p_raw).digest() != digest:
                raise ValueError(f"{name}: SHA-384 digest mismatch vs BuildManifest.plist")
            payload = unwrap_im4p(im4p_raw, fourcc)
            src_ver = struct.unpack_from("<I", payload, 0)[0]
            if src_ver == 1:
                payload = convert_v1_to_v2(payload)
            entries = validate_v2_module(payload, label=name)
            modules.append(payload)
            meta.append({"component": name, "source_version": src_ver, "entries": entries, "bytes": len(payload)})

    hdr_size = 4 * (1 + len(modules))
    offsets: list[int] = []
    cursor = hdr_size
    for mod in modules:
        offsets.append(cursor)
        cursor += len(mod)
    bundle = struct.pack(f"<{1 + len(modules)}I", len(modules), *offsets) + b"".join(modules)
    validate_bundle(bundle)
    return bundle, meta


def main() -> None:
    repo = Path(__file__).resolve().parents[2]
    ws = repo / "workspace-files"
    default_ipsw = ws / "ipsw" / IPSW_FILENAME
    default_out = ws / "unixnu" / "out" / "ipsw" / BUILD_VERSION / "chenfeng-trust.bundle"

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ipsw", type=Path, default=default_ipsw)
    parser.add_argument("--output", type=Path, default=default_out)
    parser.add_argument("--json", type=Path, help="Optional metadata output path")
    parser.add_argument("--verify-sha256", default=DEFAULT_BUNDLE_SHA256)
    args = parser.parse_args()

    bundle, meta = build_bundle_from_ipsw(args.ipsw)
    digest = hashlib.sha256(bundle).hexdigest()
    if args.verify_sha256 and digest != args.verify_sha256:
        raise SystemExit(f"TrustCache bundle sha256 mismatch: got {digest}, expected {args.verify_sha256}")

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(bundle)
    if args.json:
        args.json.write_text(json.dumps({"sha256": digest, "bytes": len(bundle), "modules": meta}, indent=2) + "\n")
    print(f"wrote {args.output} ({len(bundle)} B, sha256={digest}, modules={[m['entries'] for m in meta]})")


if __name__ == "__main__":
    main()
