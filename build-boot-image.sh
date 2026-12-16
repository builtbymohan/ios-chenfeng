#!/usr/bin/env bash
# build-boot-image.sh — build, verify, assemble, optionally split and upload
# the chenfeng boot image to Gofile.
#
# iPhone 13 (iPhone14,5) / iOS 27.0.1 (24A446), arm64e. Ubuntu only
# (22.04 / 24.04) — no macOS / Windows / Docker support.
#
# Run from anywhere:
#   ./build-boot-image.sh [--chip-id 0x...] [--skip-firmware] [--skip-payload]
#
# Interactive prompts are shown for firmware/payload rebuilds, chip-ID source,
# Gofile upload, and optional 1 GB splitting. This script NEVER flashes or
# boots the phone; use `fastboot boot` manually after reviewing the image.
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
REPO_DIR="$SCRIPT_DIR"
PARENT_DIR="$(dirname "$REPO_DIR")"

SKIP_FIRMWARE=""
SKIP_PAYLOAD=""
CHIP_ID=""
BUILD_NUMBER=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    --skip-firmware) SKIP_FIRMWARE=1 ;;
    --skip-payload) SKIP_PAYLOAD=1 ;;
    --build-number)
      shift
      BUILD_NUMBER="${1:-}"
      [ -n "$BUILD_NUMBER" ] || { echo "build-boot-image.sh: --build-number needs a value" >&2; exit 2; }
      ;;
    --build-number=*) BUILD_NUMBER="${1#--build-number=}" ;;
    --chip-id)
      shift
      CHIP_ID="${1:-}"
      [ -n "$CHIP_ID" ] || { echo "build-boot-image.sh: --chip-id needs a value" >&2; exit 2; }
      ;;
    --chip-id=*) CHIP_ID="${1#--chip-id=}" ;;
    -h|--help)
      cat <<'HELP'
Usage: ./build-boot-image.sh [--chip-id 0x...] [--skip-firmware] [--skip-payload] [--build-number N]

Builds the chenfeng payload and/or Mu-Silicium firmware, verifies the
firmware with the latest matching checkNN.py, assembles boot.img.ramdiskNN,
and optionally splits/uploads it to Gofile.

The output is named boot.img.ramdiskNN-buildN, where NN is the check/splice
script version and N is the kernel build number from chenfeng/BUILD_NUMBER
(overridable with --build-number). Without flags, asks whether to rebuild
firmware and payload. It also asks whether to read the chip ID from
chenfeng/local.toml or enter it manually. No fastboot, flashing, or device
operations are performed.
HELP
      exit 0
      ;;
    *) echo "build-boot-image.sh: unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

# Ubuntu only (22.04 / 24.04). There is no macOS / Windows / Docker
# path any more — the Docker helpers (docker-env.sh, Dockerfile) are
# unused by this script. If the host is not Ubuntu, abort.
if [ -f /etc/os-release ]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  case " ${ID:-} ${ID_LIKE:-} " in
    *" ubuntu "*|*" zorin "*) ;;
    *)
      printf '%s\n' "build-boot-image.sh: this script targets Ubuntu, detected ID=${ID:-unknown} — aborting (no macOS / Windows / Docker support)" >&2
      exit 1
      ;;
  esac
fi

WORKSPACE="$REPO_DIR/workspace-files"
# Compatibility with the older sibling workspace used by early setup.sh versions.
if [ ! -d "$WORKSPACE/unixnu" ] && [ -d "$PARENT_DIR/peridot-chenfeng/unixnu" ]; then
  WORKSPACE="$PARENT_DIR/peridot-chenfeng"
fi
FRAMEWORK_DIR="$WORKSPACE/unixnu"
DEVICE_DIR="$WORKSPACE/chenfeng"
TOOLS_DIR="$REPO_DIR/chenfeng/tools"
FD_BUILD="$WORKSPACE/Mu-Silicium/Build/chenfengPkg/DEBUG_CLANGPDB/FV/SILICIUM_UEFI.fd"
PAYLOAD="$FRAMEWORK_DIR/out/chenfeng/ios-27.0.1-24A446/chenfeng/payload/payload.img"
PART_BYTES=1000000000

