#!/usr/bin/env python3
"""Build the iPhone 13 SHNGROOT userdata image from the IPSW, staged.

Layout (identical to the framework's scripts/unixnu/userdata.py v1,
which the ShengUfs probe-55 driver reads):

    0x000000  manifest block (4096 bytes), zero padding to 1 MiB
    0x100000  window "OS"        decrypted OS disk image, 1 MiB aligned
    ....      window "SystemOS"  decrypted Cryptex1,SystemOS image

Manifest (little endian): "SHNGROOT", u32 version=1, u32 count,
u64 image_bytes, then count 128-byte entries
{char name[32], u64 offset, u64 size, u32 block_size=512,
u32 flags=1, u8 sha256[32], 40 reserved}, and at byte 4064 the
SHA-256 of bytes 0..4063.

Why a staged builder instead of only `unixnu build userdata`:
the iOS 27 OS/SystemOS images ship AEA-encrypted, and the framework
decrypts AEA only through macOS /usr/bin/aea (ipsw.py decrypt_aea
raises on Linux). The blacktop `ipsw` tool decrypts AEA1 in pure Go
on Linux (FCS key fetched from the URL in the archive header), so
this builder decrypts with it. It also stages one window at a time
(extract AEA -> decrypt -> copy into the image -> delete the
intermediates), so peak disk use is roughly the image plus one
window instead of AEA + DMG + image for both windows at once.
Pass --keep-intermediates to keep the .aea/.dmg files in the cache.

On iOS 27 both decrypted images are raw APFS containers (NXSB at
block 0), not UDIF/GPT disk images like the iPadOS 17 OS image, so
the window bytes are the decrypted DMG bytes unchanged. The builder
asserts the decrypted size matches the BuildManifest size
(OSDiskImageSize / Cryptex1,SystemOSSize, in MiB) and the NXSB
signature before copying a window in.

Nothing is flashed or uploaded. The report JSON records the image
size/SHA-256 and each window's offset/size/SHA-256.
"""

import argparse
import functools
import hashlib
import json
import plistlib
import struct
import subprocess
import sys
import zipfile
from pathlib import Path

print = functools.partial(print, flush=True)  # long build: stream progress

MIB = 1 << 20
CHUNK = 8 * MIB
WINDOWS = [
    # (window name, BuildManifest component, BuildManifest Info size key in MiB)
    ("OS", "OS", "OSDiskImageSize"),
    ("SystemOS", "Cryptex1,SystemOS", "Cryptex1,SystemOSSize"),
]


def sha256_file(path):
    digest = hashlib.sha256()
    with open(path, "rb") as handle:
        while chunk := handle.read(CHUNK):
            digest.update(chunk)
    return digest.hexdigest()


def align_up(value, alignment=MIB):
    return (value + alignment - 1) // alignment * alignment


def build_identity(ipsw):
    manifest = plistlib.loads(ipsw.read("BuildManifest.plist"))
    for identity in manifest["BuildIdentities"]:
        info = identity["Info"]
        if info.get("DeviceClass") == "d17ap" and info.get("RestoreBehavior") == "Erase":
            return manifest, identity
    raise SystemExit("no Erase build identity for d17ap in this IPSW")


def extract_member(ipsw, member, dest):
    """Extract one IPSW member to dest (skipped when already complete)."""
    size = ipsw.getinfo(member).file_size
    if dest.is_file() and dest.stat().st_size == size:
        print(f"  {dest.name}: already extracted ({size} bytes)")
        return sha256_file(dest)
    partial = Path(str(dest) + ".partial")
    digest = hashlib.sha256()
    done = 0
    print(f"  extracting {member} ({size} bytes)...")
    with ipsw.open(member) as source, open(partial, "wb") as target:
        while chunk := source.read(CHUNK):
            target.write(chunk)
            digest.update(chunk)
            done += len(chunk)
    if done != size:
        partial.unlink(missing_ok=True)
        raise SystemExit(f"short extraction of {member}: {done} != {size}")
    partial.rename(dest)
    return digest.hexdigest()


def decrypt_aea(ipsw_tool, aea_path, cache_dir):
    """Decrypt an AEA archive with the blacktop ipsw tool (pure Go)."""
    plain = cache_dir / aea_path.name.removesuffix(".aea")
    if plain.is_file() and plain.stat().st_size > 0:
        # A leftover partial from a failed run must not be trusted:
        # the caller checks the exact expected size and signature.
        return plain
    print(f"  decrypting {aea_path.name} with {ipsw_tool} (pure Go AEA)...")
    result = subprocess.run(
        [str(ipsw_tool), "fw", "aea", str(aea_path), "-o", str(cache_dir)],
        capture_output=True, text=True,
    )
    if result.returncode != 0 or not plain.is_file():
        raise SystemExit(
            f"AEA decrypt of {aea_path.name} failed:\n{result.stdout}\n{result.stderr}"
        )
    return plain


