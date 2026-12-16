#!/usr/bin/env bash
# setup.sh — verify and fix the ios-chenfeng build workspace.
#
# iPhone 13 (iPhone14,5) / iOS 27.0.1 (24A446), arm64e. Ubuntu only
# (22.04 and 24.04) — no macOS / Windows / Docker support. The old
# iPadOS 17.7.11 / iPad7,1 work (builds 1–76) is on branch
# legacy/ipados-17.7.11.
#
# Run this from the ios-chenfeng repo root, after:
#   git init
#   git remote add origin https://github.com/builtbymohan/ios-chenfeng
#   git pull origin main
#   ./setup.sh [--skip-toolchain] [--skip-kernel] [--skip-firmware] [--builds-only] [--download-ipsw] [--chip-id 0x...] [--ipsw-url <link>]
#
# It works from any folder (Desktop, Downloads, /root, /tmp, ...): it finds
# the repo from its own location and creates the workspace as
# `workspace-files/` inside the repo (gitignored), matching README
# "Where to place what".
#
# Ubuntu 24.04 is the target, but 22.04 works too: the script installs
# the missing pieces itself — python3.11 (deadsnakes PPA, for tomllib),
# a newer CMake via pip (the toolchain needs 3.26+, 22.04 ships 3.22),
# and the LLVM apt repo (for llvm-18, which 22.04 does not carry).
#
# What it does (idempotent — safe to re-run):
#   1. Checks the host (Ubuntu, disk space, RAM) and installs the host
#      packages from the README prerequisites. It asks whether to
#      install fastboot/adb (only needed to connect the phone;
#      skip with --builds-only for a builds-only VPS).
#   2. Verifies the repo files this setup needs (patches, mu-silicium
#      files, chenfeng/, sm8635-common/).
#   3. Clones UniXNU @ f383c9f and Mu-Silicium @ 147965d7 into the
#      workspace, applies the chenfeng patches, installs the
#      repo-carried iOS 27 profile (chenfeng/profiles/os/) into the
#      UniXNU checkout, copies the device files in, and fixes the
#      UniXNU-chenfeng symlink. Re-running repairs drift (wrong
#      commit, unapplied patch, missing copy).
#   4. Checks the IPSW is present and hashes correctly. If it is
#      missing or bad, asks whether to download it — the default
#      link, or a custom link you paste — into the workspace ipsw/
#      folder. Pass --download-ipsw to fetch the default link without
#      asking, or --ipsw-url <link> for a custom link.
#   5. Asks for the phone's chip id and writes it into the workspace's
#      chenfeng/local.toml (the repo copy stays the placeholder, so the
#      real id never goes to GitHub). Pass it with --chip-id to skip
#      the prompt.
#   6. Builds the UniXNU toolchain if it is missing (slow, ~2 h;
#      skip with --skip-toolchain).
#   7. Runs the README section 3 steps (defconfig / fetch / status)
#      for the chenfeng board.
#   8. Builds the kernel (README section 4, ~3 min) when the IPSW
#      and toolchain are present; skip with --skip-kernel.
#   9. Builds the firmware (README section 6, ~4-6 min) when llvm-18
#      is available (it installs it first if apt has it); skip with
#      --skip-firmware. The built FD is copied to chenfeng/tools/fd.bin.
#
# It does NOT build a boot image. For the build, see README.md
# "How to build". The payload and boot-image assembly steps are
# done separately by you.
set -uo pipefail

# ---------- options ----------
SKIP_TOOLCHAIN=0
SKIP_KERNEL=0
SKIP_FIRMWARE=0
DOWNLOAD_IPSW=0
BUILDS_ONLY=0
CHIP_ID=""
IPSW_URL_OVERRIDE=""
while [ $# -gt 0 ]; do
  case "$1" in
    --skip-toolchain) SKIP_TOOLCHAIN=1 ;;
    --skip-kernel) SKIP_KERNEL=1 ;;
    --skip-firmware) SKIP_FIRMWARE=1 ;;
    --builds-only) BUILDS_ONLY=1 ;;
    --download-ipsw) DOWNLOAD_IPSW=1 ;;
    --chip-id)
      shift
      CHIP_ID="${1:-}"
      if [ -z "$CHIP_ID" ]; then echo "setup.sh: --chip-id needs a value" >&2; exit 2; fi
      ;;
    --chip-id=*)
      CHIP_ID="${1#--chip-id=}" ;;
    --ipsw-url)
      shift
      IPSW_URL_OVERRIDE="${1:-}"
      if [ -z "$IPSW_URL_OVERRIDE" ]; then echo "setup.sh: --ipsw-url needs a value" >&2; exit 2; fi
      ;;
    --ipsw-url=*)
      IPSW_URL_OVERRIDE="${1#--ipsw-url=}" ;;
    -h|--help)
      echo "Usage: ./setup.sh [--skip-toolchain] [--skip-kernel] [--skip-firmware] [--builds-only] [--download-ipsw] [--chip-id 0x...] [--ipsw-url <link>]"
      exit 0 ;;
    *)
      echo "setup.sh: unknown option: $1" >&2
      exit 2 ;;
  esac
  shift
done

# ---------- paths ----------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
REPO_DIR="$SCRIPT_DIR"
WORKSPACE="$REPO_DIR/workspace-files"

# Ubuntu only (22.04 / 24.04). There is no macOS / Windows / Docker
# path any more — the Docker helpers (docker-env.sh, Dockerfile) are
# unused by this script. If the host is not Ubuntu, the package checks
# below will warn; the build itself needs Ubuntu.
if [ -f /etc/os-release ]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  case " ${ID:-} ${ID_LIKE:-} " in
    *" ubuntu "*|*" zorin "*) ;;
    *)
      printf '%s\n' "setup.sh: this script targets Ubuntu, detected ID=${ID:-unknown} — aborting (no macOS / Windows / Docker support)" >&2
      exit 1
      ;;
  esac
fi

# ---------- pinned versions ----------
UNIXNU_URL="https://github.com/UniXNU/UniXNU.git"
UNIXNU_COMMIT="f383c9f"
MU_URL="https://github.com/Project-Silicium/Mu-Silicium.git"
MU_COMMIT="147965d7"
# iPhone 13 (iPhone14,5), iOS 27.0.1 (24A446). Verified against
# https://api.ipsw.me/v4/device/iPhone14,5 (2026-12-10): size
# 11,144,737,412 bytes, sha256 as below. The build is unsigned since
# 27.2.1, but signing does not matter here — the IPSW is a source to
# extract from, not something to restore.
IPSW_URL="https://updates.cdn-apple.com/2026FallFCS/90c4b7bf-5459-4bc4-9699-76de783e3f74/iPhone14,5_27.0.1_24A446_Restore.ipsw"
IPSW_SHA="85c9b4a022e41d8d3d1e39e351cb6ccfabee80d1ed5f836eb9b7462d5127438c"
IPSW_SIZE=11144737412
IPSW_NAME="iPhone14,5_27.0.1_24A446_Restore.ipsw"
PLACEHOLDER_CHIP="0x1A2B3C4D5E6F7788"