say()  { printf '%s\n' "$*"; }
ok()   { printf '[ok] %s\n' "$*"; }
warn() { printf '[warn] %s\n' "$*"; }
err()  { printf '[FAIL] %s\n' "$*" >&2; }
die()  { err "$*"; exit 1; }

# The prelinked iOS 27 payload outgrew the framework RamDiskDxe default:
# board.toml [payload] size_mib is 88, but a fresh UniXNU checkout still
# maps only 64 MiB (PAYLOAD_SIZE 0x4000000), so the payload load fails
# before the kernel starts ("'UniXNU (chenfeng)' returned: Load Error").
# This edit used to be a manual framework step and was missed on the VPS
# build11. Derive the size from board.toml and enforce it in the
# workspace framework source before every firmware build. Idempotent:
# a correct define is a no-op. Fail loudly if the board value, source
# file, or define shape is not what we expect — silently building
# firmware with the wrong mapping is exactly the bug being fixed.
ensure_ramdisk_payload_size() {
  local board="$REPO_DIR/chenfeng/board.toml"
  local src="$FRAMEWORK_DIR/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c"
  local size_mib expected_hex expected_value count current current_digits current_value
  if [ ! -f "$board" ]; then
    err "RamDiskDxe PAYLOAD_SIZE: board.toml not found: $board"
    return 1
  fi
  size_mib="$(awk '
    /^\[payload\][[:space:]]*$/ { in_payload = 1; next }
    /^\[/ { in_payload = 0 }
    in_payload && /^[[:space:]]*size_mib[[:space:]]*=/ {
      sub(/^[^=]*=[[:space:]]*/, "")
      sub(/[^0-9].*$/, "")
      print
      exit
    }
  ' "$board")"
  case "$size_mib" in
    ''|*[!0-9]*|0)
      err "RamDiskDxe PAYLOAD_SIZE: could not read a positive [payload] size_mib from $board"
      return 1
      ;;
  esac
  expected_value=$((size_mib * 1024 * 1024))
  expected_hex="$(printf '0x%x' "$expected_value")"
  if [ ! -f "$src" ]; then
    err "RamDiskDxe PAYLOAD_SIZE: framework source not found: $src (framework layout changed?)"
    return 1
  fi
  count="$(grep -Ec '^[[:space:]]*#define[[:space:]]+PAYLOAD_SIZE[[:space:]]+' "$src" || true)"
  if [ "$count" != 1 ]; then
    err "RamDiskDxe PAYLOAD_SIZE: expected exactly one PAYLOAD_SIZE define in $src, found $count (framework layout changed?)"
    return 1
  fi
  current="$(sed -nE 's/^[[:space:]]*#define[[:space:]]+PAYLOAD_SIZE[[:space:]]+([^[:space:]]+).*/\1/p' "$src")"
  current_digits="$(printf '%s' "$current" | sed -E 's/(ULL|UL|LL|L)$//')"
  case "$current_digits" in
    0[xX][0-9a-fA-F]*|[0-9]*)
      ;;
    *)
      err "RamDiskDxe PAYLOAD_SIZE: unrecognised define value '$current' in $src (framework layout changed?)"
      return 1
      ;;
  esac
  current_value=$((current_digits))
  if [ "$current_value" -eq "$expected_value" ]; then
    ok "RamDiskDxe PAYLOAD_SIZE $expected_hex (${size_mib} MiB, matches board.toml)"
    return 0
  fi
  # build72 (6.240): verify only -- no script edits workspace
  # sources while building. The value lives in tracked code:
  # unixnu/patches/chenfeng-f383c9f.patch (applied by setup.sh)
  # carries PAYLOAD_SIZE matching board.toml [payload] size_mib.
  err "RamDiskDxe PAYLOAD_SIZE is $current in $src, board.toml wants ${expected_hex}ULL (${size_mib} MiB) -- update unixnu/patches/chenfeng-f383c9f.patch in the repo and re-run ./setup.sh (build scripts no longer sed workspace sources)"
  return 1
}

