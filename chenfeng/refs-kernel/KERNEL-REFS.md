# Kernel-source references for the chenfeng UEFI blockers

Source: `MiCode/Xiaomi_Kernel_OpenSource`, branch `chenfeng-u-oss`,
HEAD `fd5559fa462de3e84fada46730b9665909ffe409`
(2024-05-08, "Kernel: Xiaomi kernel changes for Xiaomi Civi 4 Pro
Android U", based on QCOM AU_LINUX_KERNEL). Android 14, kernel
6.1.118-android14. Fetched 2026-12-06 via the GitHub API (raw file
downloads, no clone). All line numbers refer to the files under
`refs-kernel/` in this directory.

## Files fetched

| File (repo-relative path) | Size | What it is |
|---|---|---|
| `drivers/clk/qcom/gcc-cliffs.c` | 87,855 | GCC (global clock controller) driver for Cliffs |
| `drivers/clk/qcom/camcc-cliffs.c` | 96,372 | CAMCC (camera clock controller) driver for Cliffs |
| `drivers/spmi/spmi-pmic-arb.c` | 55,289 | SPMI PMIC arbiter driver |
| `drivers/ufs/host/ufs-qcom.c` | 162,076 | UFS host controller driver (Qcom variant) |
| `drivers/ufs/host/ufs-qcom.h` | 21,976 | UFS Qcom header (quirks, structs) |
| `drivers/phy/qualcomm/phy-qcom-qmp-ufs.c` | 42,435 | Generic QMP UFS PHY driver |
| `include/dt-bindings/clock/qcom,camcc-cliffs.h` | 5,496 | CAMCC clock IDs |
| `include/dt-bindings/clock/qcom,gcc-cliffs.h` | 7,002 | GCC clock IDs |

## DTS: NOT in this repo

The chenfeng device tree is **not** in the kernel source tree.
`arch/arm64/boot/dts/vendor` is a symlink to
`../../../../../qcom/proprietary/devicetree` (a separate proprietary
repo, not published here), and `arch/arm64/boot/dts/qcom/` (266 files)
contains no `sm8635` / `cliffs` / `chenfeng` file at all. The live DTB
pulled from the phone (`~/workspace/chenfeng-refs/chenfeng-live.dtb`,
803,852 bytes) remains the device-tree reference. DT facts below are
quoted from that live DTB, with line numbers from
`chenfeng-live.dts`.

## Blocker 1 — ClockDxe / the three camera clocks

**The three names exist in the kernel exactly once each, and only in a
comment.** They are NOT registered clock objects: there is no struct,
no parent, no enable function for any of them in the kernel clock
framework. They are "always enabled" CBCR bits, force-set by the
driver probes.

- `camcc-cliffs.c`, probe, "Keep clocks always enabled" comment
  (~line 3499-3510):
  - `cam_cc_drv_ahb_clk` → `regmap_update_bits(regmap, 0x13318, BIT(0), BIT(0))`
  - `cam_cc_drv_xo_clk` → `regmap_update_bits(regmap, 0x13314, BIT(0), BIT(0))`
  - `cam_cc_gdsc_clk` → `0x132ec`, `cam_cc_sleep_clk` → `0x13308`
- `gcc-cliffs.c`, probe, "Keep clocks always enabled" comment
  (~line 3151-3168):
  - `gcc_camera_ahb_clk` → `regmap_update_bits(regmap, 0x26004, BIT(0), BIT(0))`
  - plus `gcc_camera_hf_xo_clk` 0x26028, `gcc_camera_sf_xo_clk` 0x2602c,
    `gcc_disp_ahb_clk` 0x27004, `gcc_disp_xo_clk` 0x27018,
    `gcc_gpu_cfg_ahb_clk` 0x71004, `gcc_video_ahb_clk` 0x32004,
    `gcc_video_xo_clk` 0x32030

**Direct-register enable (the kernel's own method).** Live-DTB bases:
CAMCC `clock-controller@ade0000` (`qcom,cliffs-camcc`, reg
0xade0000/0x20000); GCC `clock-controller@100000`
(`qcom,cliffs-gcc`, reg 0x100000/0x1f4200). So the kernel probe's
force-enable is exactly three MMIO writes:

| Clock | Write |
|---|---|
| `cam_cc_drv_ahb_clk` | set BIT(0) at `0xADF3318` (CAMCC + 0x13318) |
| `cam_cc_drv_xo_clk` | set BIT(0) at `0xADF3314` (CAMCC + 0x13314) |
| `gcc_camera_ahb_clk` | set BIT(0) at `0x126004` (GCC + 0x26004) |

A UEFI patch could do these three writes directly instead of going
through the broken `0x4688` name resolver — this is the
"direct register enable" alternative to the resolver bypass. The
kernel never disables these bits once set.

**No parent chain exists in the kernel** for any of the three, because
they are not registered clocks. The UEFI `0x3d4c` client-list
mechanism is a HAL concept with no kernel equivalent; the kernel
offers nothing to debug it with.

**Clock IDs — do not mix the numberings.** Kernel dt-bindings:
`CAM_CC_DRV_AHB_CLK` 71, `CAM_CC_DRV_XO_CLK` 72
(`qcom,camcc-cliffs.h:81-82`); `GCC_CAMERA_AHB_CLK` 10
(`qcom,gcc-cliffs.h:20`). The UEFI HAL IDs (0x10048 / 0x1004f /
0x100ce) are a different numbering.

## Blocker 2 — SPMI arbiter: the kernel says there is NO arbiter clock

**`spmi-pmic-arb.c` requests no clock at all.** `grep clk` over the
whole file returns nothing. Its probe (line 1691) only ioremaps the
`core` / `obsrvr` / `chnls` register ranges and reads the VERSION
register from `core` (`readl_relaxed(core + PMIC_ARB_VERSION)`),
then selects the v1/v2/v3/v5/v7 ops by hardware version. No clock, no
regulator, no power domain, no interconnect. There is also no `spmi`
string anywhere in `gcc-cliffs.c` or `camcc-cliffs.c` — **no SPMI
clock exists in the Cliffs clock drivers**.

The live DTB agrees. `qcom,spmi@c42d000` (`chenfeng-live.dts`
lines 11897-11911):

```
compatible = "qcom,spmi-pmic-arb";
reg = <0xc42d000 0x4000   /* cnfg */
       0xc400000 0x3000   /* core */
       0xc500000 0x400000 /* chnls */
       0xc440000 0x80000  /* obsrvr */
       0xc4c0000 0x10000>; /* intr */
reg-names = "cnfg\0core\0chnls\0obsrvr\0intr";
```

No `clocks` property, no `power-domains`, no supplies. (A second
arbiter exists at `0xc432000`.) The PMIC children are PMK8550 @0,
PM8550VS @2/@3/@4/@6, PM8550VE @8 — matching the live-DTB PMIC set.

**This contradicts the working theory that "Loop 4's 0xa514
processing enables the arbiter clock".** In the kernel's model the
arbiter is assumed live — enabled by XBL before the kernel starts —
and needs no enable of any kind. The UEFI evidence still stands
(Loop 4 neutralized → first SPMI transfer faults at FAR 0xC751008,
chnls window, channel 0x251), so the real mechanism is something
else. Candidates, in order of plausibility:

1. A **shared AHB/CNOC bus clock** enabled as a side effect of the
   camera-clock enable (the 0x3edc HAL action enables more than the
   named CBCR — e.g. a parent/bus clock the arbiter's MMIO path
   needs). The kernel cannot confirm or deny this: the three clocks
   have no registered parents.
2. The arbiter's `cnfg`/`core` region needing an enable the HAL
   action performs (the kernel's first access is a read of the
   VERSION register at `core` base 0xC400000).
3. The fault being on the **PMIC side** (a PMIC not responding) rather
   than the arbiter itself.

Test that would settle it: do the three direct CBCR writes above
(CAMCC 0xADF3318/0xADF3314, GCC 0x126004) in UEFI without the
resolver, then attempt the SPMI transfer. If it works, the enabler
is one of those three CBCRs (or their side effects), and the
resolver can be bypassed entirely for this path. Note the kernel's
first arbiter access is a read of `core` — if UEFI reads `core`
fine, the arbiter is at least partly alive and only the channel
path is dead.

## Blocker 3 — UFS LUN NOT READY

**Init order in `ufs-qcom.c`.** `ufs_qcom_init` (line 3671): optional
core reset → register reset controller → get `"ufsphy"` PHY →
optional device-reset GPIO → bus registration → ref-clk control →
`vdd_hba` regulator notifier → parse `qcom,vddp-ref-clk` →
`phy_init(host->generic_phy)` (line 3753) → `ufs_qcom_init_lane_clks`
(3789). Power-up sequence (line 873): `phy_set_mode_ext` (HS-A/B;
non-G4 submode if `hw_ver.major < 0x4`) → `ufs_qcom_phy_power_on`
(line 840) → `phy_calibrate` → `ufs_qcom_select_unipro_mode`.
Link startup notify (line 1362) → post-change (line 673) with
`usleep_range(100, 200)` (line 733), `usleep_range(200, 210)` (805),
`usleep_range(1000, 1100)` (812). Per-hardware-version quirks
(lines 2533-2554): `UFSHCD_QUIRK_DELAY_BEFORE_DME_CMDS`,
`BROKEN_PA_RXHSUNTERMCAP`, `DME_PEER_ACCESS_AUTO_MODE`,
`BROKEN_INTR_AGGR`, `BROKEN_LCC`, `BROKEN_UFS_HCI_VERSION`,
`BROKEN_AUTO_HIBERN8`.

**No NOT READY handling exists in `ufs-qcom.c` itself** — grep finds
no "not ready" text. That handling lives in the generic `ufshcd`
core (not fetched here). But the sense bytes are unambiguous: sense
key 0x02 (NOT READY), ASC 0x04 / ASCQ 0x02 = "logical unit not
ready, initializing command required" — the standard SCSI "device
still initializing" response. The kernel's answer is to **wait and
retry through the init sequence, not assert**. The UEFI UFSDxe
asserts instead of retrying — the fix is a wait/retry (or making the
error non-fatal), not a clock or PHY change.

**The UEFI failure is timing, not clocks or PHY.** The live-DTB UFS
node (`ufshc@1d84000`, `chenfeng-live.dts` line 14673) lists 9
clocks (`core_clk`, `bus_aggr_clk`, `iface_clk`, `core_clk_unipro`,
`core_clk_ice`, `ref_clk`, `tx_lane0_sync_clk`, `rx_lane0_sync_clk`,
`rx_lane1_sync_clk`), and the UEFI driver evidently got the link up
— it received sense data back, which means the controller, PHY and
link all work and the device answered. The LUN simply had not
finished initializing when the driver probed it. (PHY driver:
`phy-qcom-qmp-ufs.c`, fetched; v4 PCS tables live in
`phy-qcom-ufs-qmp-v4.c`, not fetched. Live-DTB PHY is
`qcom,ufs-phy-qmp-v4-cliffs`.)

## Touch / panel (low priority — paths only)

- Synaptics TCM driver: **not present** in `drivers/input/touchscreen/`
  (117 entries, no synaptics/tcm file). It is out-of-tree / vendor
  location in this branch, not at the standard path.
- Panel DSI staging: `drivers/gpu/drm/msm/dsi-staging` does not exist
  in this branch (404). The panel node is in the proprietary DT
  (unavailable); the live DTB is the reference.
- Touch-firmware reference (not re-fetched): GitLab xiaomi-chenfeng
  vendor blobs hold `synaptics_spi_chenfeng.img`; the kernel package
  in the same group holds two stock Cliffs DTBs.