APT_PACKAGES="git patch flex bison bzip2 cpio rsync curl wget ca-certificates tcsh unifdef cmake clang lld mtools build-essential pkg-config ninja-build python3 python3-dev xz-utils libssl-dev zlib1g-dev libbsd-dev uuid-dev llvm-dev libclang-dev device-tree-compiler aria2 7zip"
# android-tools-adb / android-tools-fastboot are added below only if the
# user wants them (they are only needed to connect the phone).

FAILURES=0
WARNINGS=0
KERNEL_BUILT=0
FIRMWARE_BUILT=0

say()  { printf '%s\n' "$*"; }
ok()   { printf '[ok] %s\n' "$*"; }
warn() { printf '[warn] %s\n' "$*"; WARNINGS=$((WARNINGS+1)); }
err()  { printf '[FAIL] %s\n' "$*" >&2; FAILURES=$((FAILURES+1)); }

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
  local src="$WORKSPACE/unixnu/package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.c"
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

# run a command as root (directly if already root, else via sudo)
as_root() {
  if [ "$(id -u)" -eq 0 ]; then
    "$@"
  elif command -v sudo >/dev/null 2>&1; then
    sudo "$@"
  else
    err "need root/sudo to run: $*"
    return 1
  fi
}

# apt can hang forever on a blocked or very slow mirror (seen on a
# sandboxed VM where the proxy 403s archive.ubuntu.com). Cap every apt
# call at 5 minutes so setup fails fast with a clear error instead of
# stalling. timeout exits 124 on timeout, which the callers treat as
# failure.
APT_TIMEOUT=300
apt_get() {
  as_root timeout "$APT_TIMEOUT" apt-get "$@"
}

# sync a directory from the repo into the workspace (exact copy)
sync_dir() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete "$src/" "$dest/"
  else
    rm -rf "$dest"
    cp -r "$src" "$dest"
  fi
}

# overlay a repo directory onto a checkout (merge, never delete).
# Use this when the repo copy is only an addition to an existing tree —
# e.g. mu-silicium/*, which adds chenfeng files to a Mu-Silicium clone.
# sync_dir's --delete would wipe the clone's own files (it deleted
# Resources/Scripts/mkbootimg.py from a user's checkout, which broke
# the firmware step's "not a Mu-Silicium checkout" check).
sync_overlay() {
  local src="$1" dest="$2"
  mkdir -p "$dest"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a "$src/" "$dest/"
  else
    cp -r "$src/." "$dest/"
  fi
}

# sync chenfeng/ but preserve the workspace's local.toml (it holds the
# real chip id; the repo copy is only the placeholder template) and the
# workspace's .cache/ (the device firmware cache: the kernelcache
# symlink .cache/firmware/kernelcache.macho/kernelcache.release.ipad7.decompressed
# that audit-amfi-pmgr-contract.py needs for archive-12; the repo never
# carries .cache/, so --delete would wipe it on every re-run and the
# kernel link would fail on the missing libShengPlatformPower.a).
sync_chenfeng() {
  local dest="$WORKSPACE/chenfeng"
  mkdir -p "$dest"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete --exclude local.toml --exclude .cache "$REPO_DIR/chenfeng/" "$dest/"
  else
    local saved="$WORKSPACE/tmp/local.toml.keep"
    local saved_cache="$WORKSPACE/tmp/chenfeng-cache.keep"
    if [ -f "$dest/local.toml" ]; then
      cp "$dest/local.toml" "$saved"
    fi
    if [ -d "$dest/.cache" ]; then
      rm -rf "$saved_cache"
      cp -r "$dest/.cache" "$saved_cache"
    fi
    rm -rf "$dest"
    cp -r "$REPO_DIR/chenfeng" "$dest"
    if [ -f "$saved" ]; then
      cp "$saved" "$dest/local.toml"
      rm -f "$saved"
    fi
    if [ -d "$saved_cache" ]; then
      rm -rf "$dest/.cache"
      cp -r "$saved_cache" "$dest/.cache"
      rm -rf "$saved_cache"
    fi
  fi
  # first run: no live local.toml yet — seed it from the repo template
  if [ ! -f "$dest/local.toml" ]; then
    cp "$REPO_DIR/chenfeng/local.toml" "$dest/local.toml"
  fi
  return 0
}

# apply a patch once: skip if already applied, apply if clean, else fail
apply_patch_once() {
  local dir="$1" patch="$2" desc="$3"
  if [ ! -f "$patch" ]; then
    err "$desc: patch file missing: $patch"
    return 1
  fi
  if git -C "$dir" apply --check --reverse "$patch" >/dev/null 2>&1; then
    ok "$desc already applied, skipping"
    return 0
  fi
  if git -C "$dir" apply --check "$patch" >/dev/null 2>&1; then
    if git -C "$dir" apply "$patch"; then
      ok "$desc applied"
      return 0
    fi
    err "$desc: git apply failed"
    return 1
  fi
  err "$desc: patch does not apply cleanly and is not already applied (is the tree dirty? check git status in $dir)"
  return 1
}

# check out a pinned commit (detached HEAD is expected)
ensure_checkout() {
  local dir="$1" commit="$2" name="$3"
  local want cur
  want="$(git -C "$dir" rev-parse "$commit" 2>/dev/null || echo "")"
  cur="$(git -C "$dir" rev-parse HEAD 2>/dev/null || echo "")"
  if [ -n "$want" ] && [ "$cur" = "$want" ]; then
    ok "$name already at $commit"
    return 0
  fi
  if git -C "$dir" checkout "$commit" >/dev/null 2>&1; then
    ok "$name checked out at $commit"
    return 0
  fi
  err "$name: could not check out $commit"
  return 1
}

say "ios-chenfeng setup"
say "repo:      $REPO_DIR"
say "workspace: $WORKSPACE"
say ""

# ---------- 0. are we in the repo? ----------
for f in README.md chenfeng/board.toml chenfeng/local.toml \
         chenfeng/profiles/os/ios-27.0.1-24A446/profile.toml \
         unixnu/patches/chenfeng-f383c9f.patch \
         unixnu/patches/darwinboot-guard.patch \
         mu-silicium/patches/chenfeng-147965d7.patch; do
  if [ ! -f "$REPO_DIR/$f" ]; then
    err "repo file missing: $f — run this script from inside the ios-chenfeng repo after 'git pull origin main'"
  fi
done
for d in chenfeng mu-silicium sm8635-common unixnu; do
  if [ ! -d "$REPO_DIR/$d" ]; then
    err "repo folder missing: $d — run this script from inside the ios-chenfeng repo after 'git pull origin main'"
  fi
done
if [ "$FAILURES" -gt 0 ]; then
  say ""
  say "setup stopped: the repo looks incomplete. Pull it first, then re-run ./setup.sh."
  exit 1
fi
ok "repo files present"

# ---------- 1. host checks ----------
if [ -f /etc/os-release ]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  case " ${ID:-} ${ID_LIKE:-} " in
    *" ubuntu "*|*" zorin "*)
      ok "Ubuntu detected (${PRETTY_NAME:-$ID})"
      ;;
    *)
      warn "this script targets Ubuntu, detected ID=${ID:-unknown} — package install may fail"
      ;;
  esac
fi

