#!/usr/bin/env bash
# build-user-data.sh — build the iOS userdata image, optionally split it
# into 1 GB parts and/or upload the parts to Gofile.
#
# iPhone 13 (iPhone14,5) / iOS 27.0.1 (24A446), arm64e. Ubuntu only
# (22.04 / 24.04) — no macOS / Windows / Docker support.
#
# Run from the ios-chenfeng repo root:
#   ./build-user-data.sh
#
# It asks two questions first:
#   Upload to Gofile? (y/n)
#   Split into 1 GB parts? (y/n)
#
# Gofile needs the API token in .env (copy env.example to .env and fill
# it in). .env is gitignored and never committed. If you ask for an
# upload without splitting, splitting is enabled automatically, because
# Gofile rejects single files over ~1 GB.
#
# What it does:
#   1. Finds the build workspace (workspace-files/ inside the repo,
#      from setup.sh) and checks the IPSW.
#   2. Installs the repo-carried iOS 27 profile into the framework
#      checkout (chenfeng/profiles/os/ios-27.0.1-24A446/).
#   3. Builds the SHNGROOT userdata image with
#      chenfeng/tools/build-shngroot.py (skipped if the image already
#      exists and hashes correctly). The iOS 27 OS/SystemOS images
#      ship AEA-encrypted and the framework decrypts AEA only via
#      macOS /usr/bin/aea, so the builder decrypts with the blacktop
#      `ipsw` tool (pure Go, Linux; pinned release downloaded into
#      workspace toolchain/bin/ and sha256-verified if not present),
#      one window at a time, deleting intermediates as it goes.
#      Set KEEP_USERDATA_INTERMEDIATES=1 to keep the .aea/.dmg files.
#   4. Verifies the image (size + sha256, SHNGROOT manifest, APFS
#      volume identities of both windows).
#   5. Splits into 1 GB parts if asked.
#   6. Uploads the parts (or the whole image) to Gofile if asked.
#
# It does NOT touch the boot image, and it does NOT flash anything.
# Flashing userdata is a separate, explicit decision (see README).
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
REPO_DIR="$SCRIPT_DIR"
PARENT_DIR="$(dirname "$REPO_DIR")"

# Ubuntu only (22.04 / 24.04). There is no macOS / Windows / Docker
# path any more — the Docker helpers (docker-env.sh, Dockerfile) are
# unused by this script. If the host is not Ubuntu, abort.
if [ -f /etc/os-release ]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  case " ${ID:-} ${ID_LIKE:-} " in
    *" ubuntu "*|*" zorin "*) ;;
    *)
      printf '%s\n' "build-user-data.sh: this script targets Ubuntu, detected ID=${ID:-unknown} — aborting (no macOS / Windows / Docker support)" >&2
      exit 1
      ;;
  esac
fi

# iPhone 13 (iPhone14,5), iOS 27.0.1 (24A446). Verified against
# https://api.ipsw.me/v4/device/iPhone14,5 (2026-12-10).
IPSW_NAME="iPhone14,5_27.0.1_24A446_Restore.ipsw"
IPSW_SHA="85c9b4a022e41d8d3d1e39e351cb6ccfabee80d1ed5f836eb9b7462d5127438c"
# Expected userdata image for this IPSW, measured from the first
# staged build (BUILD-ATTEMPT.md 6.175): OS window 9072 MiB +
# SystemOS window 5734 MiB + 1 MiB manifest head = 14807 MiB.
# The image is deterministic for a given IPSW (windows are the
# decrypted DMGs byte for byte), so a rebuild must match this hash.
EXPECTED_IMG_SIZE="15526264832"
EXPECTED_IMG_SHA="735b3d5dcf7d609536b7be08dbdf08a0ac3d3f1d80fa8ddba2185387d69c973b"
# blacktop/ipsw release used for AEA decryption on Linux (pure Go).
# Pinned + sha256-verified; bump only with the checksums.txt values.
IPSW_TOOL_VERSION="3.1.761"
IPSW_TOOL_SHA_X86_64="be7d6e57a1efa3916da6be36789ead95a10cf576ed5a49b997d830a0608dbf85"
IPSW_TOOL_SHA_ARM64="5e41ba5e489cd3f6b7eb37eb06a17ca92c08125f5ff3acab359406fb6f20935b"
PART_BYTES=1000000000

