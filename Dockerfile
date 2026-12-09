# Dockerfile — Ubuntu build environment for the ios-chenfeng port.
#
# Used automatically by setup.sh / build-user-data.sh when they run on a
# non-Linux host (macOS / Windows): the scripts build this image once
# (tag ios-chenfeng-build) and run the Linux setup inside it, with the
# repo folder mounted so the workspace (workspace-files/) persists on
# the host. Nothing in here is device-specific; the chip id lives only
# in workspace-files/chenfeng/local.toml (mounted, gitignored).
#
# Build it by hand with:
#   docker build -t ios-chenfeng-build .
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive

# The host packages from README "Prerequisites", plus llvm-18 (firmware
# build) and fastboot/adb (talking to the phone). Pre-installed here so
# the container does not need apt on every run; setup.sh still checks
# for them and installs any that are missing.
RUN apt-get update -qq && apt-get install -y --no-install-recommends \
    git patch flex bison bzip2 cpio rsync curl wget ca-certificates tcsh \
    unifdef cmake clang lld mtools build-essential pkg-config ninja-build \
    python3 python3-dev xz-utils libssl-dev zlib1g-dev libbsd-dev uuid-dev \
    llvm-dev libclang-dev device-tree-compiler aria2 7zip \
    llvm-18 clang-18 lld-18 \
    android-tools-adb android-tools-fastboot \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# The repo is mounted at its host path; the working directory is set by
# the docker run command (-w). This is only a fallback.
WORKDIR /workspace