if command -v df >/dev/null 2>&1; then
  free_gb="$(df -BG --output=avail "$REPO_DIR" 2>/dev/null | tail -1 | tr -dc '0-9')"
  if [ -n "${free_gb:-}" ] && [ "$free_gb" -lt 30 ]; then
    warn "only ${free_gb} GiB free under $REPO_DIR — the build wants ~150 GiB free"
  else
    ok "disk space OK (${free_gb:-?} GiB free)"
  fi
fi

MEM_GB=""
if command -v free >/dev/null 2>&1; then
  MEM_GB="$(free -g 2>/dev/null | awk '/^Mem:/ {print $2}')"
  if [ -n "${MEM_GB:-}" ] && [ "$MEM_GB" -lt 8 ]; then
    warn "only ${MEM_GB} GiB RAM — the README wants 8 GiB or more (the toolchain build will use fewer jobs)"
  else
    ok "RAM OK (${MEM_GB:-?} GiB)"
  fi
fi

# fastboot/adb are only needed to talk to the phone; a builds-only VPS
# does not need them. Ask once (default yes), or skip with --builds-only.
INSTALL_ANDROID_TOOLS=1
if [ "$BUILDS_ONLY" = 1 ]; then
  INSTALL_ANDROID_TOOLS=0
  say "builds-only: skipping fastboot and adb (--builds-only)"
elif [ -t 0 ]; then
  printf 'Install fastboot and adb? Only needed if this machine connects to the phone (for a builds-only VPS, say no) [Y/n]: '
  read -r _answer || _answer=""
  case "$_answer" in
    n|N|no|NO|No) INSTALL_ANDROID_TOOLS=0 ;;
  esac
fi
if [ "$INSTALL_ANDROID_TOOLS" = 1 ]; then
  if command -v adb >/dev/null 2>&1 && command -v fastboot >/dev/null 2>&1; then
    ok "adb and fastboot already installed"
  elif apt-cache show adb >/dev/null 2>&1 && apt-cache show fastboot >/dev/null 2>&1; then
    APT_PACKAGES="$APT_PACKAGES adb fastboot"
  else
    APT_PACKAGES="$APT_PACKAGES android-tools-adb android-tools-fastboot"
  fi
else
  say "skipping fastboot and adb (builds only)"
fi

# ---------- 1b. Ubuntu version compatibility ----------
# The build needs Python 3.11+ (tomllib), CMake 3.26+, and llvm-18.
# Ubuntu 24.04 has all three; Ubuntu 22.04 ships Python 3.10, CMake
# 3.22, and no llvm-18, so install the newer tools here instead of
# failing later with a confusing error. All checks below are by actual
# capability (not just the version number), so they no-op on 24.04.
PYTHON="python3"
if ! python3 -c "import tomllib" 2>/dev/null; then
  # system python3 is too old (3.10 on Ubuntu 22.04) — install 3.11
  # from the deadsnakes PPA and use it for every unixnu / toolchain
  # invocation below (via $PYTHON)
  say "system python3 has no tomllib (needs 3.11+) — installing python3.11..."
  if apt_get install -y software-properties-common && \
     as_root add-apt-repository -y ppa:deadsnakes/ppa && \
     apt_get update -qq && \
     apt_get install -y python3.11; then
    if python3.11 -c "import tomllib" 2>/dev/null; then
      PYTHON="python3.11"
      ok "python3.11 installed (used for the unixnu / toolchain steps)"
    else
      err "python3.11 installed but has no tomllib — cannot continue"
    fi
  else
    err "could not install python3.11 — the unixnu steps need Python 3.11+ (tomllib); upgrade to Ubuntu 24.04 or install python3.11 yourself"
  fi
else
  ok "python3 has tomllib ($(python3 --version 2>&1))"
fi

# CMake 3.26+ is needed by the toolchain's libdispatch step; Ubuntu
# 22.04 ships 3.22. Install a newer CMake via pip (lands in
# /usr/local/bin, ahead of /usr/bin in PATH) if the system one is old.
CMAKE_OK=0
if command -v cmake >/dev/null 2>&1; then
  _ver="$(cmake --version 2>/dev/null | head -1 | grep -oE '[0-9]+\.[0-9]+' | head -1)"
  _maj="${_ver%%.*}"; _min="${_ver##*.}"
  if [ -n "$_maj" ] && { [ "$_maj" -gt 3 ] || { [ "$_maj" -eq 3 ] && [ "$_min" -ge 26 ]; }; }; then
    CMAKE_OK=1
    ok "cmake $_ver OK (>= 3.26)"
  fi
fi
if [ "$CMAKE_OK" = 0 ]; then
  say "cmake is too old or missing — installing a newer CMake via pip..."
  if ! command -v pip3 >/dev/null 2>&1; then
    apt_get install -y python3-pip || warn "could not install python3-pip"
  fi
  if python3 -m pip install --upgrade cmake 2>/dev/null; then
    _ver="$(cmake --version 2>/dev/null | head -1 | grep -oE '[0-9]+\.[0-9]+' | head -1)"
    ok "cmake $_ver installed via pip"
  else
    warn "could not install a newer CMake via pip — the toolchain build may fail at the libdispatch step (needs CMake 3.26+); install CMake 3.26+ yourself"
  fi
fi

# llvm-18 is not in Ubuntu 22.04's repos — add the LLVM apt repository
# now, so the firmware step (section 12) can install it later.
if [ "${VERSION_ID:-}" = "22.04" ] && [ ! -f /etc/apt/sources.list.d/llvm.list ]; then
  say "adding the LLVM apt repository (for llvm-18 on Ubuntu 22.04)..."
  apt_get install -y gnupg wget >/dev/null 2>&1 || true
  if as_root sh -c 'wget -qO- https://apt.llvm.org/llvm-snapshot.gpg.key | gpg --dearmor -o /usr/share/keyrings/llvm-archive-keyring.gpg' 2>/dev/null; then
    echo "deb [signed-by=/usr/share/keyrings/llvm-archive-keyring.gpg] http://apt.llvm.org/jammy/ llvm-toolchain-jammy-18 main" | as_root tee /etc/apt/sources.list.d/llvm.list >/dev/null
    apt_get update -qq
    ok "LLVM apt repository added"
  else
    warn "could not add the LLVM apt repository — the firmware build may be skipped (llvm-18 is unavailable on Ubuntu 22.04 without it)"
  fi
fi

# ---------- 2. host packages ----------
say ""
say "checking host packages..."
missing=""
for pkg in $APT_PACKAGES; do
  if ! dpkg -s "$pkg" >/dev/null 2>&1; then
    missing="$missing $pkg"
  fi
done
if [ -n "$missing" ]; then
  say "installing missing packages:$missing"
  if apt_get update -qq && apt_get install -y --no-install-recommends $missing; then
    ok "host packages installed"
  else
    err "apt install failed — fix apt/network and re-run ./setup.sh"
  fi
else
  ok "all host packages installed"
fi

