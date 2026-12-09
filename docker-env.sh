#!/usr/bin/env bash
# docker-env.sh — shared host-OS / Docker helpers for the ios-chenfeng
# scripts. Sourced by setup.sh, build-user-data.sh and clean.sh.
#
#   host_os       — prints linux, macos, windows, or unknown
#   in_docker     — true if this shell is already inside a container
#   ensure_docker — make sure Docker is installed and its daemon runs
#   ensure_image  — build the ios-chenfeng-build image if it is missing
#   run_in_docker — run a command inside the container, repo mounted
#
# The Docker image (ios-chenfeng-build) is built from the Dockerfile in
# the repo root. The repo folder is mounted at the same path inside the
# container, so the workspace (workspace-files/) persists on the host
# and every path the scripts print matches the host.
DOCKER_IMAGE="ios-chenfeng-build"
DOCKER_CONTAINER="ios-chenfeng"

# host_os: linux | macos | windows | unknown
host_os() {
  case "$(uname -s 2>/dev/null || echo unknown)" in
    Linux*)  echo linux ;;
    Darwin*) echo macos ;;
    MINGW*|MSYS*|CYGWIN*) echo windows ;;
    *)       echo unknown ;;
  esac
}

# in_docker: true when already inside a container (so the Docker path
# does not re-enter itself)
in_docker() {
  [ -f /.dockerenv ] || grep -qa 'docker\|kubepods' /proc/1/cgroup 2>/dev/null
}

# docker_available: the docker CLI exists and the daemon answers
docker_available() {
  command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1
}

# ensure_docker: install Docker if missing, start its daemon if needed.
# Returns 0 when `docker info` works, 1 otherwise (with instructions).
ensure_docker() {
  if docker_available; then
    return 0
  fi
  if ! command -v docker >/dev/null 2>&1; then
    case "$(host_os)" in
      macos)
        if command -v brew >/dev/null 2>&1; then
          echo "Docker is not installed — installing Docker Desktop with Homebrew (this takes a while)..."
          if brew install --cask docker; then
            echo "Docker Desktop installed. Starting it..."
          else
            echo "could not install Docker with Homebrew — install Docker Desktop from https://www.docker.com/products/docker-desktop/ and re-run" >&2
            return 1
          fi
        else
          echo "Docker is not installed and Homebrew is not available — install Docker Desktop from https://www.docker.com/products/docker-desktop/ and re-run" >&2
          return 1
        fi
        ;;
      windows)
        if command -v winget >/dev/null 2>&1; then
          echo "Docker is not installed — installing Docker Desktop with winget (this takes a while)..."
          if winget install Docker.DockerDesktop --accept-source-agreements --accept-package-agreements; then
            echo "Docker Desktop installed."
          else
            echo "could not install Docker with winget — install Docker Desktop from https://www.docker.com/products/docker-desktop/ and re-run" >&2
            return 1
          fi
        else
          echo "Docker is not installed — install Docker Desktop from https://www.docker.com/products/docker-desktop/ and re-run" >&2
          return 1
        fi
        ;;
      *)
        echo "Docker is not installed — install it for your OS (https://docs.docker.com/engine/install/) and re-run" >&2
        return 1
        ;;
    esac
  fi
  # Docker is installed but its daemon is not answering — try to start it
  case "$(host_os)" in
    macos)
      echo "Docker Desktop is installed but not running — starting it..."
      open -a Docker 2>/dev/null || true
      ;;
    windows)
      echo "Docker Desktop is installed but not running — start Docker Desktop, wait for it to say it is running, then re-run this script." >&2
      return 1
      ;;
  esac
  # wait up to ~90 s for the daemon to come up
  for _ in $(seq 1 30); do
    if docker info >/dev/null 2>&1; then
      echo "Docker is running."
      return 0
    fi
    sleep 3
  done
  echo "Docker did not start in time — start Docker Desktop, wait for it to say it is running, then re-run this script." >&2
  return 1
}

# ensure_image: build the ios-chenfeng-build image if it is missing.
# Needs $REPO_DIR set (the repo root, where the Dockerfile lives).
ensure_image() {
  if docker image inspect "$DOCKER_IMAGE" >/dev/null 2>&1; then
    return 0
  fi
  echo "building the Docker image ($DOCKER_IMAGE) from $REPO_DIR/Dockerfile — one-time, a few minutes..."
  if docker build -t "$DOCKER_IMAGE" "$REPO_DIR"; then
    echo "Docker image built."
    return 0
  fi
  echo "Docker image build failed — check the output above and re-run" >&2
  return 1
}

# run_in_docker: run a command inside the container with the repo
# mounted at the same path. Uses -it when stdin is a terminal (so the
# prompts in setup.sh / build-user-data.sh work). Needs $REPO_DIR set.
run_in_docker() {
  local tty_flags=()
  if [ -t 0 ]; then tty_flags=(-it); fi
  docker run --rm "${tty_flags[@]}" \
    -v "$REPO_DIR:$REPO_DIR" \
    -w "$REPO_DIR" \
    "$DOCKER_IMAGE" "$@"
}