def copy_window(source_path, image, offset, size):
    """Copy a window into the image, skipping all-zero MiB chunks so
    the image stays sparse where the container has free space.
    Returns the window SHA-256 (over the full window bytes)."""
    digest = hashlib.sha256()
    done = 0
    with open(source_path, "rb") as source:
        while done < size:
            chunk = source.read(min(MIB, size - done))
            if not chunk:
                raise SystemExit(f"short read from {source_path} at {done}")
            digest.update(chunk)
            if any(chunk):
                image.seek(offset + done)
                image.write(chunk)
            done += len(chunk)
    return digest.hexdigest()


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--ipsw", required=True, help="iPhone14,5 27.0.1 IPSW path")
    parser.add_argument("--output", required=True, help="userdata-root.img to write")
    parser.add_argument("--cache-dir", required=True,
                        help="directory for extracted/decrypted DMGs (framework out/ipsw/<build>)")
    parser.add_argument("--ipsw-tool", required=True, help="blacktop ipsw binary (AEA decrypt)")
    parser.add_argument("--keep-intermediates", action="store_true",
                        help="keep .aea/.dmg intermediates in the cache dir")
    parser.add_argument("--report", help="report JSON path (default: <output>.json beside it)")
    args = parser.parse_args(argv)

    ipsw_path = Path(args.ipsw)
    output = Path(args.output)
    cache_dir = Path(args.cache_dir)
    cache_dir.mkdir(parents=True, exist_ok=True)
    output.parent.mkdir(parents=True, exist_ok=True)

    with zipfile.ZipFile(ipsw_path) as ipsw:
        manifest, identity = build_identity(ipsw)
        print(f"IPSW {manifest['ProductVersion']} ({manifest['ProductBuildVersion']}) "
              f"for {', '.join(manifest['SupportedProductTypes'])}")
        plan = []
        cursor = MIB
        for name, component, size_key in WINDOWS:
            member = identity["Manifest"][component]["Info"]["Path"]
            size = int(identity["Info"][size_key]) * MIB
            plan.append({"name": name, "component": component, "member": member,
                         "offset": cursor, "size": size})
            cursor += align_up(size)
        total = cursor
        for window in plan:
            print(f"  window {window['name']}: {window['member']} "
                  f"offset={window['offset']:#x} size={window['size']}")
        print(f"  image_bytes={total} ({total / 2**30:.2f} GiB)")

        entries = []
        with open(output, "wb") as image:
            image.truncate(total)
            for window in plan:
                member = window["member"]
                plain_name = Path(member).name.removesuffix(".aea")
                plain = cache_dir / plain_name
                if plain.is_file() and plain.stat().st_size == window["size"]:
                    print(f"window {window['name']}: reusing decrypted {plain_name}")
                else:
                    if plain.is_file():
                        print(f"window {window['name']}: removing incomplete {plain_name} "
                              f"({plain.stat().st_size} != {window['size']})")
                        plain.unlink()
                    if member.endswith(".aea"):
                        aea_path = cache_dir / Path(member).name
                        aea_sha = extract_member(ipsw, member, aea_path)
                        print(f"  {aea_path.name} sha256={aea_sha}")
                        plain = decrypt_aea(args.ipsw_tool, aea_path, cache_dir)
                        if not args.keep_intermediates:
                            aea_path.unlink()
                            print(f"  deleted intermediate {aea_path.name}")
                    else:
                        extract_member(ipsw, member, plain)
                if plain.stat().st_size != window["size"]:
                    raise SystemExit(
                        f"{plain}: decrypted size {plain.stat().st_size} != "
                        f"BuildManifest size {window['size']}")
                with open(plain, "rb") as handle:
                    head = handle.read(4096)
                if head[0x20:0x24] != b"NXSB":
                    raise SystemExit(
                        f"{plain}: no NXSB at +0x20 — not a raw APFS container; "
                        "the iOS 27 layout assumption is wrong, stopping")
                print(f"window {window['name']}: copying {plain_name} into image...")
                digest = copy_window(plain, image, window["offset"], window["size"])
                print(f"  {window['name']} sha256={digest}")
                entries.append({**window, "sha256": digest})
                if not args.keep_intermediates:
                    plain.unlink()
                    print(f"  deleted intermediate {plain_name}")
            header = bytearray(4096)
            header[0:8] = b"SHNGROOT"
            struct.pack_into("<IIQ", header, 8, 1, len(entries), total)
            for index, entry in enumerate(entries):
                struct.pack_into(
                    "<32sQQII32s40s", header, 24 + 128 * index,
                    entry["name"].encode("ascii"), entry["offset"], entry["size"],
                    512, 1, bytes.fromhex(entry["sha256"]), bytes(40),
                )
            header[4064:4096] = hashlib.sha256(bytes(header[:4064])).digest()
            image.seek(0)
            image.write(header)
            image.flush()

    report = {
        "image": str(output),
        "image_bytes": total,
        "image_sha256": sha256_file(output),
        "manifest_sha256": hashlib.sha256(bytes(header)).hexdigest(),
        "windows": [
            {"name": e["name"], "component": e["component"], "member": e["member"],
             "offset": e["offset"], "size": e["size"], "sha256": e["sha256"]}
            for e in entries
        ],
        "source_ipsw": str(ipsw_path),
        "hardware_tested": False,
    }
    report_path = Path(args.report) if args.report else Path(str(output) + ".json")
    report_path.write_text(json.dumps(report, indent=2) + "\n")
    print(f"image: {output}")
    print(f"size:  {total} bytes")
    print(f"sha256: {report['image_sha256']}")
    print(f"report: {report_path}")
    print("nothing flashed or uploaded; flashing userdata is a separate explicit decision")
    return 0


if __name__ == "__main__":
    sys.exit(main())