# ---------- 2b. unifdef 2.12 (kernel installhdrs fix) ----------
# The system unifdef on Ubuntu 22.04 fails to parse bsd/net/pfvar.h
# ("Parse failure"), which kills the kernel installhdrs step. unifdef
# 2.12 parses it cleanly, so build 2.12 from source and install it to
# /usr/local/bin (ahead of /usr/bin in PATH) so the kernel build uses
# a known-good unifdef. Fast (one C file); skipped if a working 2.12
# is already installed.
UNIFDEF_SRC_URL="https://dotat.at/prog/unifdef/unifdef-2.12.tar.gz"
UNIFDEF_TEST_HDR="$WORKSPACE/unixnu/out/feeds/xnu-b7545ced/bsd/net/pfvar.h"
unifdef_ok() {
  # unifdef exits 0 (no change) or 1 (changed) on success, 2 on parse
  # failure. Test it on pfvar.h if present, else just check it runs.
  if [ -f "$UNIFDEF_TEST_HDR" ]; then
    /usr/local/bin/unifdef -UKERNEL -UPRIVATE "$UNIFDEF_TEST_HDR" >/dev/null 2>&1
    rc=$?
    [ "$rc" = 0 ] || [ "$rc" = 1 ]
  else
    [ -x /usr/local/bin/unifdef ]
  fi
}
if unifdef_ok; then
  ok "unifdef 2.12 already installed and working"
else
  say "building unifdef 2.12 from source (system unifdef fails on pfvar.h)..."
  _udir="$WORKSPACE/tmp/unifdef-2.12"
  mkdir -p "$WORKSPACE/tmp"
  rm -rf "$_udir" "$WORKSPACE/tmp/unifdef-2.12.tar.gz"
  if (cd "$WORKSPACE/tmp" && curl -fsSL -o unifdef-2.12.tar.gz "$UNIFDEF_SRC_URL" && tar --no-same-owner -xzf unifdef-2.12.tar.gz) && \
     (cd "$_udir" && make >/dev/null 2>&1) && \
     as_root install -m 755 "$_udir/unifdef" /usr/local/bin/unifdef; then
    if unifdef_ok; then
      ok "unifdef 2.12 built and installed (/usr/local/bin/unifdef)"
    else
      err "unifdef 2.12 built but still fails the pfvar.h test — check the output and re-run ./setup.sh"
    fi
  else
    err "could not build unifdef 2.12 — check network and build tools, then re-run ./setup.sh"
  fi
fi

# ---------- 3. workspace layout ----------
say ""
# the workspace used to live as a sibling peridot-chenfeng/ next to the
# repo; if it is still there and the new in-repo folder is not, move it
# in (same filesystem, so this is a rename, not a copy) instead of
# re-cloning and re-downloading everything
OLD_WORKSPACE="$(dirname "$REPO_DIR")/peridot-chenfeng"
if [ -d "$OLD_WORKSPACE" ] && [ ! -d "$WORKSPACE" ]; then
  if mv "$OLD_WORKSPACE" "$WORKSPACE"; then
    ok "moved the old sibling workspace $OLD_WORKSPACE into $WORKSPACE"
  else
    err "could not move the old workspace $OLD_WORKSPACE into $WORKSPACE — move it yourself and re-run ./setup.sh"
  fi
fi
mkdir -p "$WORKSPACE/unixnu" "$WORKSPACE/ipsw" "$WORKSPACE/toolchain" "$WORKSPACE/tmp"
ok "workspace folders ready: $WORKSPACE"

# ---------- 4. UniXNU ----------
say ""
say "UniXNU @ $UNIXNU_COMMIT ..."
if [ -d "$WORKSPACE/unixnu/.git" ]; then
  ok "UniXNU already cloned"
  git -C "$WORKSPACE/unixnu" fetch --quiet origin 2>/dev/null || warn "could not fetch UniXNU (offline?) — continuing with the local clone"
else
  if git clone --quiet --recurse-submodules "$UNIXNU_URL" "$WORKSPACE/unixnu"; then
    ok "UniXNU cloned"
  else
    err "could not clone UniXNU — check network and re-run ./setup.sh"
  fi
fi
if [ -d "$WORKSPACE/unixnu/.git" ]; then
  ensure_checkout "$WORKSPACE/unixnu" "$UNIXNU_COMMIT" "UniXNU"
  # sync submodules to the pinned commit (fixes e.g. a modified Adreno740)
  if git -C "$WORKSPACE/unixnu" submodule update --init --recursive --quiet 2>/dev/null; then
    ok "UniXNU submodules in sync"
  else
    warn "UniXNU submodule update had a problem — check 'git -C $WORKSPACE/unixnu submodule status'"
  fi
  apply_patch_once "$WORKSPACE/unixnu" "$REPO_DIR/unixnu/patches/chenfeng-f383c9f.patch" "UniXNU chenfeng patch"
  apply_patch_once "$WORKSPACE/unixnu" "$REPO_DIR/unixnu/patches/zzz-boot-progress-xnu-12377.patch" "UniXNU zzz-boot-progress xnu-12377 patch (remove SHENG_PMGR hunk; see unixnu/FRAMEWORK-DEVIATIONS.md entry 2)"
  if [ -d "$WORKSPACE/unixnu/drivers/DarwinBoot" ]; then
    apply_patch_once "$WORKSPACE/unixnu/drivers/DarwinBoot" "$REPO_DIR/unixnu/patches/darwinboot-guard.patch" "DarwinBoot guard patch"
  else
    err "DarwinBoot submodule missing under $WORKSPACE/unixnu/drivers/DarwinBoot"
  fi
  # The ios-27.0.1-24A446 OS profile is carried in this repo
  # (chenfeng/profiles/os/), because the pinned UniXNU checkout does
  # not ship an iPhone14,5 profile. Install it into the framework
  # checkout so defconfig/fetch/kernel/userdata resolve
  # os_profile = "ios-27.0.1-24A446" on a fresh workspace. Exact sync:
  # the repo copy is the source of truth, drift in the checkout is
  # repaired on re-run.
  if sync_dir "$REPO_DIR/chenfeng/profiles/os/ios-27.0.1-24A446" \
              "$WORKSPACE/unixnu/profiles/os/ios-27.0.1-24A446"; then
    ok "iOS 27 profile installed (unixnu/profiles/os/ios-27.0.1-24A446)"
  else
    err "could not install the iOS 27 profile into the UniXNU checkout"
  fi
fi

# ---------- 5. Mu-Silicium ----------
say ""
say "Mu-Silicium @ $MU_COMMIT ..."
if [ -d "$WORKSPACE/Mu-Silicium/.git" ]; then
  ok "Mu-Silicium already cloned"
  git -C "$WORKSPACE/Mu-Silicium" fetch --quiet origin 2>/dev/null || warn "could not fetch Mu-Silicium (offline?) — continuing with the local clone"
else
  if git clone --quiet "$MU_URL" "$WORKSPACE/Mu-Silicium"; then
    ok "Mu-Silicium cloned"
  else
    err "could not clone Mu-Silicium — check network and re-run ./setup.sh"
  fi