FAILURES=0
say()  { printf '%s\n' "$*"; }
ok()   { printf '[ok] %s\n' "$*"; }
warn() { printf '[warn] %s\n' "$*"; }
err()  { printf '[FAIL] %s\n' "$*" >&2; FAILURES=$((FAILURES+1)); }

ask_yn() {
  # $1 = prompt, $2 = default ('y' or 'n', default 'n'); prints 1 for yes, 0 for no
  # The prompt goes to stderr so it stays visible (and out of the
  # captured result) when this is called inside $(...).
  # An empty answer (just Enter) takes the default.
  local ans="" default="${2:-n}"
  if [ "$default" = "y" ]; then
    printf '%s (Y/n): ' "$1" >&2
  else
    printf '%s (y/N): ' "$1" >&2
  fi
  IFS= read -r ans || ans=""
  if [ -z "$ans" ]; then
    ans="$default"
  fi
  case "$ans" in
    y|Y|yes|YES) printf '1\n' ;;
    *) printf '0\n' ;;
  esac
}

# upload one file to Gofile; prints "downloadPage|folderUUID" on success.
# The folder UUID comes from the response's parentFolder field (a UUID).
# NOTE: the field is parentFolder, not parentFolderId — the old code read
# parentFolderId (which Gofile does not return), fell back to the share
# code from the download page, and each part then landed in its own new
# folder. The share code is not a folder UUID and must never be used as
# folderId. If the folder cannot be determined, fail loudly instead of
# scattering the parts across folders.
gofile_upload() {
  local file="$1" folder_id="$2" resp page parent
  if [ -n "$folder_id" ]; then
    resp="$(curl -sS -H "Authorization: Bearer $GOFILE_API_TOKEN" \
      -F "folderId=$folder_id" -F "file=@$file" \
      "https://upload.gofile.io/uploadfile")"
  else
    resp="$(curl -sS -H "Authorization: Bearer $GOFILE_API_TOKEN" \
      -F "file=@$file" \
      "https://upload.gofile.io/uploadfile")"
  fi
  page="$(printf '%s' "$resp" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('data',{}).get('downloadPage',''))" 2>/dev/null)"
  parent="$(printf '%s' "$resp" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('data',{}).get('parentFolder','') or d.get('data',{}).get('parentFolderId',''))" 2>/dev/null)"
  if [ -z "$page" ]; then
    printf 'upload failed for %s: %s\n' "$file" "$resp" >&2
    return 1
  fi
  if [ -z "$parent" ]; then
    printf 'upload succeeded for %s but the response has no parent folder — cannot place the remaining parts in the same folder: %s\n' "$file" "$resp" >&2
    return 1
  fi
  printf '%s|%s\n' "$page" "$parent"
}

say "ios-chenfeng — build userdata"
say ""

# ---------- questions first ----------
# Asked BEFORE the build starts, so the (long) build never finishes and
# then waits on a question. Gofile upload defaults to yes (just Enter).
DO_UPLOAD="$(ask_yn "Upload to Gofile?" "y")"
DO_SPLIT="$(ask_yn "Split into 1 GB parts?")"
if [ "$DO_UPLOAD" = 1 ] && [ "$DO_SPLIT" = 0 ]; then
  say "note: Gofile rejects single files over ~1 GB, so splitting is enabled (the image is several GB and cannot be uploaded whole)."
  DO_SPLIT=1
fi
say ""

# ---------- load .env (Gofile token) ----------
if [ -f "$REPO_DIR/.env" ]; then
  set -a
  # shellcheck disable=SC1091
  . "$REPO_DIR/.env"
  set +a