ask_yn() {
  local prompt="$1" default="${2:-n}" ans=""
  if [ "$default" = y ]; then printf '%s [Y/n]: ' "$prompt" >&2; else printf '%s [y/N]: ' "$prompt" >&2; fi
  IFS= read -r ans || ans=""
  case "$ans" in
    y|Y|yes|YES) return 0 ;;
    n|N|no|NO) return 1 ;;
    *) [ "$default" = y ] ;;
  esac
}

ask_value() {
  local prompt="$1" value=""
  printf '%s' "$prompt" >&2
  IFS= read -r value || value=""
  printf '%s' "$value"
}

say "ios-chenfeng — build boot image"
say "repo:      $REPO_DIR"
say "workspace: $WORKSPACE"
say ""

[ -x "$FRAMEWORK_DIR/unixnu" ] || die "UniXNU framework not found at $FRAMEWORK_DIR — run ./setup.sh first"
[ -d "$WORKSPACE/Mu-Silicium" ] || die "Mu-Silicium checkout not found at $WORKSPACE/Mu-Silicium — run ./setup.sh first"
[ -d "$DEVICE_DIR" ] || die "chenfeng workspace not found at $DEVICE_DIR — run ./setup.sh first"
[ -d "$TOOLS_DIR" ] || die "repo tools directory not found at $TOOLS_DIR"

# Resolve latest matching checker/splicer pair. Each splice script pins its
# own previous image and SHA, so always use the same numbered pair.
LATEST=""
for check in "$TOOLS_DIR"/check[0-9]*.py; do
  [ -f "$check" ] || continue
  n="${check##*/check}"; n="${n%.py}"
  [[ "$n" =~ ^[0-9]+$ ]] || continue
  if [ -f "$TOOLS_DIR/splice$n.py" ]; then
    if [ -z "$LATEST" ] || [ "$n" -gt "$LATEST" ]; then LATEST="$n"; fi
  fi
done
[ -n "$LATEST" ] || die "no matching checkNN.py + spliceNN.py pair found in $TOOLS_DIR"
CHECK_SCRIPT="$TOOLS_DIR/check${LATEST}.py"
SPLICE_SCRIPT="$TOOLS_DIR/splice${LATEST}.py"
FD_NAMED="$DEVICE_DIR/tools/fd${LATEST}.bin"
FD_WORK="$DEVICE_DIR/tools/fd${LATEST}work"
# The output carries the kernel build number as a suffix so builds are
# told apart: boot.img.ramdiskNN-buildN. NN is the check/splice script
# version; N is the kernel build number from chenfeng/BUILD_NUMBER
# (overridable with --build-number). Bump chenfeng/BUILD_NUMBER when a
# new kernel build lands, so the filename matches the build log.
if [ -z "$BUILD_NUMBER" ] && [ -f "$REPO_DIR/chenfeng/BUILD_NUMBER" ]; then
  BUILD_NUMBER="$(tr -d '[:space:]' < "$REPO_DIR/chenfeng/BUILD_NUMBER")"
fi
if [ -n "$BUILD_NUMBER" ]; then
  OUTPUT_BASE="boot.img.ramdisk${LATEST}-build${BUILD_NUMBER}"
else
  OUTPUT_BASE="boot.img.ramdisk${LATEST}"
fi
OUTPUT="$FRAMEWORK_DIR/$OUTPUT_BASE"
ok "using build scripts: check${LATEST}.py + splice${LATEST}.py"
[ -n "$BUILD_NUMBER" ] && ok "kernel build number: $BUILD_NUMBER (output: $OUTPUT_BASE)"

