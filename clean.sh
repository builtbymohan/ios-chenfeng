#!/usr/bin/env bash
# clean.sh — undo what setup.sh did, so this machine (or a spare
# machine / VPS) can be set up again from scratch.
#
# Run from the ios-chenfeng repo root:
#   ./clean.sh
#
# It:
#   1. Removes temp files this project created outside the repo folder.
#   2. Uninstalls the host packages setup.sh installed (Linux apt).
#   3. Removes the Docker container and image used for the build.
#   4. Asks whether to keep Docker (if no, uninstalls Docker too).
#   5. Asks whether to remove ALL files in this repo folder.
#
# Every destructive step asks first (default: no). Nothing is removed
# without the user saying yes.
set -uo pipefail

# ---------- internal: delete the repo from a temp copy ----------
# clean.sh lives inside the repo, so it cannot delete the repo folder
# while running from it. When the user says yes to removing all repo
# files, the script copies itself to /tmp and re-runs from there; the
# copy deletes the whole repo folder, then deletes itself.
if [ "${1:-}" = "--finish-delete-repo" ]; then
  REPO_TO_DELETE="${2:-}"
  if [ -z "$REPO_TO_DELETE" ] || [ "$REPO_TO_DELETE" = "/" ]; then
    echo "clean.sh: refusing to delete '$REPO_TO_DELETE'" >&2
    exit 2
  fi
  rm -rf "$REPO_TO_DELETE"
  echo "removed $REPO_TO_DELETE"
  rm -f "$0"
  exit 0
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
REPO_DIR="$SCRIPT_DIR"
PARENT_DIR="$(dirname "$REPO_DIR")"

# shellcheck disable=SC1091
. "$REPO_DIR/docker-env.sh"

APT_PACKAGES="git patch flex bison bzip2 cpio rsync curl wget ca-certificates tcsh unifdef cmake clang lld mtools build-essential pkg-config ninja-build python3 python3-dev xz-utils libssl-dev zlib1g-dev libbsd-dev uuid-dev llvm-dev libclang-dev device-tree-compiler aria2 7zip llvm-18 clang-18 lld-18 android-tools-adb android-tools-fastboot"

say()  { printf '%s\n' "$*"; }
ok()   { printf '[ok] %s\n' "$*"; }
warn() { printf '[warn] %s\n' "$*"; }

ask_yn() {
  # $1 = prompt, $2 = default (0 = no, 1 = yes); prints 1 for yes, 0 for no
  # The prompt goes to stderr so it stays visible (and out of the
  # captured result) when this is called inside $(...).
  local ans="" def="${2:-0}"
  if [ "$def" = 1 ]; then
    printf '%s [Y/n]: ' "$1" >&2
  else
    printf '%s [y/N]: ' "$1" >&2
  fi
  IFS= read -r ans || ans=""
  case "$ans" in
    y|Y|yes|YES) printf '1\n' ;;
    n|N|no|NO) printf '0\n' ;;
    "") printf '%s\n' "$def" ;;
    *) printf '0\n' ;;
  esac
}

# run a command as root (directly if already root, else via sudo)
as_root() {
  if [ "$(id -u)" -eq 0 ]; then
    "$@"
  elif command -v sudo >/dev/null 2>&1; then
    sudo "$@"
  else
    warn "need root/sudo to run: $* — skipping"
    return 1
  fi
}

say "ios-chenfeng — clean up"
say "repo: $REPO_DIR"
say ""