fi
if [ "$DO_UPLOAD" = 1 ] && [ -z "${GOFILE_API_TOKEN:-}" ]; then
  err "upload requested but GOFILE_API_TOKEN is not set — copy env.example to .env and put your Gofile API token in it, then re-run"
  exit 1
fi

# ---------- find the workspace / framework ----------
FRAMEWORK_DIR=""
WORKSPACE=""
if [ -x "$REPO_DIR/workspace-files/unixnu/unixnu" ]; then
  WORKSPACE="$REPO_DIR/workspace-files"
  FRAMEWORK_DIR="$WORKSPACE/unixnu"
elif [ -x "$PARENT_DIR/peridot-chenfeng/unixnu/unixnu" ]; then
  WORKSPACE="$PARENT_DIR/peridot-chenfeng"
  FRAMEWORK_DIR="$WORKSPACE/unixnu"
elif [ -x "$REPO_DIR/unixnu/unixnu/unixnu" ]; then
  WORKSPACE="$REPO_DIR/unixnu"
  FRAMEWORK_DIR="$WORKSPACE/unixnu"
fi
if [ -z "$FRAMEWORK_DIR" ]; then
  err "framework not found — run ./setup.sh first (it creates the workspace-files/ folder)"
  exit 1
fi
ok "workspace: $WORKSPACE"
ok "framework: $FRAMEWORK_DIR"

IPSW_PATH="$WORKSPACE/ipsw/$IPSW_NAME"
if [ ! -f "$IPSW_PATH" ]; then
  err "IPSW not found at $IPSW_PATH — run ./setup.sh (it checks/downloads it) or place it there"
  exit 1
fi
if [ "$(sha256sum "$IPSW_PATH" | awk '{print $1}')" != "$IPSW_SHA" ]; then
  err "IPSW hash mismatch at $IPSW_PATH — re-download it (see setup.sh) and re-run"
  exit 1
fi
ok "IPSW present and hash-verified"

# ---------- build userdata ----------
# The unixnu CLI needs Python 3.11+ (tomllib). On Ubuntu 22.04 the system
# python3 is 3.10 and has no tomllib — setup.sh installs python3.11 for
# this. Use it here too instead of the ./unixnu shebang's python3, or the
# build dies with "No module named 'tomllib'".
PYTHON="python3"
if ! python3 -c "import tomllib" 2>/dev/null; then
  if command -v python3.11 >/dev/null 2>&1 && python3.11 -c "import tomllib" 2>/dev/null; then
    PYTHON="python3.11"
  else
    err "python3.11 (with tomllib) is required — run ./setup.sh first, it installs it"
    exit 1
  fi
fi
IMG="$FRAMEWORK_DIR/out/chenfeng/ios-27.0.1-24A446/chenfeng/userdata/userdata-root.img"
NEED_BUILD=1
if [ -f "$IMG" ] && [ -n "$EXPECTED_IMG_SIZE" ] && [ -n "$EXPECTED_IMG_SHA" ]; then
  if [ "$(stat -c%s "$IMG" 2>/dev/null || echo 0)" = "$EXPECTED_IMG_SIZE" ] && \
     [ "$(sha256sum "$IMG" | awk '{print $1}')" = "$EXPECTED_IMG_SHA" ]; then
    ok "userdata image already exists and is valid — skipping the build"
    NEED_BUILD=0
  else
    warn "existing userdata image does not match the known good build — rebuilding"
  fi
fi
# Install the repo-carried iOS 27 profile into the framework checkout
# (setup.sh does this too; doing it here keeps this script working on
# a workspace set up before the profile was carried in the repo).
PROFILE_SRC="$REPO_DIR/chenfeng/profiles/os/ios-27.0.1-24A446"
PROFILE_DST="$FRAMEWORK_DIR/profiles/os/ios-27.0.1-24A446"
if [ -d "$PROFILE_SRC" ]; then
  mkdir -p "$PROFILE_DST"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete "$PROFILE_SRC/" "$PROFILE_DST/"
  else
    cp -r "$PROFILE_SRC/." "$PROFILE_DST/"
  fi
  ok "iOS 27 profile installed ($PROFILE_DST)"
