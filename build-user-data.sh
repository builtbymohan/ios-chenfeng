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
#   2. Runs ./unixnu build userdata in the framework dir (skipped if
#      the image already exists and hashes correctly).
#   3. Verifies the image (size + sha256).
#   4. Splits into 1 GB parts if asked.
#   5. Uploads the parts (or the whole image) to Gofile if asked.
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
  if [ "${ID:-}" != "ubuntu" ]; then
    printf '%s\n' "build-user-data.sh: this script targets Ubuntu, detected ID=${ID:-unknown} — aborting (no macOS / Windows / Docker support)" >&2
    exit 1
  fi
fi

# iPhone 13 (iPhone14,5), iOS 27.0.1 (24A446). Verified against
# https://api.ipsw.me/v4/device/iPhone14,5 (2026-12-10).
IPSW_NAME="iPhone14,5_27.0.1_24A446_Restore.ipsw"
IPSW_SHA="85c9b4a022e41d8d3d1e39e351cb6ccfabee80d1ed5f836eb9b7462d5127438c"
# TODO(iOS 27): the known-good userdata image for the iPhone 13 IPSW
# is not built yet, so there is no expected size/hash to check against.
# Leave these EMPTY until the first userdata build is verified — do not
# hardcode a guessed hash. While empty, the script reports the built
# image's size/sha and asks you to record them here after verifying
# the image boots. (The old iPad values were 9382658048 /
# fd43ee7035ce185ce4215ac93fdc006fd784a54b3b7442e21457c226cbe03093.)
EXPECTED_IMG_SIZE=""
EXPECTED_IMG_SHA=""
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
if [ "$NEED_BUILD" = 1 ]; then
  say "building userdata (this takes a while)..."
  # UNIXNU_TOOLCHAIN points at the workspace toolchain so the unixnu
  # lzfse() lookup finds $WORKSPACE/toolchain/bin/lzfse (setup.sh does
  # the same for its kernel/ipsw steps). Without it the build dies with
  # "lzfse not found on PATH" after extracting the DMGs — lzfse is only
  # on PATH by luck on some machines, never rely on that.
  if (cd "$FRAMEWORK_DIR" && UNIXNU_TOOLCHAIN="$WORKSPACE/toolchain" $PYTHON ./unixnu build userdata --ipsw "$IPSW_PATH"); then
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
