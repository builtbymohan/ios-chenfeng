# DTB source

## The file we used

`chenfeng.dtb`, 475,377 bytes, DTB v17, already on this VM at
`~/workspace/chenfeng-refs/chenfeng.dtb` (NOT in this repo).

Provenance: `images/dtbs/01_dtbdump_Qualcomm_Technologies,_Inc._Cliffs_SoC.dtb`
from the prebuilt-kernel repo `gitlab.com/xiaomi-chenfeng/android_device_xiaomi_chenfeng-kernel`
(`images/dtbs/`), lineage-24.0. That repo is prebuilt only — no kernel
source. Real SM8635 kernel source is LineageOS
`android_kernel_xiaomi_sm8635`, lineage-24.0 (GitHub).

Converted on this VM with the Python `fdt` library (`dt.to_dts()`,
in a venv at `/tmp/dtb-venv` — `dtc` was NOT available; `apt-get
update` hung for 4+ minutes and was killed, so `dtc` is still not
installed) to `phone.dts`, 18,547 lines, 792 KB, kept at
`~/workspace/hakios-chenfeng/phone.dts` (work file, never committed).

## What this DTB is

- A **SoC-only** tree: `model = "Qualcomm Technologies, Inc. Cliffs
  SoC"`, `compatible = "qcom,cliffs"`, `qcom,msm-id = <0x266 0x10000>`,
  2,969 nodes. It uses "cliffs" naming throughout; the string
  `qcom,sm8635` appears nowhere in it.
- It has: DSI controllers `qcom,mdss_dsi_ctrl0@ae94000` /
  `ctrl1@ae96000`, `qcom,cpufreq-hw` (`compatible =
  "qcom,cpufreq-epss"`), TSENS, SPMI arbiter v7 (two buses),
  GCC `0x100000`, DISPCC `0xaf00000`, UFS host `0x1d84000`,
  RPMh RSC `rsc@17a00000` (3 drvs, drv@2 tcs-offset 0xd00,
  tcs-config `<2 3 0 2 1 2 3 0 4 1>`), SMEM region `0x81d00000`
  size `0x200000`, GPU `qcom,adreno-gpu-gen7-11-0` @ `0x3d00000`
  (`qcom,gpu-model = "Adreno735"`, chipid `0x43030b00`),
  GMU `qcom,gmu@3d69000` (`qcom,gen7-gmu`), BT `bt_wcn6750`
  (`qcom,wcn6750-bt`), GICv3, PSCI `smc`, 8 CPUs (freq-domain
  groups 3+4+1).

## What this DTB is NOT

- **Not a live phone FDT.** Porting.md wants
  `adb shell su -c 'cat /sys/firmware/fdt' > fdt.dtb` from a rooted
  Android, with the board overlays (the panel) already applied.
  This DTB has no such overlays.
- **No panel node at all**: 0 hits for `mdss-dsi-panel`,
  `qcom,mdss-dsi`, `dsi_display`; only 3 incidental "panel"
  word hits. The panel name (`msm_drm.dsi_display0=` from
  `/proc/cmdline`) is therefore UNKNOWN.
- **No touch controller node**: 0 hits for goodix / focaltech /
  ft5x / touch. I2C buses exist, but their children are codecs
  (e.g. `wcd939x_i2c@e`), not a touch chip. The touch part is
  almost certainly in the board DTBO, not this SoC tree.
- **Memory is empty**: `memory { reg = <0x0 0x0 0x0 0x0>; }`.
  RAM size / banks are not in this tree.
- **No `qcom,sm8635` string** anywhere; do not search for it.

## What boards.py got from it

`tools/boards.py new chenfeng --soc sm8635 --dts phone.dts`
(2026-12-03) wrote `chenfeng/board.dts` + `soc.dtsi` + README,
with 5 notes (see MISSING.md). `tools/boards.py check` passes.
`tools/boards.py compare` : 24 values as in the tree, 0 differ.
