# Device dossier: chenfeng — Xiaomi 14 Civi / Xiaomi Civi 4 Pro

Written 2026-12-06. Sources are linked per fact; "live DTB" means the
device tree pulled from the user's own phone
(`~/workspace/chenfeng-refs/chenfeng-live.dtb`, 803,852 bytes, pulled
2026-12-05). Where a public source and the live phone disagree, the
live phone wins and the conflict is flagged in §7.

## 0. Verdict: same device, one codename

**Confirmed.** Xiaomi Civi 4 Pro (China) and Xiaomi 14 Civi (India) are
the same hardware under codename **chenfeng**, differing only in model
number suffix (C = China, I = India), RAM/storage options, radio
bands, colours, charger-in-box and software region.

Evidence for the shared codename:

| Evidence | Source |
|---|---|
| PhoneDB lists "Codename: Xiaomi Chenfeng" for both 24053PY09C and 24053PY09I | https://phonedb.net/index.php?m=device&id=24083&c=xiaomi_mi_14_civi_5g_dual_sim_td-lte_in_512gb_24053py09i__xiaomi_chenfeng ; https://phonedb.net/index.php?m=device&id=23327&c=xiaomi_civi_4_pro_5g_premium_edition_dual_sim_td-lte_cn_512gb_24053py09c__xiaomi_chenfeng&d=detailed_specs |
| "Xiaomi Civi 4 Pro / 小米 14 Civi is known by the codename chenfeng" | https://xiaomiupdate.com/xiaomi-14-civi |
| Device self-report: MODEL 24053PY09I, PRODUCT `chenfeng_in` | https://specdeviceinfo.com/devices/xiaomi/24053py09i-113213/ |
| Stock ROM filenames share the codename: `chenfeng_images_…_16.0_cn_…` (China) and `chenfeng_in_global_images_…_16.0_in_…` (India) | https://mobileosupdates.com/hyperos/chenfeng/version/OS3.0.310.0.WNJCNXM ; https://www.gsmhelpful.com/2024/06/xiaomi-civi-4-pro-chenfeng-flash-file.html |
| Kernel source branch `chenfeng-u-oss` covers both | https://xdaforums.com/t/request-device-tree-for-xiaomi-14-civi-chenfeng-for-custom-rom-development.4697201/ |
| Live DTB model string: "Qualcomm Technologies, Inc. Chenfeng based on SM8635" | live DTB (this VM) |

## 1. Identity

| | Xiaomi Civi 4 Pro (China) | Xiaomi 14 Civi (India) |
|---|---|---|
| Model number | 24053PY09C | 24053PY09I |
| Codename | chenfeng | chenfeng |
| OEM ID | — | MZB0HD0IN (12/512), MZB0H0JIN (8/256) |
| Announced | 2024-03-21 | 2024-06-12 |
| Released / on sale | 2024-03-21 (sales from 2024-03-26) | 2024-06-20 |
| Launch price | 12/256 ¥2,999; 12/512 ¥3,299; 16/512 ¥3,599 | 8/256 ₹44,999; 12/512 ₹59,999 |
| Colours | Breeze Blue, Soft Mist Pink, Spring Wild Green, Starry Black (Starry Sky Black) | Cruise Blue, Matcha Green, Shadow Black |
| Status | First phone launched with Snapdragon 8s Gen 3 | India counterpart of the Civi 4 Pro |