# Ask about the Gofile upload FIRST, before the (long) payload/firmware
# build, so the build never finishes and then waits on a question.
# Upload defaults to yes (just Enter). The token is checked now, not
# after the build, so a missing token fails fast.
DO_UPLOAD=0
DO_SPLIT=0
if ask_yn "Upload boot image to Gofile?" y; then
  DO_UPLOAD=1
  if [ -f "$REPO_DIR/.env" ]; then
    set -a
    # shellcheck disable=SC1091
    . "$REPO_DIR/.env"
    set +a
  fi
  [ -n "${GOFILE_API_TOKEN:-}" ] || die "Gofile upload requested but GOFILE_API_TOKEN is not set — copy env.example to .env and add your API token"
  if ask_yn "Split boot image into 1 GB parts before upload?" n; then DO_SPLIT=1; fi
fi
say ""

# Ask about optional build steps unless the corresponding CLI flag was used.
if [ -z "$SKIP_FIRMWARE" ]; then
  if ask_yn "Skip firmware build and reuse existing chenfeng/tools/fd.bin?" n; then SKIP_FIRMWARE=1; else SKIP_FIRMWARE=0; fi
fi
if [ -z "$SKIP_PAYLOAD" ]; then
  if ask_yn "Skip payload build and reuse existing payload.img?" n; then SKIP_PAYLOAD=1; else SKIP_PAYLOAD=0; fi
fi
# The kernel is embedded in the payload, so it must be rebuilt BEFORE
# the payload when its sources or patches changed. Default is no — the
# kernel build takes minutes and is usually unnecessary.
REBUILD_KERNEL=0
if ask_yn "Rebuild kernel?" n; then REBUILD_KERNEL=1; fi

# Chip ID is needed only when building the payload. Prefer the workspace's
# private local.toml; never use the committed placeholder or another device's ID.
# The TOML read below needs Python 3.11+ (tomllib). On Ubuntu 22.04 the
# system python3 is 3.10 and has no tomllib, so a plain `python3` here
# fails and the script reports "unique_chip_id missing or unreadable"
# even though the file is fine. setup.sh installs python3.11 for this;
# use it when python3 lacks tomllib (same pattern as setup.sh).
PYTHON="python3"
if ! python3 -c "import tomllib" 2>/dev/null; then
  if command -v python3.11 >/dev/null 2>&1 && python3.11 -c "import tomllib" 2>/dev/null; then
    PYTHON="python3.11"
  fi
fi
if [ "$SKIP_PAYLOAD" = 0 ] && [ -z "$CHIP_ID" ]; then
  if ask_yn "Read this device's chip ID from workspace-files/chenfeng/local.toml?" y; then
    CHIP_ID="$($PYTHON - "$DEVICE_DIR/local.toml" <<'PY'
import sys
try:
    import tomllib
    with open(sys.argv[1], "rb") as f:
        data = tomllib.load(f)
    # unique_chip_id lives under [build], not at the top level — a
    # top-level .get() returns "" even when the file is correct.
    # Fall back to top level for older layouts.
    value = data.get("build", {}).get("unique_chip_id", "") or data.get("unique_chip_id", "")
    print(value if isinstance(value, str) else "")
except Exception:
    print("")
PY
)"
    [ -n "$CHIP_ID" ] || die "unique_chip_id missing or unreadable in $DEVICE_DIR/local.toml — choose manual input or set it in local.toml"
  else
    CHIP_ID="$(ask_value "Enter this device's chip ID (e.g. 0x1234abcd): ")"
    [ -n "$CHIP_ID" ] || die "no chip ID supplied"
  fi
fi

# Resync the workspace chenfeng/ from the repo before building. The
# kernel, payload and firmware builds all read board.toml, patches and
# the device tree from the workspace copy, and `git pull` only updates
# the repo — without this sync a rebuild silently reuses stale sources
# (2026-12-10: a kernel rebuild produced the identical probe12 kernel
# because workspace board.toml still said probe=12 after the repo had
# moved to probe=14). local.toml (real chip ID) and .cache/ (device
# firmware cache) are workspace-only and must never be overwritten.
say "syncing workspace chenfeng/ from repo..."
if command -v rsync >/dev/null 2>&1; then
  rsync -a --delete --exclude local.toml --exclude .cache "$REPO_DIR/chenfeng/" "$DEVICE_DIR/" || die "failed to sync workspace chenfeng/ from repo"