fi
if [ -d "$WORKSPACE/Mu-Silicium/.git" ]; then
  ensure_checkout "$WORKSPACE/Mu-Silicium" "$MU_COMMIT" "Mu-Silicium"
  # A previous setup.sh used sync_dir (--delete) for the overlays below,
  # which wiped the clone's own files — notably Resources/Scripts/
  # mkbootimg.py, which the firmware step checks for. If that marker is
  # gone, the checkout is damaged: re-clone it fresh, then overlay.
  if [ ! -f "$WORKSPACE/Mu-Silicium/Resources/Scripts/mkbootimg.py" ]; then
    warn "Mu-Silicium checkout is damaged (Resources/Scripts/mkbootimg.py missing) — re-cloning it fresh"
    rm -rf "$WORKSPACE/Mu-Silicium"
    if git clone --quiet "$MU_URL" "$WORKSPACE/Mu-Silicium"; then
      ok "Mu-Silicium re-cloned"
      ensure_checkout "$WORKSPACE/Mu-Silicium" "$MU_COMMIT" "Mu-Silicium"
    else
      err "could not re-clone Mu-Silicium — check network and re-run ./setup.sh"
    fi
  fi
  # Silicium-ACPI (and Common/Mu, Common/Mu_OEM_Sample, openssl) are git
  # submodules of Mu-Silicium. The firmware step runs `git submodule
  # update --init` on them, and it fails with "already exists and is not
  # an empty directory" if those paths exist as plain directories — which
  # happens when a previous run's overlay created them before the
  # submodule was initialised. Remove any such plain directory first
  # (a real submodule checkout has a .git entry; the overlay re-applies
  # the chenfeng files afterwards), then initialise.
  for submod in Common/Mu Common/Mu_OEM_Sample Silicium-ACPI Silicon/Silicium/OpensslPkg/Library/OpensslLib/openssl; do
    if [ -d "$WORKSPACE/Mu-Silicium/$submod" ] && [ ! -e "$WORKSPACE/Mu-Silicium/$submod/.git" ]; then
      warn "removing plain directory $submod (not a git checkout) so the submodule can be initialised"
      rm -rf "$WORKSPACE/Mu-Silicium/$submod"
    fi
  done
  if (cd "$WORKSPACE/Mu-Silicium" && git submodule update --init --depth 1 -- Common/Mu Common/Mu_OEM_Sample Silicium-ACPI Silicon/Silicium/OpensslPkg/Library/OpensslLib/openssl); then
    ok "Mu-Silicium submodules initialised"
  else
    warn "Mu-Silicium submodule init had a problem — the firmware step will retry it; check 'git -C $WORKSPACE/Mu-Silicium submodule status'"
  fi
  for sub in Platforms Resources Silicium-ACPI Binaries; do
    if [ -d "$REPO_DIR/mu-silicium/$sub" ]; then
      if sync_overlay "$REPO_DIR/mu-silicium/$sub" "$WORKSPACE/Mu-Silicium/$sub"; then
        ok "mu-silicium/$sub overlaid into Mu-Silicium/"
      else
        err "could not copy mu-silicium/$sub"
      fi
    else
      err "repo file missing: mu-silicium/$sub"
    fi
  done
  apply_patch_once "$WORKSPACE/Mu-Silicium" "$REPO_DIR/mu-silicium/patches/chenfeng-147965d7.patch" "Mu-Silicium chenfeng patch"
fi

# ---------- 6. device files + symlink ----------
say ""
if sync_dir "$REPO_DIR/sm8635-common" "$WORKSPACE/UniXNU-sm8635-common"; then
  ok "sm8635-common synced to UniXNU-sm8635-common/"
else
  err "could not sync sm8635-common"
fi
if sync_chenfeng; then
  ok "chenfeng/ synced (local.toml preserved)"
else
  err "could not sync chenfeng/"
fi
if [ -e "$WORKSPACE/UniXNU-chenfeng" ] && [ ! -L "$WORKSPACE/UniXNU-chenfeng" ]; then
  warn "UniXNU-chenfeng exists as a real directory, replacing it with the symlink"
  rm -rf "$WORKSPACE/UniXNU-chenfeng"
fi
if ln -sfn chenfeng "$WORKSPACE/UniXNU-chenfeng"; then
  ok "symlink UniXNU-chenfeng -> chenfeng"
else
  err "could not create the UniXNU-chenfeng symlink"
fi

# ---------- 7. IPSW ----------
say ""
IPSW_PATH="$WORKSPACE/ipsw/$IPSW_NAME"
IPSW_OK=0
if [ -f "$IPSW_PATH" ]; then
  size="$(stat -c%s "$IPSW_PATH" 2>/dev/null || echo 0)"
  if [ "$size" = "$IPSW_SIZE" ]; then
    say "verifying IPSW sha256 (11.1 GB, takes a moment)..."
    if [ "$(sha256sum "$IPSW_PATH" | awk '{print $1}')" = "$IPSW_SHA" ]; then
      ok "IPSW present and hash-verified"
      IPSW_OK=1
    fi
  fi
fi
if [ "$IPSW_OK" = 0 ]; then
  # IPSW missing or bad — offer to download it (default link, or a
  # custom link the user pastes), into $WORKSPACE/ipsw/. Whatever the
  # link, the file is saved under the pinned name, so the kernel build
  # finds it and the hash check applies.
  _url=""
  if [ -n "${IPSW_URL_OVERRIDE:-}" ]; then
    _url="$IPSW_URL_OVERRIDE"
  elif [ "$DOWNLOAD_IPSW" = 1 ]; then
    _url="$IPSW_URL"
  elif [ -t 0 ]; then
    printf 'IPSW not found (or failed verification). Download it now? (11.1 GB) [Y/n]: '
    read -r _ans || _ans=""
    case "$_ans" in
      n|N|no|NO|No) _url="" ;;
      *)
        say "  default link:"
        say "  $IPSW_URL"
        printf 'Paste a custom link, or press Enter for the default: '
        read -r _custom || _custom=""
        if [ -n "$_custom" ]; then
          _url="$(echo "$_custom" | tr -d '[:space:]')"
        else
          _url="$IPSW_URL"
        fi
        ;;
    esac
  fi
  case "$_url" in
    ""|http://*|https://*) ;;
    *) err "not a URL: $_url — IPSW not downloaded"; _url="" ;;
  esac
  if [ -n "$_url" ]; then
    # a complete-but-wrong file would corrupt a resumed download — drop it
    if [ -f "$IPSW_PATH" ]; then
      _sz="$(stat -c%s "$IPSW_PATH" 2>/dev/null || echo 0)"
      if [ "$_sz" -ge "$IPSW_SIZE" ]; then
        say "removing the bad IPSW ($IPSW_PATH) and downloading fresh..."
        rm -f "$IPSW_PATH"
      fi
    fi
    say "downloading IPSW (11.1 GB) from $_url..."
    _dl_ok=0
    for _try in $(seq 1 10); do
      if curl -L -C - --speed-limit 10240 --speed-time 30 -o "$IPSW_PATH" "$_url"; then
        _dl_ok=1
        break
      fi
      warn "IPSW download interrupted (attempt $_try/10) — resuming..."
      sleep 2
    done
    if [ "$_dl_ok" = 1 ] && \
       [ "$(sha256sum "$IPSW_PATH" | awk '{print $1}')" = "$IPSW_SHA" ]; then
      ok "IPSW downloaded and hash-verified"
    else
      err "IPSW download/verify failed — delete $IPSW_PATH and re-run (check the link; expected sha256 $IPSW_SHA)"
    fi
  else
    if [ -f "$IPSW_PATH" ]; then
      warn "IPSW present but failed verification — delete it and re-download"
    else
      warn "IPSW not found at $IPSW_PATH"
    fi
    say "  get it from:"
    say "  $IPSW_URL"
    say "  and place it at $IPSW_PATH (or re-run with --download-ipsw)"
    say "  expected size $IPSW_SIZE bytes, sha256 $IPSW_SHA"
  fi