Sources: GSMArena (14 Civi: https://www.gsmarena.com/xiaomi_14_civi-13056.php ;
Civi 4 Pro: https://fo.gsmarena.com/xiaomi_civi_4_pro-12888.php),
NotebookCheck launch prices
(https://www.notebookcheck.net/Xiaomi-releases-first-Snapdragon-8s-Gen-3-smartphone-with-up-to-16-GB-of-RAM.815589.0.html),
PhoneDB, GSMChoice
(https://www.gsmchoice.com/en/catalogue/xiaomi/civi-4-pro/?variant=38827).

**Limited Edition (India only):** Xiaomi 14 Civi Limited Edition, launched
2024-07-29, "Panda Design" dual-tone (black mirror glass + vegan leather),
colours Aqua Blue / Hot Pink / Panda White, single config 12 GB + 512 GB,
₹48,999 at launch (₹45,999 effective with bank/exchange offers). Same
specs as the standard 14 Civi. Later listed at ₹59,999 and discontinued.
Sources: https://www.gadgets360.com/mobiles/news/xiaomi-14-civi-limited-edition-panda-design-price-in-india-launch-sale-date-specifications-6213400?from=gha ;
https://thesynap.com/phones/xiaomi-14-civi-limited-edition/.

Dimensions/weight: 157.2 × 72.77 × 7.45 mm (7.5 mm or 7.8 mm by finish),
177.6–179.3 g. Glass front (Gorilla Glass Victus 2), glass back or silicone
polymer (eco-leather) back, aluminium frame. Nano-SIM + Nano-SIM, no microSD.
Sources: GSMArena (both pages above); PhoneDB.

## 2. Full hardware specs

### Platform

| Item | Value |
|---|---|
| SoC | Qualcomm SM8635 Snapdragon 8s Gen 3, 4 nm (TSMC N4P) |
| CPU | Octa-core: 1× Cortex-X4 @ 3.0 GHz + 4× Cortex-A720 @ 2.8 GHz + 3× Cortex-A520 @ 2.0 GHz |
| GPU | Adreno 735 |
| RAM | LPDDR5X, 4200 MHz (4266 MHz per PhoneDB), 4-channel |
| Storage | UFS 4.0, no microSD |
| RAM/storage options | China: 12/256, 12/512, 16/512. India: 8/256, 12/512. (DevCheck also observes 12/256 and 16/512 in the wild) |
| OS at launch | Android 14, HyperOS 1.0. Update promise: 4 years OS, 5 years security |
| Chip ID | `soc0/chip_id = SM_PALAWAN`; DTB `compatible = "qcom,cliffs"`; `qcom,msm-id = 0x266` (614); `qcom,board-id = 0x08 0x00` (live DTB) |

Sources: GSMArena; PhoneDB; https://specdeviceinfo.com/devices/xiaomi/24053py09i-113213/
(CPU revision r0p1, GPU 3.2 V@0762.30); https://xiaomiupdate.com/xiaomi-14-civi.

### Display

| Item | Value |
|---|---|
| Size / type | 6.55″ AMOLED, 68B colours, quad-curved, 20:9 |
| Resolution | 1236 × 2750 (~460 ppi) |
| Refresh | 120 Hz adaptive (live DTB: 120/90/60 Hz modes); touch sampling 240 Hz |
| Brightness | 3000 nits peak (GSMArena measured 1441 nits max) |
| HDR | Dolby Vision, HDR10+, HLG |
| Protection | Corning Gorilla Glass Victus 2 |
| Panel | **Maker not named in any public spec source.** Live DTB has a `qcom,mdss_dsi_sharp_qhd_plus_dsc_cmd` node ("Sharp qhd cmd mode dsi panel") and the active node `qcom,mdss_dsi_n9_42_02_0a_p2_dsc_cmd` ("xiaomi n9 42 02 0a cmd mode dsc dsi panel"), DSC 1.2, 8 bpp, 10 bpc, slice 618×50. No LTPO (GSMArena review) |

Sources: GSMArena + GSMArena review (https://www.gsmarena.com/xiaomi_14_civi-review-2740.php);
live DTB.

### Cameras (Leica)

| Camera | Spec |
|---|---|
| Rear main (wide) | 50 MP, f/1.6, 25 mm, 1/1.55″, 1.0 µm, PDAF, OIS — **OmniVision "Light Hunter 800" (OV50E family; PhoneDB lists module OmniVision OVX8000)** |
| Rear telephoto | 50 MP, f/2.0, 50 mm, 0.64 µm, PDAF, 2× optical zoom — **Samsung S5KGD2** (per GSMChoice) |
| Rear ultrawide | 12 MP, f/2.2, 15 mm, 120°, 1.12 µm — sensor model not found in public sources |
| Front dual | 32 MP wide, f/2.0, 26 mm, 1/2.8″, 0.8 µm, AF + 32 MP ultrawide, f/2.4, 100°, 1/2.8″ — sensor models not found in public sources |
| Video | Rear 4K@24/30/60, 1080p@30/60/120/240/960, 720p@1920, HDR10+, gyro-EIS; front 4K@30, 1080p@30/60 |

Sources: GSMArena; https://www.gsmchoice.com/en/catalogue/xiaomi/civi-4-pro/?variant=38827
(telephoto S5KGD2, main OV50 Light Hunter 800);
https://xiaomiupdate.com/xiaomi-14-civi.

### Battery, charging, audio

| Item | Value |
|---|---|
| Battery | Li-Po 4700 mAh (rated 4600 mAh), non-removable; no wireless charging |
| Charging | 67 W wired, PD 3.0, 100% in ~40 min; 67 W charger in the box (China; India box also ships the 67 W charger per launch coverage) |
| Speakers | Stereo, Dolby Atmos; **Awinic AW882xx smart PA ×2** (live DTB: `aw882xx_smartpa@34/@35`, `awinic,aw882xx_smartpa`) |
| Audio | 24-bit/192 kHz Hi-Res, Hi-Res wireless; no 3.5 mm jack |
| Haptics | Linear motor (X-axis, per launch coverage) |

Sources: GSMArena; live DTB.

### Sensors, biometrics, connectivity

| Item | Value |
|---|---|
| Fingerprint | Under-display **optical**, **Goodix** — live DTB: `goodix-berlin@0`, `fingerprint_goodix` (`goodix,fingerprint`) |
| Sensors | Accelerometer + gyroscope **Bosch BMI26x**, magnetometer **QST QMC630x**, ALS/PS **Sip1328** (device self-report); proximity, compass, flicker sensor |
| Wi-Fi | Wi-Fi 6 (802.11 a/b/g/n/ac/ax), dual-band; China listing also shows 6 GHz (Wi-Fi 6E). Chip **Qualcomm WCN6750** (live DTB: `bt_wcn6750`, `qcom,wcn6750-bt`; WLAN via QMI, `wlan_msa_region@a6400000`) |
| Bluetooth | 5.4, A2DP, LE, aptX/LDAC (India listing) |
| NFC | Yes — live DTB has an `nfc` node with `nfc_irq`; device self-report: `qcom,sn-nci` (NXP SN-series) |
| Positioning | GPS, GLONASS, Galileo, BeiDou, NavIC |
| USB | USB Type-C 2.0, OTG |
| IR blaster | Yes |
| SIM | Dual Nano-SIM, dual standby; no eSIM |
| 5G bands — India (24053PY09I) | n1, n3, n5, n8, n28, n40, n41, n78 SA/NSA; 4G 1, 3, 5, 8, 28, 40, 41 |
| 5G bands — China (24053PY09C) | n1, n3, n5, n8, n28, n38, n40, n41, n48, n66, n77, n78 SA/NSA; 4G 1, 3, 4, 5, 8, 18, 19, 26, 28, 34, 38, 39, 40, 41, 42, 48, 66; CDMA 800 / CDMA2000 |

Sources: GSMArena (both pages);
https://specdeviceinfo.com/devices/xiaomi/24053py09i-113213/ (sensors,
`synaptics_tcm_spi`, `wcn6750`, `qcom,sn-nci`, `goodix_fp`, `aw882xx_smartpa`);
live DTB.

### Benchmarks (GSMArena tested, 14 Civi)

AnTuTu v10: 1,530,876. GeekBench v6: 5,352. 3DMark Wild Life Extreme: 3,311.
Display 1441 nits max. Loudspeaker −26.6 LUFS (Good). Battery active use
11:36 h. Source: https://www.gsmarena.com/xiaomi_14_civi-13056.php.

## 3. Port-relevant hardware details (live-DTB-confirmed)

These are the chips the iOS port actually has to drive. All from the live
DTB unless noted.

| Part | Live-DTB evidence | Notes |
|---|---|---|
| SoC | `model = "Qualcomm Technologies, Inc. Chenfeng based on SM8635"`, `compatible = "qcom,cliffs-mtp", "qcom,cliffs", "qcom,mtp"` | SM8635 = "Cliffs"; same SoC as POCO F6 / Redmi Turbo 3 (peridot) |
| Display panel | Active node `qcom,mdss_dsi_n9_42_02_0a_p2_dsc_cmd` ("xiaomi n9 42 02 0a cmd mode dsc dsi panel"), `dsi_cmd_mode`, DSC 1.2, 1236×2750 @120/90/60; second node `qcom,mdss_dsi_sharp_qhd_plus_dsc_cmd` also present | Bootargs select the n9 node (`msm_drm.dsi_display0=…n9_42_02_0a_p2_dsc_cmd`). Panel vendor is Sharp by the second node's name, but no public source names the maker — treat as "Sharp (DTB-indicated), unconfirmed publicly" |
| Splash framebuffer | `0xE3940000`, size `0x2B00000` (verified live) | Used by BootShim marker paints |
| Touch | `synaptics_tcm@0`, `compatible = "synaptics,tcm-spi"`, test-limit file `chenfeng_limit_S3905S.csv` | **Synaptics S3905S**, SPI mode 0; NOT peridot's Focaltech. Touch firmware `synaptics_spi_chenfeng.img` exists in the vendor blobs (GitLab group) |
| UFS | `ufshc@1d84000` (`qcom,ufshc`); PHY `ufsphy_mem@1d80000` (`qcom,ufs-phy-qmp-v4-cliffs`) | UFS 4.0; chip maker not in DTB or public sources (unknown). GPT: userdata sda31, start 19,496,960, size 1,009,532,888 sectors; disk 1,029,029,888 sectors = 526,863,302,656 bytes (measured live) |
| PMICs | SPMI arbiter `qcom,spmi@c42d000` (`qcom,spmi-pmic-arb`, chnls 0xC500000–0xC900000); children `qcom,pmk8550@0`, `qcom,pm8550vs@2/@3/@4/@6`, `qcom,pm8550ve@8`; regulators `pmic5-*`; `pm8010m_l1` | Main PMIC **PM8550** (+ PMK8550 companion, PM8010). Second SPMI arbiter at `0xc432000`. This is the bus our UEFI SPMI fault hits (FAR 0xC751008 = channel 0x251) |
| Fingerprint | `goodix-berlin@0`, `fingerprint_goodix` | Goodix "Berlin" family, optical under-display |
| Wi-Fi / BT | `bt_wcn6750` (`qcom,wcn6750-bt`); WLAN QMI + `wlan_msa_region@a6400000` | Qualcomm WCN6750 (FastConnect 6700 family) |
| NFC | `nfc` node, `nfc_irq`; self-report `qcom,sn-nci` | NXP SN-series via QCOM SN-NCI |
| Audio PA | `aw882xx_smartpa@34/@35` (`awinic,aw882xx_smartpa`) | Awinic AW882xx ×2 |
| Memory | 12 GB LPDDR5X on the user's unit (`ddr_size = 0x0c`); 512 GB UFS | User's unit: 12/512, serial `<serial>`, slot a active |
| Modem | Integrated in SM8635 (X75-class modem per Qualcomm's 8s Gen 3 brief) | No separate modem chip; modem firmware in stock ROM |

## 4. Software / firmware

- **Shipped:** Android 14, HyperOS 1.0. **Current (Nov 2026):** HyperOS 3
  (OS3), Android 16. Latest India build OS3.0.304.0.WNJINXM (2026-11-14,
  security patch 2026-09-01, fastboot 7.3 GB / recovery ~6.0–6.4 GB);
  latest China build OS3.0.310.0.WNJCNXM (2026-10-27). EOL 2028-05-28.
  The user's live phone was on OS3.0.5.0.WNJCNXM (Android 14, India) when
  the DTB was pulled 2026-12-05.
  Sources: https://mobileosupdates.com/hyperos/chenfeng/version/OS3.0.304.0.WNJINXM ;
  https://www.gsmhelpful.com/2024/06/xiaomi-civi-4-pro-chenfeng-flash-file.html ;
  https://xiaomiupdate.com/xiaomi-14-civi.
- **ROM sources:** official Recovery / Fastboot / OTA ROMs are served from
  Xiaomi's servers and mirrored at xiaomiupdate.com, mobileosupdates.com,
  gsmhelpful.com, ximitime.com. Fastboot ROM flashes with Mi Flash Tool and
  wipes data; Recovery ROM installs from the Updater app. Always match
  codename `chenfeng` before flashing; China (`_cn_`) and India/Global
  (`_in_` / `chenfeng_in_global`) packages are different files.
- **Kernel source:** Xiaomi's official repo `MiCode/Xiaomi_Kernel_OpenSource`,
  branch **`chenfeng-u-oss`** (Android 14, kernel 6.1.118-android14-11).
  The branch exists across MiCode repos (e.g. `vendor_qcom_opensource_audio-kernel`
  has `refs/heads/chenfeng-u-oss` per the GitHub API). Device self-report
  kernel strings: `6.1.118-android14-11-ga3b9c44908dd-ab13320413` and
  `6.1.118-android14-11-gca0ef6d17716-ab13624819`.
  Sources: XDA thread below; https://deepwiki.com/MiCode/Xiaomi_Kernel_OpenSource ;
  https://specdeviceinfo.com/devices/xiaomi/24053py09i-113213/.
- **Bootloader unlock — the important quirk:** under HyperOS, **China
  units (Civi 4 Pro, CNXM) cannot be officially unlocked at all** — Xiaomi
  closed unlocking for mainland-China devices. **India/Global units (INXM)
  can**, via the Xiaomi Community app (apply for permission, daily quota
  resetting 00:00 Beijing time, account 30+ days old, 1 device per year
  per some guides / up to 3 devices per account) + Mi Unlock tool
  (Windows) + bind account to device + wait (15 days / 168 h historically).
  For a China unit the only route is a third-party paid service. XDA, on
  chenfeng specifically: "For CN devices released with hyperOS like the
  Xiaomi Civi 4 Pro (chenfeng), use a third-party paid service."
  The user's unit is the India model and is already unlocked.
  Sources: https://xiaomifirmware.com/guides-and-tips/unlock-bootloader-xiaomi-hyperos/ ;
  https://www.mi.com/uk/support/faq/details/KA-07238/ ;
  https://xdaforums.com/t/all-in-one-xiaomi-14-houji-unlock-bootloader-root-flash-twrp-flash-rom.4659853/post-89707835 ;
  http://drfone.wondershare.com/android-xiaomi/how-to-unlock-the-bootloader-on-xiaomi-phone-under-hyperos.html.
- **Root:** Magisk v31.1 / KernelSU v3.3.1 patches are distributed alongside
  the stock ROMs (mobileosupdates). The user's phone is rooted (live DTB
  was pulled from it).
- **Partition layout:** no official published layout found. Measured live:
  userdata is sda31 (start 19,496,960, 1,009,532,888 sectors) on a
  1,029,029,888-sector (512 GB) disk. The LineageOS device tree's
  `proprietary-firmware.txt` lists the stock firmware partitions
  (abl, uefi, xbl_config, devcfg, tz, hyp, …) as an extraction list
  (GitLab group, see §5). The stock ZestOS ROM used for this port contains
  all firmware partitions (65 files).

## 5. Community

- **XDA:** one main thread — "[ Request ] for helping in chenfeng device
  tree and custom rom development" (Oct 10, 2024, 14 replies):
  https://xdaforums.com/t/request-device-tree-for-xiaomi-14-civi-chenfeng-for-custom-rom-development.4697201/ .
  State as of that thread: no custom ROM available, no stable device/common
  tree; **peridot (POCO F6, same SM8635) suggested as the starting base**;
  UDFPS (under-display fingerprint) not working; sources said to be on
  Telegram. No TWRP thread for chenfeng found.
- **Telegram — Xiaomi 14 CIVI Updates** (https://t.me/Xiaomi_14_Civi_Updates,
  267 subscribers, "Xiaomi 14 civi Official Community", discussion
  @xiaomi14civiglobal): the active community, checked 2026-12-06.
  **Unofficial AOSP ROMs exist and boot** — VoltageOS v6.1 (Android 17,
  26/09/2026), PixelOS v17.0 (Android 17, 28/09/2026), AxionOS v2.8
  (Android 16, 28/09/2026), all by **@xeon_man**, with Leica camera
  fully working, VoNR, VoIP audio, Dolby fixes. Also **YuzuKernel Gen 2**
  (GKI 6.1.138, KernelSU / KernelSU Next) and ongoing device-tree
  updates (HDR/auto brightness, VoNR, camera allowlist, Sept 2026).
  Credits: @OptimusAlchemist, @xeon_man (further development),
  @SMGREBORN (base trees). **Correction 2026-12-06:** this supersedes
  the Oct 2024 XDA state of 'no custom ROM available'. Note: @xeon_man
  is also the builder of the ZestOS ROM used as this port's firmware
  donor — the same person maintains both the stock-based ROM and the
  AOSP ROMs. What remains true: no *official* LineageOS, no TWRP.
- **GitLab — https://gitlab.com/xiaomi-chenfeng** (surveyed 2026-12-06,
  §6.61 of the build log; not re-surveyed here): 11 repos, all
  LineageOS/Android trees — `android_device_xiaomi_chenfeng`
  (LineageOS device tree, `lineage-23.2`), `android_device_xiaomi_chenfeng-kernel`
  (prebuilt kernel + two stock Cliffs DTBs), `vendor_xiaomi_chenfeng`
  (proprietary blobs incl. Adreno GPU + Synaptics touch firmware),
  `android_hardware_xiaomi-chenfeng`, `android_device_xiaomi_chenfeng-miuicamera`,
  `vendor_xiaomi_chenfeng-miuicamera`, `device_xiaomi_chenfeng-OFRP`
  (OrangeFox recovery tree, `fox_14.1`), `hardware_dolby`,
  `viper4androidfx`, `local_manifests`, `welcome`. No kernel source repo,
  no UEFI repo, no firmware repo. No ClockDxe/NPA/SPMI/EDK2 code anywhere.
- **LineageOS:** NOT officially supported. GetDroidTips lists both Civi 4
  Pro and 14 Civi in its LineageOS 22 unofficial device list
  (https://www.getdroidtips.com/download-lineageos-22/) but no verified
  working build was found; the GitLab trees are `lineage-23.2`. The
  trees are, however, the base trees (@SMGREBORN) for the unofficial
  AOSP ROMs above, which do boot — so "trees exist, no confirmed
  booting build" is no longer accurate; it is "unofficial ROMs boot,
  no official LineageOS".
- **Recovery:** OrangeFox Recovery exists for chenfeng (listed for both
  Civi 4 Pro and 14 Civi at
  https://www.droidthunder.com/download-orangefox-recovery-for-xiaomi/ ;
  OFRP tree in the GitLab group). **No official TWRP build found** for
  chenfeng.
- **iOS / Darwin / HakiOS:** **no public chenfeng iOS port exists.**
  Searches for "chenfeng iOS/Darwin/HakiOS" return only the general
  HakiOS/UniXNU work on other phones: sweet (Redmi Note 10 Pro, SM7325,
  iOS 16), redwood (POCO X5 Pro, SM7325), apollo (Mi 10T, SM8250, UniXNU),
  dada (Xiaomi 15, SM8750, iOS 26 arm64e). UniXNU has a device page for
  peridot (Redmi Turbo 3 / POCO F6, SM8635, iPadOS 17.7.11 — firmware
  device-verified, kernel mounts real APFS from UFS userdata as of
  2026-11-15: https://unixnu.com/devices/peridot-walymt) but **no chenfeng
  page**. Our chenfeng port is the first public attempt.
  Sources: https://unixnu.com/devices/peridot-walymt ;
  https://unixnu.com/devices/apollo ;
  https://github.com/superboyyy/hakios-arm64e-dada.

## 6. China vs India — differences that matter

| Area | Civi 4 Pro (China, 24053PY09C) | 14 Civi (India, 24053PY09I) | Matters for the port? |
|---|---|---|---|
| Codename / firmware | chenfeng, CNXM ROM, no Google services | chenfeng, INXM ROM, Google services | Same codename, different ROM files; both usable as firmware donors, but keep them straight |
| RAM / storage | 12/256, 12/512, 16/512 | 8/256, 12/512 | 16 GB option is China-only; our 12 GB unit is the common config |
| Radio bands | 4G: 17 bands incl. 34/38/39/42/48/66; 5G: 12 bands incl. n38/n48/n66/n77 | 4G: 7 bands (1/3/5/8/28/40/41); 5G: 8 bands (n1/3/5/8/28/40/41/78) | Only if cellular is ever brought up; irrelevant to boot |
| CDMA | Yes (CDMA 800 / CDMA2000 1x) | No | No |
| Colours | Breeze Blue, Soft Mist Pink, Spring Wild Green, Starry Black | Cruise Blue, Matcha Green, Shadow Black (+ Panda Limited Edition) | No |
| Charger in box | 67 W | 67 W | No |
| Bootloader unlock | **Officially impossible** (HyperOS closed CN unlock) | Possible via Community app + Mi Unlock | **Yes — decisive.** Only an India/global unit (or a paid-unlocked China unit) can be used for this port |
| Cameras / display / battery / SoC | Identical (same sensors, same panel, same 4700 mAh, same SM8635) | Identical | No — one board definition covers both |
| Price | From ¥2,999 | From ₹44,999 | No |

Note on conflicting sources: versus.com/cashify list a few dubious
"differences" (aptX/LDAC, 4K60 vs 4K30, AOD) that contradict GSMArena,
which lists identical camera/video specs for both. GSMArena is treated as
authoritative here; the differences above are the ones with primary-source
support. The 4K60 question is unresolved in public sources and irrelevant
to the port.

## 7. Cross-check against the live phone

| Public claim | Live phone | Result |
|---|---|---|
| Codename chenfeng | DTB model "Chenfeng based on SM8635"; bootargs `swinfo.fingerprint=chenfeng:14/OS3.0.5.0.WNJCNXM` | ✓ confirmed |
| SM8635, Adreno 735 | `qcom,cliffs`, `qcom,msm-id = 0x266` | ✓ confirmed |
| 1236×2750 @120 Hz | n9 panel node: width 0x4d4 (1236), height 0xabe (2750); framerates 120/90/60 | ✓ confirmed |
| Sharp panel | DTB has a `sharp_qhd_plus_dsc_cmd` node, but the **active** node (bootargs `dsi_display0`) is the Xiaomi `n9_42_02_0a_p2_dsc_cmd` node | ⚠ nuance, not a conflict: a Sharp panel definition is present, the active driver node is Xiaomi's n9. Panel vendor remains "Sharp (DTB-indicated), unconfirmed publicly" |
| Synaptics touch | `synaptics,tcm-spi`, limit file `chenfeng_limit_S3905S.csv` | ✓ confirmed (S3905S) |
| Goodix fingerprint | `goodix-berlin@0`, `goodix,fingerprint` | ✓ confirmed |
| WCN6750 Wi-Fi/BT | `bt_wcn6750`, `qcom,wcn6750-bt` | ✓ confirmed |
| AW882xx audio | `aw882xx_smartpa@34/@35` | ✓ confirmed |
| UFS 4.0 | `ufshc@1d84000`, PHY `qcom,ufs-phy-qmp-v4-cliffs` | ✓ confirmed (controller/PHY; chip maker unknown) |
| PMIC | Public sources don't name it; DTB: PM8550 family (PMK8550, PM8550VS ×4, PM8550VE) + PM8010 | ✓ resolved from DTB (new fact) |
| 12 GB / 512 GB unit | `ddr_size = 0x0c`; 512 GB disk measured | ✓ confirmed (user's unit) |
| Display "6.55 inch" (spec sites) vs "6.5 inch" (PhoneDB) | Panel is 1236×2750, 460 ppi; diagonal ~6.55″ by GSMArena's math | Minor: spec sites round differently; use 6.55″ |

No public claim was overturned by the live phone. Two public-source gaps
were filled from the DTB: the PMIC set (PM8550 family + PM8010) and the
exact panel node/DSC parameters.

## 8. What matters for the iOS port

1. **One board covers both launches.** Same codename, same SoC, same
   panel, same cameras, same PMICs — a single chenfeng board definition
   works for China and India units. Only the unlock path and the ROM
   files differ.
2. **Use an India unit.** A China unit cannot be officially bootloader
   unlocked under HyperOS; the India unit can. The user's unit is the
   India 12/512 model, already unlocked — the right unit for this port.
3. **Same SoC as peridot, different everything else.** SM8635 (Cliffs)
   is shared with POCO F6 / Redmi Turbo 3, which is why the peridot
   UniXNU profile, Mu-Silicium peridotPkg and the iPadOS 17.7.11 profile
   are the correct starting point. But the panel (Sharp/n9 DSC cmd,
   1236×2750), touch (Synaptics S3905S, not Focaltech), cameras (Leica
   triple + dual 32 MP front), fingerprint (Goodix Berlin) and the
   exact PMIC set are chenfeng-specific — they are later bring-up items,
   not shared with peridot.
4. **Panel is already working.** The splash framebuffer at 0xE3940000
   and the DSC command-mode panel are proven by the marker paints and
   the readable dispatch log. No LTPO — simpler than peridot's panel in
   that respect.
5. **Touch is the known divergence.** Synaptics S3905S over SPI
   (`synaptics,tcm-spi`); peridot's Focaltech work does not transfer.
   Touch firmware (`synaptics_spi_chenfeng.img`) exists in the GitLab
   vendor blobs for later.
6. **Storage is UFS 4.0 on `ufshc@1d84000`** with a QMP v4 Cliffs PHY.
   The UEFI UFSDxe LUN-not-ready assert (§6.67) is a firmware-init
   problem, not a hardware one — Android boots this UFS fine.
7. **PMICs are PM8550 family + PM8010 on SPMI arbiter `0xc42d000`.**
   The UEFI SPMI fault (FAR 0xC751008, channel 0x251) is on this arbiter;
   the PMICs themselves are standard SM8650-family parts.
8. **Kernel source exists** (`chenfeng-u-oss`, 6.1.118-android14) and
   the stock firmware is downloadable — both are the reference for any
   register-level question (clocks, panel timings, UFS init) that the
   closed UEFI drivers don't answer.
9. **Help exists, but only on the Android side:** unofficial AOSP ROMs
   exist and boot (VoltageOS / PixelOS / AxionOS, Sept 2026, via the
   Telegram community above), built on the GitLab device trees, with
   Leica camera working. What is still missing: official LineageOS,
   TWRP, and any iOS/Darwin port — ours is still the first public
   iOS attempt. For chenfeng-specific answers the sources are now the
   stock ROM, the kernel source, the live phone, and the AOSP
   community's device trees and kernel (YuzuKernel) — the AOSP trees
   are a live reference for panel, touch, camera and audio bring-up.
10. **The unlock wall protects the user base but not us:** any future
    tester with a China unit will need a paid unlock; India units are
    the only straightforwardly usable ones.

---
*Dossier compiled 2026-12-06 from the sources linked inline. Public
spec aggregators disagree on minor points (colours, 4K60, exact
weights); GSMArena + the live DTB were treated as authoritative and
conflicts are noted where they matter.*