else
  warn "repo profile missing at $PROFILE_SRC — framework profile (if any) left as is"
fi

# The blacktop ipsw tool decrypts the AEA-encrypted OS/SystemOS
# images on Linux (pure Go; the framework's own AEA path needs macOS
# /usr/bin/aea). Use a workspace copy if present, else one on PATH,
# else download the pinned release and verify its sha256.
ensure_ipsw_tool() {
  local candidate="$WORKSPACE/toolchain/bin/ipsw"
  if [ -x "$candidate" ]; then
    printf '%s\n' "$candidate"
    return 0
  fi
  if command -v ipsw >/dev/null 2>&1; then
    command -v ipsw
    return 0
  fi
  local arch tarball sha url tmpdir
  case "$(uname -m)" in
    x86_64) arch="x86_64"; sha="$IPSW_TOOL_SHA_X86_64" ;;
    aarch64|arm64) arch="arm64"; sha="$IPSW_TOOL_SHA_ARM64" ;;
    *) err "no ipsw tool build for architecture $(uname -m) — install blacktop/ipsw yourself and re-run"; return 1 ;;
  esac
  tarball="ipsw_${IPSW_TOOL_VERSION}_linux_${arch}.tar.gz"
  url="https://github.com/blacktop/ipsw/releases/download/v${IPSW_TOOL_VERSION}/${tarball}"
  tmpdir="$WORKSPACE/tmp/ipsw-tool"
  mkdir -p "$tmpdir" "$WORKSPACE/toolchain/bin"
  say "downloading ipsw tool v$IPSW_TOOL_VERSION ($arch) for AEA decryption..." >&2
  if ! curl -fsSL -o "$tmpdir/$tarball" "$url"; then
    err "could not download $url — check network and re-run"
    return 1
  fi
  if [ "$(sha256sum "$tmpdir/$tarball" | awk '{print $1}')" != "$sha" ]; then
    err "ipsw tool tarball hash mismatch — refusing to use it"
    return 1
  fi
  if ! tar -xzf "$tmpdir/$tarball" -C "$tmpdir" ipsw; then
    err "could not extract the ipsw tool tarball"
    return 1
  fi
  install -m 755 "$tmpdir/ipsw" "$candidate"
  rm -rf "$tmpdir"
  printf '%s\n' "$candidate"
}

if [ "$NEED_BUILD" = 1 ]; then
  say "building userdata (this takes a while)..."
  IPSW_TOOL="$(ensure_ipsw_tool)" || exit 1
  ok "ipsw tool: $IPSW_TOOL"
  KEEP_FLAG=""
  if [ "${KEEP_USERDATA_INTERMEDIATES:-0}" = 1 ]; then
    KEEP_FLAG="--keep-intermediates"
  fi
  # Staged SHNGROOT builder: extract AEA -> decrypt (ipsw tool) ->
  # copy window into the image -> delete intermediates, one window
  # at a time. Layout/manifest match the framework userdata.py v1.
  if $PYTHON "$REPO_DIR/chenfeng/tools/build-shngroot.py" \
      --ipsw "$IPSW_PATH" \
      --output "$IMG" \
      --cache-dir "$FRAMEWORK_DIR/out/ipsw/24A446" \
      --ipsw-tool "$IPSW_TOOL" \
      --report "$(dirname "$IMG")/userdata-root.json" \
      $KEEP_FLAG; then
    ok "userdata build finished"
  else
    err "userdata build failed — check the output above"
    exit 1
  fi
fi

# ---------- verify ----------
if [ ! -f "$IMG" ]; then
  err "userdata image not found at $IMG after the build"
  exit 1