fi

# ---------- 8. chip id ----------
# The workspace's local.toml holds the real chip id (used by the payload
# step). The repo's local.toml stays the placeholder template — the real
# id must never go into the repo, or it would be pushed to GitHub.
say ""
LOCAL_TOML="$WORKSPACE/chenfeng/local.toml"
# Match only the real assignment line (leading whitespace allowed).
# The old unanchored grep matched a comment first ("# How to read your
# own unique_chip_id ..."), which never contains the placeholder, so
# setup printed "[ok] chip id set" and never asked — while the file
# still held the placeholder 0x1A2B3C4D5E6F7788. That is why the VPS
# local.toml still had the placeholder after a "successful" setup.
chip="$(grep -E '^\s*unique_chip_id\s*=' "$LOCAL_TOML" 2>/dev/null | head -1 || echo "")"
if [ -n "$chip" ] && ! echo "$chip" | grep -q "$PLACEHOLDER_CHIP"; then
  ok "chip id set in chenfeng/local.toml"
else
  # need a chip id: from --chip-id, or ask the user
  _chip="${CHIP_ID:-}"
  if [ -z "$_chip" ] && [ -t 0 ]; then
    say "  read it from the rooted phone: cat /sys/devices/soc0/serial_number (decimal)"
    say "  or: fastboot getvar cpuid (the low 32 bits, hex)"
    printf "Enter your phone's unique_chip_id (hex, e.g. 0x1A2B3C4D, or the decimal serial): "
    read -r _chip || _chip=""
  fi
  if [ -z "$_chip" ]; then
    warn "no chip id given — chenfeng/local.toml still has the placeholder $PLACEHOLDER_CHIP; set it before the payload step"
  else
    # normalize to 0xHEX: strip spaces and 0x; all-digits means the
    # phone's decimal serial_number, convert it to hex
    _raw="$(echo "$_chip" | tr -d '[:space:]')"
    _raw="${_raw#0x}"; _raw="${_raw#0X}"
    if echo "$_raw" | grep -qiE '^[0-9a-f]+$'; then
      if echo "$_raw" | grep -qE '^[0-9]+$'; then
        _hex="$(printf '0x%X' "$((10#$_raw))" 2>/dev/null || echo "")"
      else
        _hex="0x$(echo "$_raw" | tr 'a-f' 'A-F')"
      fi
    else
      _hex=""
    fi
    if [ -z "$_hex" ] || ! echo "$_hex" | grep -qE '^0x[0-9A-F]{1,16}$'; then
      err "invalid chip id '$_chip' — enter hex (e.g. 0x1A2B3C4D) or the decimal serial; local.toml not changed"
    elif sed -i -E "s|^unique_chip_id = \"[^\"]*\"|unique_chip_id = \"$_hex\"|" "$LOCAL_TOML" && grep -q "unique_chip_id = \"$_hex\"" "$LOCAL_TOML"; then
      ok "chip id set to $_hex in chenfeng/local.toml (workspace only — the repo copy stays the placeholder)"
    else
      err "could not write the chip id into $LOCAL_TOML"
    fi
  fi
fi

# ---------- 9. toolchain ----------
# The toolchain is only complete when the LLVM clang, the cctools
# linker, AND the /usr/bin shims exist. An earlier run failed at the
# libdispatch step (CMake too old) after clang was already installed,
# so checking clang alone wrongly reported "already built" and the
# kernel step then failed with "CommandLineTools/usr/bin/ld missing".
# The same trap hit again on this VM: a VM replacement wiped
# /usr/bin/xcrun (plus plutil/codesign) while the workspace toolchain
# survived, so the clang+ld check passed and the kernel step failed
# with "/usr/bin/xcrun missing". setup-toolchain.py installs those
# three shims into /usr/bin, outside the workspace, so the check must
# cover them too; re-running setup-toolchain.py resumes from the
# surviving build tree and reinstalls them.
say ""
if [ -x "$WORKSPACE/toolchain/llvm/bin/clang" ] && [ -x "$WORKSPACE/toolchain/CommandLineTools/usr/bin/ld" ] && [ -x /usr/bin/xcrun ] && [ -x /usr/bin/plutil ] && [ -x /usr/bin/codesign ]; then
  ok "toolchain already built ($WORKSPACE/toolchain/llvm/bin/clang)"
elif [ "$SKIP_TOOLCHAIN" = 1 ]; then
  warn "toolchain missing, skipped (--skip-toolchain) — build it later per README section 2"
else
  # Toolchain build jobs, from RAM: ~4 GiB per job keeps the LLVM link
  # steps from OOMing, capped by CPU count and at 8 (diminishing returns).
  NPROC="$(nproc 2>/dev/null || echo 1)"
  JOBS=1
  if [ -n "${MEM_GB:-}" ]; then
    BY_RAM=$((MEM_GB / 4))
    [ "$BY_RAM" -lt 1 ] && BY_RAM=1
    if [ "$BY_RAM" -gt "$NPROC" ]; then JOBS="$NPROC"; else JOBS="$BY_RAM"; fi
  fi
  [ "$JOBS" -gt 8 ] && JOBS=8
  warn "toolchain missing — building it now (LLVM, ~2 h on a small machine, -j$JOBS)"
  mkdir -p "$WORKSPACE/tmp" "$WORKSPACE/toolchain"
  if (cd "$WORKSPACE/unixnu" && \
      as_root env TMPDIR="$WORKSPACE/tmp" UNIXNU_TOOLCHAIN="$WORKSPACE/toolchain" \
      $PYTHON scripts/linux/setup-toolchain.py "$WORKSPACE/toolchain" --package-manager none -j"$JOBS"); then
    if [ "$(id -u)" -ne 0 ]; then
      as_root chown -R "$(id -u):$(id -g)" "$WORKSPACE/toolchain" || true
    fi
    if [ -x "$WORKSPACE/toolchain/llvm/bin/clang" ] && [ -x "$WORKSPACE/toolchain/CommandLineTools/usr/bin/ld" ] && [ -x /usr/bin/xcrun ] && [ -x /usr/bin/plutil ] && [ -x /usr/bin/codesign ]; then
      ok "toolchain built"
    else
      err "toolchain script finished but llvm/bin/clang, CommandLineTools/usr/bin/ld or a /usr/bin shim (xcrun/plutil/codesign) is missing — check its output and re-run ./setup.sh"
    fi
  else
    err "toolchain build failed — check the output above and re-run ./setup.sh (it resumes from the surviving build tree)"
  fi
fi

# ---------- 10. defconfig / fetch / status (README section 3) ----------
say ""
say "running defconfig / fetch / status (README section 3)..."
if (cd "$WORKSPACE/unixnu" && \
    TERM=dumb NO_COLOR=1 $PYTHON unixnu defconfig chenfeng_defconfig -D ../UniXNU-chenfeng && \
    TERM=dumb NO_COLOR=1 $PYTHON unixnu fetch -D ../UniXNU-chenfeng && \
    TERM=dumb NO_COLOR=1 $PYTHON unixnu status --json -D ../UniXNU-chenfeng); then
  ok "defconfig / fetch / status done"
else
  err "defconfig / fetch / status failed — check the output above and re-run ./setup.sh"
fi

# ---------- 10b. IPSW components (KernelCache, DeviceTree, trust caches) ----------
# The kernel build needs the extracted IPSW members under
# unixnu/out/ipsw/<build>/ (kernelcache.decompressed for the
# prelink/archive steps, DeviceTree + trust bundle later). Neither
# defconfig/fetch/status nor the kernel step extracts them — that is
# the separate `unixnu ipsw fetch` command (also step "deps" of
# `unixnu release`). A fresh workspace therefore failed the kernel
# build at archive-11 (build-ufs-bindings: "no kernelcache.decompressed
# under out/ipsw") even though the IPSW file itself was present and
# verified. Extract here; the command skips members that are already
# there with a matching size/pin, so re-runs are cheap.
say ""
IPSW_CACHE="$WORKSPACE/unixnu/out/ipsw/24A446/kernelcache.decompressed"
if [ -f "$IPSW_CACHE" ]; then
  ok "IPSW components already extracted ($IPSW_CACHE)"
elif [ ! -f "$WORKSPACE/ipsw/$IPSW_NAME" ]; then
  warn "IPSW components skipped — IPSW missing ($WORKSPACE/ipsw/$IPSW_NAME); run with --download-ipsw or place the IPSW, then re-run ./setup.sh"
elif [ ! -x "$WORKSPACE/toolchain/bin/lzfse" ] && ! command -v lzfse >/dev/null 2>&1; then
  warn "IPSW components skipped — lzfse missing (build the toolchain first without --skip-toolchain, then re-run ./setup.sh)"
else
  say "extracting IPSW components (KernelCache, DeviceTree, trust caches)..."
  if (cd "$WORKSPACE/unixnu" && \
      TERM=dumb NO_COLOR=1 UNIXNU_TOOLCHAIN="$WORKSPACE/toolchain" \
      $PYTHON unixnu ipsw fetch -D ../UniXNU-chenfeng --ipsw "$WORKSPACE/ipsw/$IPSW_NAME"); then
    if [ -f "$IPSW_CACHE" ]; then
      ok "IPSW components extracted ($WORKSPACE/unixnu/out/ipsw/24A446/)"
    else
      err "IPSW extraction finished but kernelcache.decompressed is missing — check the output above and re-run ./setup.sh"
    fi
  else
    err "IPSW extraction failed — check the output above and re-run ./setup.sh"
  fi
fi

# ---------- 10c. device firmware cache: kernelcache symlink ----------
# TODO(iOS 27): this whole block is the iPadOS 17 archive-12 flow.
# archive-12 (build-sheng-platform-power.py) runs audit-amfi-pmgr-contract.py,
# which hardcodes the original kernelcache at
# tree/.cache/firmware/kernelcache.macho/kernelcache.release.ipad7.decompressed.
# For iPhone 13 / iOS 27 the kernelcache is kernelcache.release.iphone13 and
# the archive-12 audit may not exist in the same form — verify when the
# XNU 12377 port lands, and update this block (path + audit contract) then.
# Until then the symlink below points at the iOS 27 kernelcache under the
# iPhone 13 name, so a fresh workspace at least has the file in place.
# It is just a symlink to the extracted out/ipsw/24A446/kernelcache.decompressed
# (same bytes); create it here so a fresh workspace does not fail archive-12
# with FileNotFoundError and then the kernel link on the missing
# libShengPlatformPower.a.
KC_LINK="$WORKSPACE/chenfeng/.cache/firmware/kernelcache.macho/kernelcache.release.iphone13.decompressed"
if [ -f "$IPSW_CACHE" ]; then
  if [ -e "$KC_LINK" ]; then
    ok "kernelcache symlink already present ($KC_LINK)"
  else
    mkdir -p "$(dirname "$KC_LINK")"
    ln -sf "$IPSW_CACHE" "$KC_LINK"
    ok "kernelcache symlink created ($KC_LINK)"
  fi
fi

# ---------- 10d. archive-12 prelink reference candidate (auto-generate) ----------
# archive-12 (build-sheng-platform-power.py) runs audit-amfi-pmgr-contract.py,
# which needs a prelink reference candidate — build/xnu-prelink/
# native-owner-ufs-rootauth3-candidate.macho (+ .json) — and a fresh tree
# has neither (see BUILD-ATTEMPT §6.19/§6.127). It is a pass-1 prelink
# output, not a normal-flow product: the kernel step runs as two passes
# (upstream piano pattern, docs/devices/piano-donyanchen.md). Pass 1 builds
# the kernel WITHOUT the PMGR archive — the archive line is removed from
# board.toml and CONFIG_XNU_SHENG_PMGR is set to n, so the link does not
# demand the missing archive — and stages its prelinked kernel
# (kernel.macho + kernel.json) as the candidate. Pass 2 is the normal
# kernel build (§11), whose archive-12 then finds the candidate. No manual
# files, no downloads: a fresh VPS generates it the same way this VM did.
CANDIDATE_DIR="$WORKSPACE/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/tree/build/xnu-prelink"
CANDIDATE_MACHO="$CANDIDATE_DIR/native-owner-ufs-rootauth3-candidate.macho"
CANDIDATE_JSON="$CANDIDATE_DIR/native-owner-ufs-rootauth3-candidate.json"
KERNEL_OUT="$WORKSPACE/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"
if [ -f "$CANDIDATE_MACHO" ] && [ -f "$CANDIDATE_JSON" ]; then
  ok "archive-12 prelink reference candidate present"
elif [ "$SKIP_KERNEL" = 1 ]; then
  warn "archive-12 prelink candidate skipped (--skip-kernel)"
elif [ ! -f "$WORKSPACE/ipsw/$IPSW_NAME" ]; then
  warn "archive-12 prelink candidate skipped — IPSW missing ($WORKSPACE/ipsw/$IPSW_NAME)"
elif [ ! -x "$WORKSPACE/toolchain/llvm/bin/clang" ] || [ ! -x "$WORKSPACE/toolchain/CommandLineTools/usr/bin/ld" ] || [ ! -x /usr/bin/xcrun ] || [ ! -x /usr/bin/plutil ] || [ ! -x /usr/bin/codesign ]; then
  warn "archive-12 prelink candidate skipped — toolchain incomplete"
else
  say "prelink candidate missing — generating it with a pass-1 kernel build (no PMGR archive, ~3 min)..."
  BOARD_TOML="$WORKSPACE/chenfeng/board.toml"
  DOTCONFIG="$WORKSPACE/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/.config"
  cp "$BOARD_TOML" "$WORKSPACE/tmp/board.toml.keep"
  cp "$DOTCONFIG" "$WORKSPACE/tmp/dotconfig.keep"
  # remove the PMGR archive from board.toml (python: macOS sed -i needs a suffix)
  $PYTHON - "$BOARD_TOML" <<'PY'
import sys
path = sys.argv[1]
lines = open(path).read().splitlines(keepends=True)
open(path, 'w').writelines([l for l in lines if 'build-sheng-platform-power.py' not in l])
PY
  sed -i 's/^CONFIG_XNU_SHENG_PMGR=y$/CONFIG_XNU_SHENG_PMGR=n/' "$DOTCONFIG"
  if (cd "$WORKSPACE/unixnu" && \
      TMPDIR="$WORKSPACE/tmp" UNIXNU_TOOLCHAIN="$WORKSPACE/toolchain" \
      $PYTHON ./unixnu kernel --ipsw "$WORKSPACE/ipsw/$IPSW_NAME"); then
    PASS1_OK=1
  else
    PASS1_OK=0
  fi
  # restore both files no matter how pass 1 ended
  cp "$WORKSPACE/tmp/board.toml.keep" "$BOARD_TOML"
  cp "$WORKSPACE/tmp/dotconfig.keep" "$DOTCONFIG"
  if [ "$PASS1_OK" = 1 ] && [ -f "$KERNEL_OUT" ] && [ -f "${KERNEL_OUT%.macho}.json" ]; then
    mkdir -p "$CANDIDATE_DIR"
    cp "$KERNEL_OUT" "$CANDIDATE_MACHO"
    cp "${KERNEL_OUT%.macho}.json" "$CANDIDATE_JSON"
    ok "prelink candidate generated ($CANDIDATE_DIR)"
  else
    err "pass-1 kernel build did not produce a prelink candidate — check the output above and re-run ./setup.sh"
  fi
fi

# ---------- 11. kernel (README section 4) ----------
say ""
if [ "$SKIP_KERNEL" = 1 ]; then
  warn "kernel build skipped (--skip-kernel)"
elif [ ! -f "$WORKSPACE/ipsw/$IPSW_NAME" ]; then
  warn "kernel build skipped — IPSW missing ($WORKSPACE/ipsw/$IPSW_NAME); run with --download-ipsw or place the IPSW, then re-run ./setup.sh"
elif [ ! -x "$WORKSPACE/toolchain/llvm/bin/clang" ] || [ ! -x "$WORKSPACE/toolchain/CommandLineTools/usr/bin/ld" ] || [ ! -x /usr/bin/xcrun ] || [ ! -x /usr/bin/plutil ] || [ ! -x /usr/bin/codesign ]; then
  warn "kernel build skipped — toolchain incomplete (needs llvm/bin/clang, CommandLineTools/usr/bin/ld and the /usr/bin shims xcrun/plutil/codesign); build it first (re-run without --skip-toolchain), then re-run ./setup.sh"
else
  say "building the kernel (README section 4, ~3 min)..."
  if (cd "$WORKSPACE/unixnu" && \
      TMPDIR="$WORKSPACE/tmp" UNIXNU_TOOLCHAIN="$WORKSPACE/toolchain" \
      $PYTHON ./unixnu kernel --ipsw "$WORKSPACE/ipsw/$IPSW_NAME"); then
    KERNEL_OUT="$WORKSPACE/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho"
    if [ -f "$KERNEL_OUT" ]; then
      ok "kernel built ($KERNEL_OUT)"
      KERNEL_BUILT=1
    else
      err "kernel build finished but kernel.macho is missing — check the output and re-run ./setup.sh"
    fi
  else
    err "kernel build failed — check the output above and re-run ./setup.sh"
    # The failing archive step logs to logs/archive-*.log; that is where
    # the real error lives (e.g. archive-11 'Expected one symbol table',
    # §6.176). The old excerpt grepped kernel-bootstrap.log for
    # 'cannot|error:' and mostly surfaced panic() source lines plus the
    # by-design tolerated bootstrap link failure (§6.165), misleading
    # every paste. Print the tail of any archive log carrying a
    # traceback instead.
    LOG_DIR="$WORKSPACE/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/logs"
    for _log in "$LOG_DIR"/archive-*.log; do
      [ -f "$_log" ] || continue
      if grep -q "Traceback\|Error\|error:" "$_log"; then
        say "--- kernel error (from $_log) ---"
        tail -15 "$_log"
        say "--- end kernel error ---"
      fi
    done
  fi
fi

# ---------- 12. firmware (README section 6) ----------
say ""
if [ "$SKIP_FIRMWARE" = 1 ]; then
  warn "firmware build skipped (--skip-firmware)"
else
  # the firmware build needs the system llvm-18 clang; try to install
  # it if it is missing, and skip the build if it cannot be obtained
  LLVM18_BIN="/usr/lib/llvm-18/bin"
  if [ ! -x "$LLVM18_BIN/clang" ]; then
    say "llvm-18 not found — trying to install it (needed for the firmware build)..."
    if apt_get update -qq && apt_get install -y --no-install-recommends llvm-18 clang-18 lld-18; then
      ok "llvm-18 installed"
    else
      warn "could not install llvm-18 — firmware build skipped; install llvm-18/clang-18/lld-18 yourself and re-run ./setup.sh"
    fi
  fi
  if [ -x "$LLVM18_BIN/clang" ]; then
    say "building the firmware (README section 6, ~4-6 min)..."
    if ! ensure_ramdisk_payload_size; then
      err "firmware build not started: RamDiskDxe PAYLOAD_SIZE could not be verified against board.toml"
    elif (cd "$WORKSPACE/unixnu" && \
        PATH="$LLVM18_BIN:$PATH" \
        $PYTHON ./unixnu firmware --uefi ../Mu-Silicium); then
      FD_OUT="$WORKSPACE/Mu-Silicium/Build/chenfengPkg/DEBUG_CLANGPDB/FV/SILICIUM_UEFI.fd"
      if [ -f "$FD_OUT" ]; then
        mkdir -p "$WORKSPACE/chenfeng/tools"
        cp "$FD_OUT" "$WORKSPACE/chenfeng/tools/fd.bin"
        ok "firmware built ($FD_OUT, copied to chenfeng/tools/fd.bin)"
        FIRMWARE_BUILT=1
      else
        err "firmware build finished but SILICIUM_UEFI.fd is missing — check the output and re-run ./setup.sh"
      fi
    else
      err "firmware build failed — check the output above and re-run ./setup.sh"
    fi
  fi
fi

# ---------- summary ----------
say ""
say "---- setup summary ----"
say "repo:      $REPO_DIR"
say "workspace: $WORKSPACE"
say "  unixnu:      $WORKSPACE/unixnu (UniXNU @ $UNIXNU_COMMIT)"
say "  Mu-Silicium: $WORKSPACE/Mu-Silicium (Mu-Silicium @ $MU_COMMIT)"
say "  ipsw:        $WORKSPACE/ipsw/"
say "  toolchain:   $WORKSPACE/toolchain/"
if [ "$FAILURES" -gt 0 ]; then
  say ""
  say "setup finished with $FAILURES failure(s) and $WARNINGS warning(s). Fix the [FAIL] lines above, then re-run ./setup.sh (it is idempotent)."
  exit 1
fi
if [ "$WARNINGS" -gt 0 ]; then
  say ""
  say "setup finished with $WARNINGS warning(s) and no failures. See the [warn] lines above."
else
  say ""
  if [ "$KERNEL_BUILT" = 1 ] && [ "$FIRMWARE_BUILT" = 1 ]; then
    say "setup finished clean: workspace is ready, kernel and firmware built."
  elif [ "$KERNEL_BUILT" = 1 ]; then
    say "setup finished clean: workspace is ready, kernel built (firmware skipped)."
  elif [ "$FIRMWARE_BUILT" = 1 ]; then
    say "setup finished clean: workspace is ready, firmware built (kernel skipped)."
  else
    say "setup finished clean: workspace is ready."
  fi
fi
exit 0