else
  die "rsync not found — run ./setup.sh first (it installs rsync) or install rsync"
fi
ok "workspace chenfeng/ synced (profile: $(grep -o 'os_profile = "[^"]*"' "$DEVICE_DIR/board.toml" | head -1))"

# The payload ADT is built from the FRAMEWORK checkout's OS profile copy
# ($FRAMEWORK_DIR/profiles/os/<os_profile>/profile.toml), which setup.sh
# installs from this repo once. Nothing re-synced it afterwards, so a
# repo profile edit silently never reached the ADT (2026-12-14, 6.203:
# build34 added /chosen/kernel-ctrr-to-be-enabled to the repo profile
# but the payload was built from the stale framework copy and panicked
# identically to build33). Sync the repo profile into the framework
# before every build, and fail loudly if either side is missing.
OS_PROFILE_NAME="$(sed -nE 's/^[[:space:]]*os_profile[[:space:]]*=[[:space:]]*"([^"]+)".*/\1/p' "$DEVICE_DIR/board.toml" | head -1)"
[ -n "$OS_PROFILE_NAME" ] || die "could not read os_profile from $DEVICE_DIR/board.toml"
PROFILE_SRC="$REPO_DIR/chenfeng/profiles/os/$OS_PROFILE_NAME"
PROFILE_DST="$FRAMEWORK_DIR/profiles/os/$OS_PROFILE_NAME"
[ -f "$PROFILE_SRC/profile.toml" ] || die "repo OS profile not found: $PROFILE_SRC/profile.toml"
mkdir -p "$PROFILE_DST" || die "could not create framework profile dir $PROFILE_DST"
rsync -a "$PROFILE_SRC/" "$PROFILE_DST/" || die "failed to sync OS profile $OS_PROFILE_NAME into framework checkout"
ok "OS profile $OS_PROFILE_NAME synced into framework checkout"

if [ "$REBUILD_KERNEL" = 1 ]; then
  IPSW_NAME="iPhone14,5_27.0.1_24A446_Restore.ipsw"
  IPSW_PATH="$WORKSPACE/ipsw/$IPSW_NAME"
  [ -f "$IPSW_PATH" ] || die "kernel rebuild needs the IPSW at $IPSW_PATH — run ./setup.sh (it checks/downloads it) or place it there"
  [ -x "$WORKSPACE/toolchain/llvm/bin/clang" ] || die "kernel rebuild needs the toolchain (workspace-files/toolchain/llvm/bin/clang) — run ./setup.sh first"
  if [ "$SKIP_PAYLOAD" = 1 ]; then
    warn "kernel will be rebuilt but the payload is skipped, so the new kernel will NOT be in the boot image"
  fi
  # Regenerate .config from the synced defconfig+fragments: the kernel
  # step reads the cached out/.../.config, so a defconfig edit (e.g.
  # CONFIG_XNU_NATIVE_AES=y, 6.216) would silently not take effect.
  say "regenerating kernel config (defconfig)..."
  (cd "$FRAMEWORK_DIR" && TERM=dumb NO_COLOR=1 $PYTHON ./unixnu defconfig chenfeng_defconfig -D ../UniXNU-chenfeng) || die "defconfig failed"
  say "building kernel (this takes a few minutes)..."
  if (cd "$FRAMEWORK_DIR" && TMPDIR="$WORKSPACE/tmp" UNIXNU_TOOLCHAIN="$WORKSPACE/toolchain" $PYTHON ./unixnu kernel --ipsw "$IPSW_PATH"); then
    KERNEL_OUT="$FRAMEWORK_DIR/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"
    [ -f "$KERNEL_OUT" ] || die "kernel build finished but kernel.macho is missing"
    ok "kernel built ($KERNEL_OUT)"
  else
    die "kernel build failed — check the output above"
  fi
fi

if [ "$SKIP_PAYLOAD" = 0 ]; then
  [[ "$CHIP_ID" != "0x1A2B3C4D5E6F7788" ]] || die "chenfeng/local.toml contains the repository placeholder chip ID; enter your own device's ID"
  IPSW_PATH="$WORKSPACE/ipsw/iPhone14,5_27.0.1_24A446_Restore.ipsw"
  TRUST_BUNDLE="$FRAMEWORK_DIR/out/ipsw/24A446/chenfeng-trust.bundle"
  if [ -f "$IPSW_PATH" ] || [ ! -s "$TRUST_BUNDLE" ]; then
    say "building iOS 27.0.1 trust cache bundle..."
    $PYTHON "$TOOLS_DIR/build-ios-trustcache.py" --ipsw "$IPSW_PATH" --output "$TRUST_BUNDLE" || die "trust cache bundle build failed"
    ok "trust cache bundle verified: $TRUST_BUNDLE"
  else
    ok "reusing existing trust cache bundle: $TRUST_BUNDLE"
  fi
  say "building UniXNU payload..."
  if (cd "$FRAMEWORK_DIR" && UNIXNU_UNIQUE_CHIP_ID="$CHIP_ID" $PYTHON ./unixnu payload --trust-cache "$TRUST_BUNDLE"); then
    [ -s "$PAYLOAD" ] || die "payload command completed but payload.img is missing: $PAYLOAD"
    ok "payload built: $PAYLOAD"
  else
    die "payload build failed — check the output above"
  fi
else
  [ -s "$PAYLOAD" ] || die "--skip-payload requested but payload is missing: $PAYLOAD"
  warn "payload build skipped; using existing $PAYLOAD"
fi

# Build firmware or reuse the already-staged fd.bin.
if [ "$SKIP_FIRMWARE" = 0 ]; then
  LLVM18_BIN="/usr/lib/llvm-18/bin"
  [ -x "$LLVM18_BIN/clang" ] || die "llvm-18 clang not found at $LLVM18_BIN/clang — install llvm-18/clang-18/lld-18 or run ./setup.sh"
  ensure_ramdisk_payload_size || die "RamDiskDxe PAYLOAD_SIZE could not be verified against board.toml — firmware not built"
  say "building Mu-Silicium firmware..."
  if (cd "$FRAMEWORK_DIR" && PATH="$LLVM18_BIN:$PATH" $PYTHON ./unixnu firmware --uefi ../Mu-Silicium); then
    [ -s "$FD_BUILD" ] || die "firmware command completed but SILICIUM_UEFI.fd is missing: $FD_BUILD"
    mkdir -p "$DEVICE_DIR/tools"
    cp "$FD_BUILD" "$DEVICE_DIR/tools/fd.bin"
    ok "firmware built and copied to $DEVICE_DIR/tools/fd.bin"
  else
    die "firmware build failed — check the output above"
  fi
else
  if [ ! -s "$DEVICE_DIR/tools/fd.bin" ] && [ -s "$FD_BUILD" ]; then
    mkdir -p "$DEVICE_DIR/tools"
    cp "$FD_BUILD" "$DEVICE_DIR/tools/fd.bin"
    warn "firmware build skipped; staged $FD_BUILD as $DEVICE_DIR/tools/fd.bin"
  fi
  [ -s "$DEVICE_DIR/tools/fd.bin" ] || die "firmware build skipped but $DEVICE_DIR/tools/fd.bin is missing"
  warn "firmware build skipped; reusing existing fd.bin"
fi

# Keep the numbered FD immutable for this build's checker/splicer.
mkdir -p "$DEVICE_DIR/tools"
cp "$DEVICE_DIR/tools/fd.bin" "$FD_NAMED"
ok "firmware staged as $FD_NAMED"

say "verifying firmware with check${LATEST}.py..."
if (cd "$WORKSPACE" && python3 "$CHECK_SCRIPT" "chenfeng/tools/fd${LATEST}.bin" "chenfeng/tools/fd${LATEST}work"); then
  ok "firmware verification passed"
else
  die "check${LATEST}.py rejected the firmware — boot image was not assembled"
fi

say "assembling boot image with splice${LATEST}.py..."
if (cd "$FRAMEWORK_DIR" && python3 "$SPLICE_SCRIPT" "../chenfeng/tools/fd${LATEST}.bin" "$OUTPUT_BASE" "$PAYLOAD"); then
  [ -s "$OUTPUT" ] || die "splice${LATEST}.py completed but output is missing: $OUTPUT"
else
  die "splice${LATEST}.py failed — check the output above"
fi

SIZE="$(stat -c%s "$OUTPUT")"
SHA="$(sha256sum "$OUTPUT" | awk '{print $1}')"
say ""
say "---- boot image summary ----"
say "build:  ${BUILD_NUMBER:-$LATEST}"
say "image:  $OUTPUT"
say "size:   $SIZE bytes"
say "sha256: $SHA"

# Optional Gofile upload (asked at the start, before the build).
# Gofile rejects large single files, so enable splitting automatically
# if upload is requested for a >1 GB image.
DOWNLOAD_PAGE=""
if [ "$DO_UPLOAD" = 1 ]; then
  if [ "$DO_SPLIT" = 0 ] && [ "$SIZE" -gt "$PART_BYTES" ]; then
    warn "image exceeds 1 GB; enabling splitting because Gofile rejects large single files"
    DO_SPLIT=1
  fi

  gofile_upload() {
    local file="$1" folder_id="$2" resp page parent
    if [ -n "$folder_id" ]; then
      resp="$(curl -sS -H "Authorization: Bearer $GOFILE_API_TOKEN" -F "folderId=$folder_id" -F "file=@$file" "https://upload.gofile.io/uploadfile")"
    else
      resp="$(curl -sS -H "Authorization: Bearer $GOFILE_API_TOKEN" -F "file=@$file" "https://upload.gofile.io/uploadfile")"
    fi
    page="$(printf '%s' "$resp" | python3 -c 'import sys,json; d=json.load(sys.stdin); print(d.get("data",{}).get("downloadPage", ""))' 2>/dev/null || true)"
    parent="$(printf '%s' "$resp" | python3 -c 'import sys,json; d=json.load(sys.stdin); print(d.get("data",{}).get("parentFolder", "") or d.get("data",{}).get("parentFolderId", ""))' 2>/dev/null || true)"
    if [ -z "$page" ]; then
      printf 'Gofile upload failed for %s: %s\n' "$file" "$resp" >&2
      return 1
    fi
    if [ -z "$parent" ]; then
      printf 'Gofile upload succeeded but no parent folder UUID was returned: %s\n' "$resp" >&2
      return 1
    fi
    printf '%s|%s\n' "$page" "$parent"
  }

  UPLOAD_FILES=()
  if [ "$DO_SPLIT" = 1 ]; then
    PARTS_DIR="$(dirname "$OUTPUT")/boot-image-parts-${LATEST}"
    mkdir -p "$PARTS_DIR"
    rm -f "$PARTS_DIR"/${OUTPUT_BASE}.part-*
    say "splitting into 1 GB parts in $PARTS_DIR ..."
    split -b "$PART_BYTES" -d -a 2 "$OUTPUT" "$PARTS_DIR/${OUTPUT_BASE}.part-"
    for part in "$PARTS_DIR"/${OUTPUT_BASE}.part-*; do
      [ -f "$part" ] && UPLOAD_FILES+=("$part")
    done
    [ "${#UPLOAD_FILES[@]}" -gt 0 ] || die "split produced no parts"
    ok "split into ${#UPLOAD_FILES[@]} parts"
  else
    UPLOAD_FILES=("$OUTPUT")
  fi

  say "uploading to Gofile..."
  folder=""
  for file in "${UPLOAD_FILES[@]}"; do
    say "  uploading $(basename "$file") ..."
    out="$(gofile_upload "$file" "$folder")" || die "Gofile upload failed for $file"
    DOWNLOAD_PAGE="${out%%|*}"
    folder="${out##*|}"
    ok "  uploaded $(basename "$file")"
  done
  say "Gofile download page: $DOWNLOAD_PAGE"
fi

say ""
ok "boot image build completed"
say "RAM-only test (manual): fastboot boot $OUTPUT"
say "No fastboot command was run; nothing was flashed."