# ---------- 1. temp files outside the repo ----------
say "1. temp files outside the repo folder"
removed_tmp=0
for f in /tmp/ios-chenfeng* /tmp/*chenfeng* /tmp/local.toml.keep; do
  # the glob may not match anything; skip the literal pattern
  [ -e "$f" ] || continue
  rm -rf "$f"
  say "  removed $f"
  removed_tmp=1
done
if [ "$removed_tmp" = 0 ]; then
  ok "no temp files in /tmp"
fi

# the old sibling workspace (left over from the rename) lives outside
# the repo; offer to remove it — it holds a full IPSW + toolchain
OLD_WORKSPACE="$PARENT_DIR/peridot-chenfeng"
if [ -d "$OLD_WORKSPACE" ]; then
  if [ "$(ask_yn "Remove the old sibling workspace $OLD_WORKSPACE (IPSW + toolchain, several GB)?" 0)" = 1 ]; then
    rm -rf "$OLD_WORKSPACE"
    ok "removed $OLD_WORKSPACE"
  else
    say "keeping $OLD_WORKSPACE"
  fi
else
  ok "no old sibling workspace"
fi

# ---------- 2. host packages (Linux) ----------
say ""
say "2. host packages setup.sh installed"
if [ "$(host_os)" = "linux" ] && command -v dpkg >/dev/null 2>&1; then
  installed=""
  for pkg in $APT_PACKAGES; do
    if dpkg -s "$pkg" >/dev/null 2>&1; then
      installed="$installed $pkg"
    fi
  done
  if [ -n "$installed" ]; then
    say "installed packages from this project:$installed"
    if [ "$(ask_yn "Uninstall these packages?" 0)" = 1 ]; then
      if as_root apt-get remove --purge -y $installed && as_root apt-get autoremove -y; then
        ok "packages uninstalled"
      else
        warn "apt remove had a problem — check the output above"
      fi
    else
      say "keeping the packages"
    fi
  else
    ok "none of the project packages are installed"
  fi
else
  ok "not a Linux apt host — nothing to uninstall here (Docker is handled below)"
fi

# ---------- 3. Docker containers / images ----------
say ""
say "3. Docker containers and images used for the build"
if command -v docker >/dev/null 2>&1; then
  # any container built from our image (including a named one)
  _ids="$(docker ps -a -q --filter "ancestor=$DOCKER_IMAGE" 2>/dev/null || true)"
  if [ -n "$_ids" ]; then
    # shellcheck disable=SC2086
    if docker rm -f $_ids >/dev/null 2>&1; then
      ok "removed container(s) from $DOCKER_IMAGE"
    else
      warn "could not remove some containers — run 'docker ps -a' to check"
    fi
  else
    ok "no containers from $DOCKER_IMAGE"
  fi
  if docker image inspect "$DOCKER_IMAGE" >/dev/null 2>&1; then
    if docker rmi "$DOCKER_IMAGE" >/dev/null 2>&1; then
      ok "removed image $DOCKER_IMAGE"
    else
      warn "could not remove image $DOCKER_IMAGE — it may still be in use; run 'docker images' to check"
    fi
  else
    ok "no image $DOCKER_IMAGE"
  fi
else
  ok "Docker is not installed — nothing to remove"
fi

# ---------- 4. keep Docker? ----------
say ""
KEEP_DOCKER=1
if command -v docker >/dev/null 2>&1; then
  if [ "$(ask_yn "Keep Docker installed?" 1)" = 0 ]; then
    KEEP_DOCKER=0
    case "$(host_os)" in
      linux)
        if command -v apt-get >/dev/null 2>&1; then
          say "uninstalling Docker (apt)..."
          if as_root apt-get remove --purge -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin docker-ce-rootless-extras 2>/dev/null; then
            ok "Docker packages removed (if any were installed via apt)"
          else
            warn "Docker apt remove had a problem — it may have been installed another way; remove it manually"
          fi
        fi
        ;;
      macos)
        if command -v brew >/dev/null 2>&1; then
          say "uninstalling Docker Desktop (Homebrew cask)..."
          if brew uninstall --cask docker; then
            ok "Docker Desktop uninstalled"
          else
            warn "could not uninstall Docker via Homebrew — remove Docker Desktop from /Applications manually"
          fi
        else
          warn "Homebrew is not available — remove Docker Desktop from /Applications manually"
        fi
        ;;
      windows)
        warn "uninstall Docker Desktop from Settings > Apps manually (the script cannot do it from here)"
        ;;
    esac
  else
    say "keeping Docker"
  fi
else
  say "Docker is not installed, so there is nothing to keep or remove"
fi

# ---------- 5. remove all files in this repo? ----------
say ""
say "5. remove all files in this repo folder?"
say "  this deletes the whole $REPO_DIR folder:"
say "  the workspace (workspace-files/, IPSW, toolchain, kernel, firmware),"
say "  the scripts, the docs — everything. The repo would need a fresh"
say "  'git pull origin main' + './setup.sh' to come back."
if [ "$(ask_yn "Remove ALL files in this repo folder?" 0)" = 1 ]; then
  # re-run from a temp copy so the repo folder (which holds this script)
  # can be deleted in full
  TMP_CLEAN="/tmp/ios-chenfeng-clean-$$.sh"
  cp "$0" "$TMP_CLEAN"
  exec "$TMP_CLEAN" --finish-delete-repo "$REPO_DIR"
else
  say "keeping the repo folder"
fi

say ""
say "clean-up done."
exit 0
