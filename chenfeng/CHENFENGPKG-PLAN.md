# chenfengPkg plan — Mu-Silicium UEFI port for chenfeng (SM8635)

Date: 2026-12-05 10:41 IST. Status: PLAN ONLY. Nothing has been created
inside the Mu-Silicium checkout and no firmware build has run.

## Why this file exists

`./unixnu build firmware` fails with `the firmware needs a Mu-Silicium
checkout: --uefi DIR`. The user (2026-12-05 10:35 IST) asked to attempt
the port rather than stop at it, on the grounds that peridot and chenfeng
share almost all hardware.

Mu-Silicium was cloned 2026-12-05 10:41 IST to
`~/workspace/hakios-chenfeng/peridot-chenfeng/Mu-Silicium/` (repo
Project-Silicium/Mu-Silicium, branch main, HEAD 147965d). It contains
`Platforms/Xiaomi/peridotPkg` (11 files) — the template for chenfengPkg.

## Execution-risk hold (read first)

The Mu-Silicium checkout failed an execution-risk check when the clone
result was delivered (2026-12-05 ~10:41 IST). Until the user explicitly
approves processing it — the same way he approved running UniXNU code on
2026-12-05 04:22 IST — the following are NOT permitted:

- creating `Platforms/Xiaomi/chenfengPkg` inside the checkout (copying
  peridotPkg files into it),
- running `git submodule update` inside it (Common/Mu,
  Common/Mu_OEM_Sample, Silicium-ACPI, openssl are all uninitialized),
- running `./unixnu build firmware --uefi ../Mu-Silicium`,
- pointing `local.toml` `uefi` at it.

Plain reading of its files (done for this plan) is allowed. This file
contains no Mu-Silicium code — only file paths and a change list in prose.

## What peridotPkg consists of (11 files)

- `peridot.dsc`, `peridot.fdf`, `peridot.dec`
- `DeviceBuild.py` (stuart flow; UniXNU does not use it — the UniXNU
  firmware step runs `build -p <dsc>` directly)
- `Include/APRIORI.inc`, `Include/DXE.inc`, `Include/RAW.inc`
- `Library/ConfigurationMapLib/ConfigurationMapLib.{c,inf}`
- `Library/MemoryMapLib/MemoryMapLib.{c,inf}`
- Plus the board config `Resources/Configs/peridot.toml` (FD base/size,
  boot-image header parameters).

The SoC support is shared, not per-device: the DSC includes the
`PalawanPkg` (SM8635) include from `Silicon/Qualcomm/PalawanPkg/`, which
exists in this checkout. The ACPI tables referenced by the DSC live in
the Silicium-ACPI submodule (`peridot/AcpiTables.inf`); that submodule
is not initialized here, and whether it has any chenfeng entry is
unknown until it is fetched.

## Change list: peridotPkg -> chenfengPkg

1. Copy the package directory to `Platforms/Xiaomi/chenfengPkg` and
   rename every peridot reference (DSC/FDF/DEC names, output directory,
   DeviceBuild.py package/scope/name strings).
2. Fresh GUIDs: the DSC platform GUID and the FDF FV name GUID must be
   newly generated, never copied from peridot.
3. DSC SMBIOS strings: manufacturer stays Xiaomi; model/retail model /
   board model become Xiaomi 14 Civi / chenfeng.
4. DSC framebuffer dimensions: peridot uses its panel resolution; chenfeng
   must use its own panel resolution (6.55" AMOLED, 1236x2750 per the
   device spec). TODO(verify) against the framebuffer the chenfeng
   bootloader actually sets up — the panel driver is not in this package
   (USE_CUSTOM_DISPLAY_DRIVER = 0; display comes from the bootloader's
   simple framebuffer).
5. DSC SoC type stays SM8635; system memory base stays 0x80000000.
   CPU core count 8 is verified from the chenfeng DTB.
6. MemoryMapLib: ONE reservation is verified from the chenfeng DTB —
   SMEM at 0x81D00000, size 0x200000, exactly matching peridot's entry.
   Every other reservation (XBL_DT, AOP, PIL_Reserved, FD_Reserved,
   UEFI_FD, UEFI stack/heap regions, Display_Demura, Display_Reserved,
   TZApps_Reserved, register regions) is TODO(verify) against the live
   chenfeng FDT / XBL memory map. Peridot's map is the starting
   hypothesis only: same SoC, same vendor boot chain, but the display
   reserved regions are the most suspect because the panel differs, and
   a wrong reservation can overlap live firmware. Do not ship a map
   that has not been checked against chenfeng evidence.
7. ConfigurationMapLib: mostly SoC-level entries; the SD-card GPIO
   configs, download-cookie address and similar board-level entries are
   TODO(verify). CPU count 8 verified from the DTB.
8. New `Resources/Configs/chenfeng.toml`: FD base/size start as
   peridot's documented values (from the earlier UniXNU-peridot
   investigation: FD loads at 0xA7100000, size 0x300000) as a hypothesis,
   TODO(verify) for chenfeng. Note: the header version in that config
   file is for the stock Mu-Silicium firmware boot; the UniXNU bootimg
   step uses its own defaults (header_version 0, pagesize 4096), so a
   different value there is not a contradiction.
9. FDF: the commented-out FdtBlob section stays commented — the FDT
   comes from the bootloader handoff, not the firmware volume, same as
   peridot.
10. ACPI: check the Silicium-ACPI submodule for a chenfeng entry once
    it is fetched. If none exists, the ACPI tables are a separate new
    porting item; the firmware build cannot complete without them
    (the DSC references them).

## Wiring (after approval)

1. `chenfeng/local.toml`: uncomment and set `uefi = "../Mu-Silicium"`.
2. `./unixnu build firmware -D ../UniXNU-chenfeng -j1 --ipsw <ipsw>`
   (the build initializes the listed submodules itself).
3. First boot test is UEFI-only: `fastboot boot Mu-chenfeng.img`,
   expect the Silicium menu. RAM only, never flash.

## Still blocked after chenfengPkg (independent of firmware)

- **userdata GPT geometry**: `first_lba`/`last_lba` are 0x0 in
  board.toml. The userdata build already failed on this (2026-12-05):
  image 9,382,658,048 bytes (8.74 GiB) vs a 4096-byte partition.
  Measure the real userdata partition on chenfeng first; the 16 GiB
  fastboot getvar discrepancy is still unresolved. Never copy
  peridot's LBAs.
- **unique chip id (platform seed)**: `./unixnu build payload` fails
  without `--unique-chip-id HEX` / `UNIXNU_UNIQUE_CHIP_ID`. Per
  peridot's docs it "must come from the device at build time and must
  not be reused across boards" — but no doc says how to read it off a
  phone. Open question: is it hardware-derived (and if so, from what
  identifier?) or a generated-and-recorded per-device seed? Do not
  invent one.
- **ADT memory constraint**: peridot's docs say `payload.dram_size`
  must equal the hardware memory node's size cell (0x300000000 for
  12 GiB); chenfeng board.toml currently has 0x80000000 (the 2 GiB
  owned window). The chenfeng DTB memory reg is all zero, so this
  needs resolving at payload time.
- **bootimg** needs the firmware FD plus the payload; it cannot run
  until both exist.
