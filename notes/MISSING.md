# Still missing — with the exact source for each

Nothing here is guessed. Every item below is either a `TO FILL IN`
in `chenfeng/soc.dtsi` / a note from `tools/boards.py new`, or a
gap found while checking the tree.

## 1. Panel — the blocker for a picture

- **Panel node**: not in the SoC DTB at all (see DTB.md). Source:
  the board DTBO (`dtbo` partition) — dump it the same way as the
  DTB and run `tools/boards.py new --panel NODE`, or a live FDT
  from rooted Android (`adb shell su -c 'cat /sys/firmware/fdt'`).
- **Panel name**: `msm_drm.dsi_display0=` value from
  `adb shell cat /proc/cmdline` on the phone. UNKNOWN today.
  Without Android on the phone (fastboot-only, userdata is an iOS
  image), this needs either the stock fastboot ROM restored first,
  or the DTBO extracted from that ROM's `dtbo.img`.
- Until then `backlight { type = "soft"; }` — software dimming
  only, no DCS brightness, no `display-scan`.

## 2. Display clock offsets (never in a device tree)

From the vendor kernel source, LineageOS
`android_kernel_xiaomi_sm8635`, lineage-24.0:

- `gcc-disp-ahb-cbcr`: `gcc_disp_ahb_clk`'s `.halt_reg`, in
  `drivers/clk/qcom/gcc-cliffs.c`. **Not verified**: that file
  (local copy in `~/workspace/chenfeng-refs/gcc-cliffs.c`) defines
  only `gcc_qmip_disp_ahb_clk` (halt_reg `0x27008`) and mentions
  `gcc_disp_ahb_clk` in a comment as always-on with register
  `0x27004`. Do NOT use `0x27004` until the struct is found in
  the kernel source — it may be a different clock.
- `dispcc-mdss-gdscr`: MDSS GDSC `.gdscr`, in the dispcc driver.
  Candidate file is `dispcc-pineapple.c` (the dispcc binding used
  is `qcom,dispcc-pineapple.h`; `dispcc-cliffs.c` 404s at
  `raw.githubusercontent.com/LineageOS/android_kernel_xiaomi_sm8635/lineage-24.0/drivers/clk/qcom/dispcc-cliffs.c`).
  UNVERIFIED.
- `dispcc-mdss-ahb-cbcr`: `disp_cc_mdss_ahb_clk`'s halt reg, same
  file. UNVERIFIED.

## 3. Sections boards.py did not extract (present in the tree, not read)

`tools/boards.py new` left these out, even though the nodes exist
in `phone.dts`. They need manual fill-in from the template
(`arch/arm64/boot/dts/_template/soc.dtsi`), using the addresses
below — all read from `phone.dts`, none invented:

- `rpmh { }`: RSC `rsc@17a00000`, regs `<0x17a00000 0x10000
  0x17a10000 0x10000 0x17a20000 0x10000>`, drv@2 tcs-offset
  `0xd00`, tcs-config `<2 3 0 2 1 2 3 0 4 1>`. Needed by
  `ddr-rpmh`, `adsp`, `wifi-wcn6750`, `bluetooth-wcn-uart`,
  `touch-goodix`, `touch-ft3658u`, `speaker-aw88261`,
  `camera-sm7325`.
- `ipc { }`: SMEM region `0x81d00000`, size `0x200000`
  (`smem_region@81d00000`, `compatible = "qcom,smem"`).
  `smem-size` was the other missing key in the boards.py note.
  Needed by `adsp`, `wifi-wcn6750`.
- `adreno { }`: GPU `0x3d00000` (Adreno 735), GMU
  `qcom,gmu@3d69000`, regs `<0x3d68000 0x37000 0xb280000 0x10000
  0x3d40000 0x10000>`. **But**: HakiOS's GPU driver is A660
  family only (Adreno 642/642L/643, porting.md "What is still
  tied to the first two phones"). Adreno 735 is Gen7-11-0 and
  will need driver work, not just data. GPU is NOT needed for a
  picture — Darwin draws in software.
- `lpass { }`: macros were not found by the tool (addresses
  `TO FILL IN` in the generated file; `lpi = 0x06e80000` was
  noted by `compare`). Needed by `mic-wcd938x` only.
- `platform { io-base, io-size }`: one window over the SoC's
  peripherals, never 0. The 7-series ports use `0x00400000` /
  `0x3fc00000` — do NOT copy that for SM8635 without checking
  the memory map; it is commented out for that reason.

## 4. SPMI bus choice (version 7, two buses)

`spmi { }` in the generated file is bus 0 (`cnfg =
<0x0c42d000>`). Bus 1 exists (`cnfg = <0x0c432000>`). The tree
does not say which bus the power key's PMIC is on. Source: the
board DTBO / live FDT, or trial with `buttons=1` (read-only)
once booting. If the power key is on bus 1, `spmi { }` wants
that cnfg and `bus = <1>`.

## 5. Board sections with no tree source yet

- `buttons { }`, `rtc { }`, `thermal { }`: need the PMIC
  peripheral addresses (PON block, RTC_RW block, thermal
  floors). Source: board DTBO / live FDT + `qcom,pmk8350-pon`
  style nodes. `thermal { }` in the SoC file has the TSENS
  controllers (`0xc228000 0xc229000 0xc22a000`); the board's
  thermal floors are separate.
- `touch { }` / `touch-i2c { }`: no touch node in the SoC DTB
  (see §1). Source: board DTBO.
- `wifi { }` / `bt-wcn6750 { }`: the tree has `bt_wcn6750`
  and `compare` notes `wifi { pins = <35 156 80> }`; the
  remaining keys (supplies, firmware names, dsp-memory) need
  the board DTBO and the vendor firmware (never committed).
- `uefi { }` + `loader { fb-base }`: need the UEFI port
  (see §6) and a loader-only boot.

## 6. UEFI — the major gap

No Mu-Silicium port exists for chenfeng (searched 2026-12-03).
Closest found: peridot (POCO F6 / Redmi Turbo 3, same
SM8635/cliffs), Mu-Silicium `Platforms/Xiaomi/peridotPkg`,
reported loading at `0xA7100000` size `0x300000` with display /
storage / buttons / USB mass storage working (UniXNU peridot
record, 2026-11-15). That is a starting point to adapt — a
different phone, different panel and memory map — not a
chenfeng port. Adapting it is a UEFI porting task in its own
right (memory map, FD_BASE/FD_SIZE, UEFI drivers from chenfeng
firmware, the HakiOS boot-shim + boot-manager changes).

## 7. Firmware / vendor files

`adb pull` from `/vendor/firmware*` on the same phone — GPU,
DSP, touch, Wi-Fi firmware. Never committed. Not available
while the phone is fastboot-only; needs Android restored or
the stock ROM unpacked.

## 8. Touch, camera, audio, modem

Drivers of particular parts (porting.md step 6). Touch first
after display. Camera sensors, WCD939x codec (note: the tree
has `wcd939x`, HakiOS's mic feature is `mic-wcd938x` — check
whether that driver fits), Wi-Fi radio (WCN6750, ath11k in
HakiOS), modem (`modem-sm7325` is SM7325-only in code) are all
later, each needing its board section filled in first.