fi
size="$(stat -c%s "$IMG")"
sha="$(sha256sum "$IMG" | awk '{print $1}')"
say "image: $IMG"
say "size:  $size bytes"
say "sha256: $sha"
if [ -z "$EXPECTED_IMG_SIZE" ] || [ -z "$EXPECTED_IMG_SHA" ]; then
  say "no known-good size/sha recorded yet for this IPSW (see TODO above) — after verifying this image boots, record its size and sha256 as EXPECTED_IMG_SIZE / EXPECTED_IMG_SHA"
elif [ "$size" != "$EXPECTED_IMG_SIZE" ] || [ "$sha" != "$EXPECTED_IMG_SHA" ]; then
  warn "image differs from the known good build (size $EXPECTED_IMG_SIZE, sha $EXPECTED_IMG_SHA) — it may still be fine if the IPSW differs, but double-check before flashing"
else
  ok "image matches the known good build"
fi
say "verifying SHNGROOT manifest..."
if $PYTHON "$REPO_DIR/chenfeng/tools/add-dyld-window.py" verify "$IMG"; then
  ok "SHNGROOT manifest verified"
else
  err "SHNGROOT manifest verification failed"
  exit 1
fi
say "APFS volume identities:"
if $PYTHON "$REPO_DIR/chenfeng/tools/apfs-volume-info.py" "$IMG"; then
  ok "APFS windows verified"
else
  err "APFS window verification failed"
  exit 1
fi

# ---------- split ----------
PARTS_DIR="$(dirname "$IMG")/parts"
PARTS=()
if [ "$DO_SPLIT" = 1 ]; then
  mkdir -p "$PARTS_DIR"
  say "splitting into 1 GB parts in $PARTS_DIR ..."
  if split -b "$PART_BYTES" -d -a 2 "$IMG" "$PARTS_DIR/userdata-root.img.part-"; then
    for p in "$PARTS_DIR"/userdata-root.img.part-*; do
      PARTS+=("$p")
    done
    ok "split into ${#PARTS[@]} parts"
    for p in "${PARTS[@]}"; do
      say "  $p ($(stat -c%s "$p") bytes)"
    done
  else
    err "split failed"
    exit 1
  fi
fi

# ---------- upload ----------
DOWNLOAD_PAGE=""
if [ "$DO_UPLOAD" = 1 ]; then
  say "uploading to Gofile..."
  if [ "${#PARTS[@]}" -gt 0 ]; then
    # all parts go into ONE folder: the first upload (no folderId)
    # creates a new folder at the account root; every later part is
    # uploaded into that same folder (its UUID, from the first reply),
    # so the whole set shares one download page.
    folder=""
    for p in "${PARTS[@]}"; do
      say "  uploading $(basename "$p") ..."
      out="$(gofile_upload "$p" "$folder")" || { err "upload failed for $p"; exit 1; }
      DOWNLOAD_PAGE="${out%%|*}"
      folder="${out##*|}"
      ok "  uploaded $(basename "$p")"
    done
    say "  all ${#PARTS[@]} parts are in one folder: $DOWNLOAD_PAGE"
  else
    out="$(gofile_upload "$IMG" "")" || { err "upload failed for the image"; exit 1; }
    DOWNLOAD_PAGE="${out%%|*}"
    ok "uploaded: $DOWNLOAD_PAGE"
  fi
fi

# ---------- summary ----------
say ""
say "---- userdata summary ----"
say "image:  $IMG"
say "size:   $size bytes"
say "sha256: $sha"
if [ "${#PARTS[@]}" -gt 0 ]; then
  say "parts:  ${#PARTS[@]} files in $PARTS_DIR"
fi
if [ -n "$DOWNLOAD_PAGE" ]; then
  say "gofile: $DOWNLOAD_PAGE"
fi
if [ "$FAILURES" -gt 0 ]; then
  say "finished with failures — see the [FAIL] lines above."
  exit 1
fi
say "done. This script does not flash anything — flashing userdata is a separate, explicit decision (see README)."
exit 0
