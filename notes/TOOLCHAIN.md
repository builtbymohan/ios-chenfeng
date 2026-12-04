# Toolchain — this VM, 2026-12-03

VM: Linux htch-runtime 7.0.0-44-generic x86_64, 4 CPUs, ~142 GB
free in `/home/hatch`, Python 3.12.3, git 2.43.0, gawk present.

## What the HakiOS repo needs (scripts/setup-ubuntu.sh --check)

```
check:  missing gcc-aarch64-linux-gnu qemu-user shellcheck clang lld qemu-system-arm qemu-efi-aarch64
kernel: missing flex bison m4 autoconf automake clang-20 lld-20 llvm-20
loader: missing clang lld
qemu:   missing qemu-system-arm qemu-efi-aarch64
phone:  missing fastboot adb
```

i.e. on this VM today: **nothing of the build toolchain except
git, python3.12 and gawk is installed**. `libllvm20` is present
as a library, but no `clang` / `lld` binaries.

Install (Ubuntu 24.04, as root on this VM):

```sh
scripts/setup-ubuntu.sh check kernel loader qemu phone
```

That does `apt-get install` for all groups. It was NOT run in
full here — only `device-tree-compiler` was attempted, and
`apt-get update -qq` hung with no output for 4+ minutes and was
killed (SIGTERM). `dtc` is still NOT installed. Retry apt
separately before relying on it; the DTB→DTS conversion in this
task used the Python `fdt` library in a venv instead
(`/tmp/dtb-venv`, `pip install fdt`).

## What the kernel build needs beyond apt

Per Documentation/building.md (Linux):

- clang 19+ (`XNU_CLANG_DIR=/usr/lib/llvm-20/bin` with
  `clang-20`/`lld-20`/`llvm-20`).
- The headers of `iPhoneOS16.5.sdk` and Mach-O tools, either
  via theos (`~/theos`, `THEOS`) with cctools `ld64` (the way
  the team builds a phone kernel), or LLVM's own Mach-O tools
  (`ld64.lld`, `llvm-libtool-darwin`, …) with the SDK alone
  (`DARWIN_SDK`). The LLVM-linked kernel boots in QEMU but has
  NOT been tried on a phone; a phone kernel is linked by
  theos' `ld64`.
- `kernel/build.sh` first fetches Apple's pinned XNU release
  (xnu-12377) into `../xnu-12377-hakios` beside the checkout,
  plus dependencies into `../xnu-12377-hakios-deps` (several
  hundred MB).

None of the above is set up on this VM. `THEOS` and
`DARWIN_SDK` are unset. Do not claim a kernel build is ready
until `kernel/build.sh` has actually run here.

## What was verified on this VM

- `git clone --depth 1 --branch common
  https://github.com/oosexgang/hakios-xnu-kernel.git` → HEAD
  `507298ae8c0966ebb06f6e0c8b746d1520903687`.
- `python3 tools/boards.py new chenfeng --soc sm8635 --dts
  phone.dts` → board + soc files written (see README).
- `python3 tools/boards.py check` → `3 boards, 3 SoCs: ok`.
- `python3 tools/boards.py compare chenfeng --dts phone.dts`
  → 24 values as in the tree, 0 differ.
- `make check` was NOT run (needs the missing packages above).
