#!/usr/bin/env python3
"""chenfeng build74 regression check (BUILD-ATTEMPT.md 6.242).

Build73 fixed pid 1 EBADF on dyld_shared_cache_arm64e (open returned err=0),
and reached AMFI code-signature registration in fcntl(F_ADDFILESIGS_RETURN):
  AMFI: '...dyld_shared_cache_arm64e': unsuitable CT policy 0 for this
  platform/device, rejecting signature.
  check_signature[pid: 1]: error = 1
  dyld cache '(null)' not loaded: code signature registration for shared cache failed

Root cause: board.toml still pinned the stale iPadOS 17.7.11 trust cache hash
and build-boot-image.sh invoked `./unixnu payload` without `--trust-cache`,
leaving payload.json trust_cache_sha256=null and XNU logging
`no external trust caches found (segment length is zero)`.

Asserts:
(1) board.toml pins the iOS 27.0.1 (24A446) 4-module bundle SHA-256 and drops
    the stale iPadOS pin; chenfeng-build equals BUILD_NUMBER.
(2) build-boot-image.sh passes `--trust-cache` to `./unixnu payload`.
(3) chenfeng-trust.bundle passes DarwinBoot ValidTrustCaches() invariants with
    modules [3757, 130, 34, 372] and contains 24A446 dyld + launchd cdhashes.
(4) payload.json and payload.img carry kernel.macho.trustcache matching the pin
    and an ADT TrustCache entry.

FAILS on build73 (stale/null trust cache), PASSES on build74.
"""

from __future__ import annotations

import hashlib
import importlib.util
import json
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
TOOLS = pathlib.Path(__file__).resolve().parent
OUT_ROOT = ROOT / "workspace-files/unixnu/out"
DEFAULT_BUNDLE = OUT_ROOT / "ipsw/24A446/chenfeng-trust.bundle"
DEFAULT_PAYLOAD_DIR = OUT_ROOT / "chenfeng/ios-27.0.1-24A446/chenfeng/payload"

STALE_IPADOS_TC_SHA256 = "32462f52946f5f53953c1fa0a679241eddb1226c9ecdfd318f9bea24836d860d"
EXPECTED_TC_SHA256 = "898594b109aaf040a65803787ba4c892c14b481e7dadf1877d2f9d70e7d43f6a"
EXPECTED_COUNTS = [3757, 130, 34, 372]
KNOWN_CDHASHES = {
    "usr/lib/dyld": bytes.fromhex("aa7847c769647402eab56e9a03ea4a746918a2ca"),
    "sbin/launchd": bytes.fromhex("3d2ccf3da81ca5ac44d8f073b9bcb81147ecf8e2"),
}


def _load_builder():
    spec = importlib.util.spec_from_file_location("build_ios_trustcache", TOOLS / "build-ios-trustcache.py")
    mod = importlib.util.module_from_spec(spec)
    assert spec.loader is not None
    spec.loader.exec_module(mod)
    return mod


def main() -> None:
    payload_dir = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_PAYLOAD_DIR
    bundle_path = pathlib.Path(sys.argv[2]) if len(sys.argv) > 2 else DEFAULT_BUNDLE

    board = (ROOT / "chenfeng/board.toml").read_text()
    build = (ROOT / "chenfeng/BUILD_NUMBER").read_text().strip()
    assert STALE_IPADOS_TC_SHA256 not in board, "stale iPadOS trust cache pin still present in board.toml"
    assert EXPECTED_TC_SHA256 in board, "iOS 27.0.1 trust cache pin missing from board.toml"
    assert f"chenfeng-build={build}" in board, f"chenfeng-build != {build} in board.toml"

    build_sh = (ROOT / "build-boot-image.sh").read_text()
    assert "./unixnu payload --trust-cache" in build_sh, "build-boot-image.sh does not pass --trust-cache"

    builder = _load_builder()
    bundle = bundle_path.read_bytes()
    assert hashlib.sha256(bundle).hexdigest() == EXPECTED_TC_SHA256, "bundle sha256 mismatch"
    mods = builder.validate_bundle(bundle)
    assert [m["entries"] for m in mods] == EXPECTED_COUNTS, f"unexpected module counts: {mods}"

    mod0 = bundle[mods[0]["offset"] : mods[0]["offset"] + mods[0]["bytes"]]
    cdhashes0 = {mod0[24 + i * 24 : 24 + i * 24 + 20] for i in range(mods[0]["entries"])}
    for label, digest in KNOWN_CDHASHES.items():
        assert digest in cdhashes0, f"missing {label} cdhash in StaticTrustCache"

    payload_json = json.loads((payload_dir / "payload.json").read_text())
    assert payload_json.get("trust_cache_sha256") == EXPECTED_TC_SHA256, (
        f"payload.json trust_cache_sha256={payload_json.get('trust_cache_sha256')!r} != {EXPECTED_TC_SHA256}"
    )
    assert f"chenfeng-build={build}" in payload_json.get("kernel_args", ""), (
        f"payload.json missing chenfeng-build={build}"
    )

    payload_img = payload_dir / "payload.img"
    with tempfile.TemporaryDirectory() as td:
        tc_out = pathlib.Path(td) / "kernel.macho.trustcache"
        adt_out = pathlib.Path(td) / "kernel.macho.adt"
        subprocess.run(
            ["mcopy", "-i", str(payload_img), "::/EFI/UniXNU/Payloads/kernel.macho.trustcache", str(tc_out)],
            check=True,
        )
        subprocess.run(
            ["mcopy", "-i", str(payload_img), "::/EFI/UniXNU/Payloads/kernel.macho.adt", str(adt_out)],
            check=True,
        )
        assert hashlib.sha256(tc_out.read_bytes()).hexdigest() == EXPECTED_TC_SHA256, (
            "payload.img kernel.macho.trustcache hash mismatch"
        )
        assert b"TrustCache" in adt_out.read_bytes(), "TrustCache node missing from payload ADT"

    print(f"check-ios-trustcache PASSED (build {build})")


if __name__ == "__main__":
    main()
