# Building and booting from this repo

## What you need

A checkout of the HakiOS kernel repository (upstream, not this repo)
and this device package brought into it:

```sh
git clone --depth 1 --branch common https://github.com/oosexgang/hakios-xnu-kernel.git hakios
tools/device.py add --from https://github.com/builtbymohan/ios-chenfeng.git
# or, from a local copy of this repo:
tools/device.py add --from ../ios-chenfeng
```

Then, in the HakiOS checkout:

```sh
tools/boards.py check        # must say "3 boards, 3 SoCs: ok" or more, with chenfeng in it
tools/boards.py status chenfeng
make check
```

## What is buildable today

- The board check above. That is all that is verified on this VM
  (2026-12-03, `tools/boards.py check` → `3 boards, 3 SoCs: ok`,
  `tools/boards.py compare chenfeng --dts phone.dts` → 24 values as
  in the tree, 0 differ).
- The loader alone (`arch/arm64/boot/build.sh`) compiles only once
  `clang`/`lld` are installed; on this VM they are NOT installed
  yet (see `notes/TOOLCHAIN.md`). It also needs a `loader { }`
  section, which this board does not have yet (no UEFI, no
  framebuffer address).

## What is NOT buildable yet

- The kernel (`kernel/build.sh`): needs theos + iPhoneOS16.5.sdk
  (or LLVM Mach-O tools + that SDK), clang 19+, and the XNU tree
  fetch. None of that is set up on this VM yet.
- Any boot image (`make phone`, `tools/image.py`): needs the UEFI
  from porting.md step 2, which does not exist for chenfeng.
- Darwin images: need an Apple IPSW and parts of the team's
  working tree that are not published.

Do NOT `fastboot boot` anything from this repo yet — there is
nothing to boot.

## First boot, when the UEFI exists

Per porting.md steps 3–4, in order:

```sh
arch/arm64/boot/build.sh
BENCH_BOARD=chenfeng ./bench log      # loader alone; note "display W x H at ADDRESS"
# put that address in chenfeng/board.dts as loader { fb-base = <0x...>; }
arch/arm64/boot/build.sh              # again, so the loader knows the board
kernel/build.sh                       # kernel, no features on
BENCH_DEFCONFIG=phone_first ./bench run   # one core, console on screen
```

Look for, in order: `board: chenfeng (Xiaomi 14 Civi, sm8635)`,
`MiniIOMobileFramebuffer: display …`, then launchd / SpringBoard.
