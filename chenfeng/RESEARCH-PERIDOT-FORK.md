# Research: slayedkaito/xnu-kernel-peridot-amiaxf (peridot-2.3.4) — docs + code survey

Surveyed 2026-12-06 (VM only, read-only). Repo: https://github.com/slayedkaito/xnu-kernel-peridot-amiaxf,
branch/tree `peridot-2.3.4` (tree sha `f393a2659c05ef3647621724afdba086b803700f`, 1034 entries).
Purpose: find anything useful for the chenfeng boot problem — our 64 MiB FAT payload
(`EFI/UniXNU/unixnu.toml` + `Payloads/kernel.macho`) is not found by the UniXNU RamDisk driver:
the DTB `/chosen` initrd-start (`0xB5E47000`) points at the stock vendor ramdisk (GKI device,
stock boot.img v4 with `ramdisk_size=0`), and a scan of all HOB-described RAM regions (build 37)
found no FAT payload anywhere, so the menu shows "built-in configuration" / "no boot entry found".

## Coverage

- `docs/` — 51 `.md` files. Read in full: `uefi-boot.md`, `dual-boot.md`, `u-boot.md`,
  `install.md`, `install-safe.md`, `getting-started/phone.md`, `driver-review/loader.md`,
  `porting/index.md`, `porting/repositories.md`, `devices/index.md`, `devices/redwood.md`,
  `devices/qemu.md`. The other 38 were keyword-swept for `ramdisk|initrd|vendor_boot|unixnu.toml|
  payload|ABL|fastboot|peridot|0xF0000000|PAYLOAD_BASE|chenfeng` and the matching sections read.
  (`ru/notes.md` is 473 KB; swept by grep, not read line by line. `ru/metal.md`, `air.md` same.)
- Root: `README.md` (full), `AGENTS.md` (full), `Makefile` (relevant targets), `xl` (full),
  `mkxnuimg.py` (full), `devices/manifest.conf` (full).
- Code: `devices/peridot/` (all files), `devices/peridot/prebuilt/mkbootimg.py` (full, AOSP),
  `xnuloader/loader.c` (payload/memory/USB sections + `efi_main`, ~4135 lines, not every line),
  `xnuloader/mkpayload.py` (full), `tools/mkubootimg.py` (full), `drivers/core/hakios.board.c`
  (full), `xnu/files/bsd/sys/hakios.board.h` (full).
- Not read: the rest of `drivers/` (80 files), `xnu/` (110), `hakios-metal/` (238), `wifi/` (38),
  `userland/` (176), `tools/` (177) beyond the files above — out of scope for the boot problem.
- Binaries noted, not executed: `devices/peridot/prebuilt/SILICIUM_UEFI.fd` (3,145,728 B =
  `FD_SIZE 0x300000`), `devices/peridot/prebuilt/peridot.dtb` (710,660 B),
  `devices/peridot/prebuilt/BootShim.bin` (176 B), `prebuilt/loader.efi` (66,048 B).

## 1. Device identification: fork vs source — the fork IS peridot

- The fork is maintained by **amiaxf** (`slayedkaito` on GitHub). "amiaxf" is the maintainer's
  name, **not a device**. The fork's device is **POCO F6 / Redmi Turbo 3 (`peridot`)**,
  Qualcomm Snapdragon 8s Gen 3 / SM8635 (`cliffs`), running HakiOS 16.5 (Darwin 22.5.0 / iOS 16.5
  on Apple XNU `xnu-8796.121.2`). Source: `README.md` ("POCO F6 / Redmi Turbo 3 (`peridot`) Port",
  "Maintained & Developed by amiaxf"), `AGENTS.md` header, `devices/peridot/device.conf`,
  `devices/manifest.conf` (`device peridot / path devices/peridot`).
- The fork's `docs/` folder is the **upstream** HakiOS documentation (redwood/QEMU-centric). It
  contains **zero mentions of "peridot"** (verified by grep over all 51 files) and zero mentions of
  SM8635/cliffs/Adreno 735/`0xE3940000`. All peridot-specific data lives in the root `README.md`,
  `AGENTS.md`, `devices/peridot/`, and the code (`drivers/core/hakios.board.c`, wifi BDF, etc.).
- The source repo is `oosexgang/hakios-xnu-kernel` (upstream HakiOS); redwood lives in its own repo
  `oosexgang/hakios-sm7325` (manifest revision `af52dfba…`); the UEFI is `oosexgang/hakios-uefi`
  (revision `1c652289…`). The fork's peridot device layer is kept in-tree (`devices/peridot`).
- **No chenfeng anywhere** in the fork (verified by grep). No UniXNU loader/RamDisk code, no
  `unixnu.toml`, no RamDisk driver. The fork uses the HakiOS loader (`xnuloader/loader.c`), not UniXNU.
  UniXNU appears only as the Metal-on-Vulkan GPU stack (`docs/reference/metal.md`,
  `docs/metal-plan.md`, `docs/windows.md`) and in the repos comparison table
  (`docs/porting/repositories.md`).

## 2. How the payload reaches the loader on peridot — the central finding

The working peridot path **does not use the boot image's ramdisk at all**. The payload travels
inside the **kernel** section, and the shim places it at a **fixed address** the loader reads.

### 2.1 Boot image layout (`mkxnuimg.py`, `devices/peridot/peridot.conf`)

- `mkxnuimg.py` docstring: "kernel = gzip(BootShim + UEFI FD + ["XNUP" container]) + DTB.
  The boot shim copies the FD to its base and the payload to PAYLOAD_BASE."
- `devices/peridot/peridot.conf` (hardware boot-image parameters):
  `UEFI_TARGET=peridot`, `HEADER_VERSION=4`, `DTB=devices/peridot/prebuilt/peridot.dtb`,
  `FD_BASE=0xA7100000`, `FD_SIZE=0x300000`, **`PAYLOAD_BASE=0xF0000000`**, `FB_BASE=0xE3940000`,
  `WIFI_ATH11K=1`, `WIFI_BDF=n16t`.
- The payload is appended to the blob **after** the FD (`blob = shim + fd; blob += XNUP data`),
  the whole blob is gzipped, the DTB appended, and that becomes the **kernel** section.
- The ramdisk is passed to mkbootimg **only for header versions 0/1/2**. For v3/v4 no ramdisk is
  passed at all. Peridot uses header v4, so its boot image has **ramdisk_size = 0**.
- `devices/peridot/prebuilt/ramdisk` contains only the 5 bytes `dummy` — a placeholder. The
  peridot boot image carries no ramdisk.
- The shim is built with `-DPAYLOAD_BASE=0xF0000000` (`mkxnuimg.py` builds it via `make
  REQUIRES_KERNEL_HEADER=1 FD_BASE=… FD_SIZE=… CFLAGS=… -DPAYLOAD_BASE=…` in `Mu-Silicium/BootShim`).
  Note: our local Mu-Silicium `BootShim/BootShim.S` (chenfeng tree) contains **no** `PAYLOAD_BASE`
  string — it copies only the FD to `FD_BASE` and jumps to it (`_Payload:` is the label where the FD
  starts). The PAYLOAD_BASE copy is a HakiOS-side shim behaviour, not in our local shim.

### 2.2 The loader's payload region (`xnuloader/loader.c`)

- `#define PAYLOAD_BASE 0xF0000000ULL` (line 18), `#define PAYLOAD_MAX_SIZE 0x04000000ULL`
  (64 MiB, line 42), `#define PANIC_LOG_BASE (PAYLOAD_BASE + PAYLOAD_MAX_SIZE - 0x100000ULL)`
  (0xF3F00000, line 41), `#define RESIDENT_RD_OFFSET 0x08000000ULL` (line 33),
  `#define RESIDENT_RD_RESERVE 0x30000000ULL` (768 MiB, line 34).
- `efi_main`: if the magic at `PAYLOAD_BASE` is not `XNUP`, call `load_payload_from_volume()`.
  `parse_payload()` reads the header at `PAYLOAD_BASE`. If the payload has a `usb` entry and
  `usb_start()` succeeds, enter the USB command loop; otherwise one-shot `run_kernel()` then reboot.
- `load_payload_from_volume()`: reads `\EFI\hakios\payload.bin` from the volume the loader was
  started from into `PAYLOAD_BASE`, claiming the **whole 64 MiB region** with
  `AllocatePages(AllocateAddress)` (not just the file's pages — the rest is written later by
  `download:` and the panic log lives in the last MiB). Size must be ≤ 63 MiB. Comment (line ~4180):
  "On the phone the payload … is put in memory at PAYLOAD_BASE before the loader runs: by the boot
  shim behind Project Silicium's image (fastboot boot), or by QEMU's loader device. This is the other
  way, the one every UEFI boot loader has: when there is no payload in memory, look for
  `\EFI\hakios\payload.bin` on the volume this image was loaded from … read it to PAYLOAD_BASE and go
  on as if it had been there all along."
- `choose_window()` picks the kernel's memory window, excluding `PAYLOAD_BASE..+64 MiB`.
- Platform detection in `efi_main` is by framebuffer address: `0xE1000000` → redwood,
  **`0xE3940000` → peridot**. Chenfeng's framebuffer is also `0xE3940000`, so this loader would
  identify chenfeng as peridot.

### 2.3 The XNUP container (`xnuloader/mkpayload.py`)

- Header: `u32 magic "XNUP"` (`0x50554E58`), `u32 size` (bytes after the header).
- Entries: `char name[16], u32 size, u32 reserved`, data padded to 16 bytes; end = an entry whose
  name is empty.
- Entries: `kernel=`, `ramdisk=`, `resident=` (a root image the loader places itself — "a boot with
  no host, from the phone's boot partition"), `cmdline`, `physbase`, `rdres` (hex size of a root image
  already placed at the resident address), `checkpoint`, `kernel.ver`, `usb` (value `1\0` — makes the
  loader stay resident and take commands over USB).

### 2.4 The big system image comes over USB, not in the boot image (`xl`, `docs/getting-started/phone.md`)

- `./xl enter`: builds `usb-payload.bin` (`mkpayload.py … loader.efi=$L --usb`), builds the boot
  image (`mkxnuimg.py -p usb-payload.bin -o xnu-usb.img` for Silicium, or `mkubootimg.py` for U-Boot),
  then `fastboot boot xnu-usb.img` (tried twice — "Right after the phone enters fastboot the first
  'boot' is sometimes not taken"). The loader stays resident and exposes a fastboot protocol
  (`fastboot getvar product` reports `xnuloader`, USB VID:PID `18d1:d00d`).
- `./xl ramdisk userland/system.apfs`: `fastboot oem ramdisk` — the big system image (2.5 GB, ~80 s)
  is uploaded once and **stays in the phone's RAM across kernel runs** as the root filesystem
  (`/dev/md0`), at `win_base + RESIDENT_RD_OFFSET`. `xl ramdisk none` / `fastboot oem ramdisk none`
  forgets it.
- `./xl run`: builds `run-payload.bin` (`mkpayload.py kernel=$K ramdisk=$rd --cmdline
  "loader_return_after=… epoch=… sb_delay=… $args"`), uploads it with `fastboot stage run-payload.bin`,
  then `fastboot oem run` (optionally `oem run N` for a checkpoint). `xl log` = `fastboot oem log` +
  `fastboot get_staged run.log`. `xl memmap` = `fastboot oem memmap` (the phone's memory map as its
  firmware reports it). `xl screenshot` fetches the framebuffer as a PNG.
- `docs/uefi-boot.md`: "The loader takes a payload that is already in memory first, and looks on the
  volume only when there is none." Payload ways: `fastboot boot` (shim copies payload to `0xF0000000`,
  checked on the phone), QEMU `-device loader` (payload at `0xF0000000`), file of the volume
  (`\EFI\hakios\payload.bin`, QEMU only). "The loader's payload region is 64 MiB and its last MiB holds
  the panic log. … The big Darwin system image (2.5 GB) does not come this way. It comes over USB
  (`xl ramdisk`, once per loader session) or, in the flash recipe, from the partition `darwin`."
- `docs/port-pkg110.md`: "With no ramdisk at all (`XL_RAMDISK=none`) the kernel panics before [56 s]" —
  the kernel needs the small ramdisk sent with it (or the resident image) as root.
- Peridot README quick-boot: `fastboot boot xnu-usb.img`, then once `fastboot getvar product` reports
  `xnuloader`, stage `system.apfs` and `run-payload.bin`, then `fastboot oem run`. Logs:
  `fastboot oem log`, then `fastboot get_staged run.log`.

### 2.5 The U-Boot alternative (`docs/u-boot.md`, `tools/mkubootimg.py`)

- ABL starts HakiOS's U-Boot from RAM with `fastboot boot`; U-Boot finds the loader and its payload
  **in memory** and starts the loader as a UEFI application (`bootefi`). Nothing is flashed.
- Boot image: kernel = `gzip(u-boot.bin)` + the phone's Android device tree (header version 1);
  ramdisk = an `HKUB` container with the loader and a payload (or nothing — U-Boot then waits for them
  over fastboot). HKUB: `u32 magic "HKUB"`, `u32 version 1`, `u32 count`, `u32 header size`,
  `count × {char name[16]; u32 offset; u32 size; u32 crc32; u32 reserved}`, entries 4 KiB aligned.
- `0xF0000000`, 64 MiB is reserved in U-Boot's device tree (`hakios-payload`): nothing in U-Boot
  takes it, the hakios command writes the payload there, and the loader's memory window stays clear
  of it, "as under Silicium".
- The `hakios` command: `hakios load` — "from the ramdisk ABL loaded (the device tree ABL handed
  over says where)"; `hakios load fastboot` — what the host sent last with `fastboot stage`;
  `hakios load ADDR [SIZE]` — from anywhere in RAM; `hakios boot` — `bootefi` the loader;
  `hakios info` — what is in memory. Takes an HKUB container, a bare XNUP payload, or a bare
  `loader.efi`. A payload with an entry `loader.efi` brings its loader with it. Every entry carries
  a CRC-32; a damaged one is never started.
- U-Boot's own fastboot shows as Google's `18d1:4ee0` (the loader's is `18d1:d00d`). Hold **volume
  down** while U-Boot starts for its menu (start, fastboot, what is in memory, a shell over USB
  serial): the volume keys move, the power key chooses.
- Known limitation: after U-Boot's own fastboot, the loader's USB does not come up on the bus (the
  controller, released by U-Boot's fastboot and taken again by the loader, does not connect). "Until
  that is fixed, put the loader and the payload in the boot image (`xl enter` does)."
- QEMU: `qemu/run-u-boot.sh` puts an HKUB container at `0x50000000` ("where a phone's ABL would have
  put the ramdisk").

## 3. The vendor_boot route — from our own framework, confirming the fork's design

`scripts/unixnu/vendor_boot.py` (UniXNU framework, our chenfeng tree) docstring: "**GKI devices carry
no ramdisk in `boot` (ramdisk_size is 0) and a vendor ABL rejects one there, so anything large that has
to reach the bootloader belongs in `vendor_boot`'s vendor ramdisk.** This rebuilds that image from the
stock one: the device tree, the ramdisk table, the bootconfig and the vbmeta blob are copied verbatim,
and only the ramdisk bytes, the header's vendor_ramdisk_size, the ramdisk address and each table entry's
size/offset change."
- Layout: header (2128 B, padded to page) / vendor ramdisk @ page / dtb / vendor ramdisk table
  (entry = size, offset, type) / bootconfig / vbmeta / AVB footer (last 64 bytes, big endian).
- The AOSP `mkbootimg.py` in the fork's `devices/peridot/prebuilt/` confirms the header facts:
  v3/v4 boot headers carry **no load addresses** (only kernel_size, ramdisk_size, os_version,
  header_size, cmdline, v4 signature size); v1/v2 carry kernel/ramdisk load addresses
  (base + offsets; defaults base `0x10000000`, kernel_offset `0x8000`, ramdisk_offset `0x01000000` →
  ramdisk at `0x11000000`, dtb_offset `0x01f00000`). Vendor boot v4 carries the vendor ramdisk table
  (size, offset, type, name, board_id per entry).
- Using the vendor_boot route requires **flashing** `vendor_boot`, which is NOT authorized under our
  standing rule (flash ONLY userdata, on the user's explicit word at the time). Recorded here as a
  decision point, not a build step.

## 4. Peridot hardware map (SM8635) — cross-checked against chenfeng

Sources: `AGENTS.md` §2, `drivers/core/hakios.board.c` (`peridot_addr_default` /
`peridot_number_default` / `peridot_text_default`), `devices/peridot/device.conf`,
`devices/peridot/soc.args`, `devices/peridot/peridot.conf`. "Matches chenfeng" means it agrees with
our live DTB / kernel research / verified values in `chenfeng/DEVICE-CHENFENG.md` and
`chenfeng/refs-kernel/KERNEL-REFS.md`.

| Block | Peridot address | Chenfeng |
|---|---|---|
| Framebuffer (GOP) | `0xE3940000`, size `0x02B00000`, 1220×2712 @ 120 Hz | **Matches** (0xE3940000 / 0x2B00000 verified from live DTB; panel 1236×2750) |
| UFS host controller (`ufshc`) | `0x01D84000` | Matches (UFS 4.0) |
| SPMI arbiter | core `0x0C400000`, cnfg `0x0C42D000`, obsrvr `0x0C440000` | **Matches** (live DTB `spmi@c42d000`; our SPMI fault FAR `0xC751008` is in the chnls window `0xC500000–0xC900000`) |
| SMEM | `0x81D00000` | **Matches** (live DTB `0x81D00000/0x200000`) |
| AP RSC | `0x17A20000` | **Matches** (kernel research: AP RSC on DRV2) |
| GCC | `0x00100000` | **Matches** (live DTB `clock-controller@100000`) |
| GICv3 | GICD `0x17100000`, GICR `0x17180000`, ITS `0x17140000` | Same SoC (not yet verified against chenfeng DTB) |
| CPU | 1× X4 (0x700) + 4× A720 (0x300..0x600) + 3× A520 (0x000..0x200); `bootcpu=7`, `small_cores=0x07`, MPIDR shift 8 | Matches (SM8635 topology) |
| GPU | Adreno 735 `0x43030B00` + GMU `0x07020100` | Matches (Adreno 735) |
| TSENS | `0x0C222000`, `0x0C223000`, `0x0C224000` (3 blocks) | Same SoC (not yet verified against chenfeng DTB) |
| TLMM | `0x0F100000` | Same SoC |
| AOSS | `0x0C300000` | Same SoC |
| IPCC | `0x00406000` | Matches `soc.args soc_ipcc=0x406000` |
| cmd_db | `0x81C60000` | Same SoC |
| EPSS (cpufreq) | `0x17D91000` | Same SoC |
| DISPCC | `0x0AF00000`; DSI intf `0x0AE36000` | Same SoC |
| WPSS (Wi-Fi) | mem `0x9BB00000` (size `0x01900000`), IOVA `0xB0000000`, MSI `0x17110040`, BDF `n16t`, TZ PAS ID 6 | Same SoC (WCN6750); chenfeng Wi-Fi not yet attempted |
| ADSP | `adspslpi_region@9D400000`, DTB `0xA1900000`, PAS_ADSP=1, PAS_ADSP_DTB=`0x24` | Same SoC |
| PMICs | `PMXR2230` (wifi_pmic1), `PM8550VS` (wifi_pmic2) | Partial match — chenfeng live DTB has PM8550 family (PMK8550, PM8550VS ×4, PM8550VE) + PM8010; PMXR2230 is peridot's primary PMIC, not confirmed on chenfeng |
| Touch | Goodix GT9916R (Berlin-D) over SPI `0xA90000`, reset GPIO 128, IRQ GPIO 129 | **Differs** — chenfeng is Synaptics S3905S (out-of-tree driver) |
| Buttons | PMXR2230 power + volume-down + **SPMI GPIO6 volume-up** (`device.conf`) | Kernel-side mechanism; see §5 |
| Haptics | Awinic AW8697 LRA (`haptic=5`) | Chenfeng has Awinic AW882xx smart PA ×2 (audio), haptics not yet attempted |
| Wi-Fi | WCN6750 / QCA6750 WPSS + ath11k, BDF `bd_n16t.elf` (59,944 B — exact; `bd_n16tgl.elf` 59,948 B crashes WHAL rx queue) | Same SoC |

Other peridot facts: `soc.args` — `soc_ipa_base=0x3e40000`, `soc_gsi_base=0x3e04000`,
`soc_ipcc=0x406000`, `soc_rsc=0x17a20000`, `soc_apps_smmu=0x15000000`, `soc_imem=0x14600000`,
`soc_ipa_stream=0x4a0`, `soc_ipa_stream_uc=0x4a2`, `soc_pas_ipa=0xf`, `soc_pas_wpss=6`,
`soc_ipa_fw=ipa_fws`. Clean boot cmdline (AGENTS.md §1.5, `peridot.config`):
`cpus=8 bootcpu=7 ufs=2 touchscreen=1 gpu=1 adsp=1 sound=4 wifi=1 haptic=5 touch_no_rpmh=1
small_cores_after=0 adreno_stream1=0 metal=1 thermal=2` (XNU cmdline cap is **607 characters**;
hardware defaults belong in `hakios.board.c` when `/arm-io/device_type == "peridot"`, not in the cmdline).

## 5. Input / buttons — secondary

- Peridot's buttons work **in the kernel** (Darwin HID events): "Volume Up, Volume Down, and Power
  button events mapped to Darwin HID events" (`README.md` status table). Mechanism (`device.conf`):
  PMXR2230 power + volume-down + SPMI GPIO6 volume-up. The kernel buttons driver
  (`drivers/core/hakios.buttons.c`, per `docs/driver-review/input.md`) reads the PMICs over SPMI
  (only register reads; the single write is the arbiter's command word) using the SPMI blocks in §4.
- This is a **different layer** from our problem: our volume keys don't work at the **UEFI menu**
  (ButtonsDxe fails to start — `PmicGpioProtocol` missing because PmicDxeLa is skipped; `SetupKeypad`
  fails to locate the STI device path; `[Bds] Connect ConIn failed`). The fork documents no UEFI
  button fix. The peridot data that could matter later: volume-up is **SPMI GPIO6** (so a working
  SPMI path is a precondition for the volume-up key), and U-Boot's menu uses the volume keys
  (volume down to open the menu, volume keys move, power chooses) — U-Boot reads the keys itself.
- `docs/driver-review/input.md` also notes the shared hardware cross-checked across drivers:
  "RPMh TCS 0, GCC vote register, SPMI arbiter".

## 6. What the fork does NOT contain

- No UniXNU code, no `unixnu.toml`, no RamDisk driver, no `chenfeng`, no peridot docs in `docs/`.
- No peridot UEFI port in-tree (`uefi/` is synced from `oosexgang/hakios-uefi`); peridot's prebuilt
  `SILICIUM_UEFI.fd` (3,145,728 B) is shipped instead.
- The fork's safety rules (`AGENTS.md` §1) match ours: RAM-only boot, **never** `fastboot flash` any
  partition, fastboot mode only (never fastbootd), reboot restores Android.
- Known fork pitfalls that could matter later: AMD Ryzen USB 3.x ports hang/drop packets when staging
  large files (use USB 2.0); Wi-Fi BDF must be exactly `n16t`; TZ PAS ID for WPSS is 6; metadata
  allocation at/above `0x970000000` is rejected by TrustZone.

## 7. Contradictions with what we currently believe — and what changes for the ramdisk search

1. **"ABL loads the boot ramdisk and the firmware must find it" — contradicted as a design.**
   The working peridot path never uses the boot ramdisk: header v4, `ramdisk_size=0`, dummy ramdisk
   file. The payload travels in the kernel section and the shim puts it at the fixed `PAYLOAD_BASE`
   (`0xF0000000`). This **supports** the build-37 conclusion (HOB scan found nothing because ABL
   never loaded our boot ramdisk) and the UniXNU framework's own statement (`vendor_boot.py`) that a
   vendor ABL rejects a ramdisk in `boot` on GKI devices. The boot-ramdisk route is not just
   unproven on chenfeng — it is the route the successful same-SoC port deliberately does not use.
2. **"The HOB scan should have found the payload" — contradicted.** If ABL never loads the boot
   ramdisk, there is nothing in RAM to find; no scan width fixes that. The scan's negative result is
   consistent with the payload never being loaded, not with the scan missing it. (The remaining
   alternative — ABL loads it into a region the HOB list doesn't describe — is not supported by
   anything in this fork; the fork's design assumes the shim places the payload.)
3. **"The DTB /chosen is stale" — consistent, and explained.** The fork never relies on `/chosen`
   for the payload. U-Boot's `hakios load` reads the ramdisk location from "the device tree ABL
   handed over" — but that is redwood (header v1, non-GKI), where ABL's `/chosen` points at the boot
   ramdisk. On a GKI/v4 device the same mechanism reports the vendor ramdisk, which is exactly what
   we see on chenfeng. The mechanism is correct; the GKI split is what makes it report the wrong
   ramdisk.
4. **Fixed address vs search.** The fork's answer to "where is the payload" is agreement, not
   discovery: shim and loader agree on `0xF0000000` (and the DT reserves it: U-Boot's DT has a
   `hakios-payload` reservation for `0xF0000000`, 64 MiB; the loader's memory window excludes it).
   Our UniXNU design answers it by discovery (DTB `/chosen`, then scan) — which fails exactly when
   ABL doesn't cooperate.

## 8. Methods that could help chenfeng (options, not decisions)

1. **Fixed-address payload (shim places it; RamDisk driver reads it there).** Mirror the HakiOS
   design inside the UniXNU flow: put the payload in the kernel section (or keep it as the ramdisk
   section) and have the BootShim copy it to a fixed address (e.g. `0xF0000000`, reserved in the DT),
   with the RamDisk driver reading that address first instead of trusting `/chosen`. This is a
   UniXNU/shim design change; the HakiOS shim is built with `-DPAYLOAD_BASE`, our local shim has no
   such logic. Requires checking `0xF0000000` is free on chenfeng (the loader's `AllocatePages
   (AllocateAddress)` would refuse if the firmware keeps it reserved — `docs/uefi-boot.md`).
2. **USB staging after the loader is up (the `xl` model).** Get a minimal loader resident first
   (boot image with only the loader), then stage the kernel + system image over the loader's fastboot
   protocol (`fastboot stage` + `fastboot oem run`, `fastboot oem ramdisk`). This needs the loader to
   implement the fastboot USB protocol — the HakiOS loader does; UniXNU's loader (UniXNU.efi +
   DarwinBoot) does not do this today. Biggest change, but it is the path proven on the same SoC.
3. **Vendor_boot route.** Replace the vendor ramdisk in a rebuilt `vendor_boot` (UniXNU's
   `vendor_boot.py` exists for exactly this). Requires **flashing** `vendor_boot` — NOT authorized;
   a user decision, and it also needs a way to boot with the new vendor_boot (it is a partition, not
   a `fastboot boot` argument).
4. **U-Boot path.** Replace Silicium UEFI with HakiOS's U-Boot (open source only), whose `hakios`
   command finds the ramdisk from the DTB ABL handed over and copies the payload to `0xF0000000`.
   On GKI the DTB still reports the vendor ramdisk, so this alone does not fix the lookup; it also
   swaps the whole firmware. The U-Boot menu's volume-key handling is a separate bonus.
5. **Keep scanning, but bound it by the boot image.** If ABL does load the boot ramdisk somewhere,
   the only ground truth for where is ABL's own load: the boot image's layout (kernel/ramdisk
   sections) and the DTB ABL hands over. The fork offers no address for this; the HOB scan already
   covered HOB-described RAM. A further scan would need a new source of truth, not a wider net.

## 9. File list read

Docs (51): `air-report.md`, `air.md`, `boot-args.md`, `cellular.md`, `comparison.md`,
`concepts/architecture.md`, `configs.md`, `devices/index.md`, `devices/qemu.md`, `devices/redwood.md`,
`driver-review/README.md`, `driver-review/adsp-battery-cpufreq.md`,
`driver-review/camera-haptic-torch.md`, `driver-review/gpu-display.md`, `driver-review/input.md`,
`driver-review/loader.md`, `driver-review/policy-glue.md`, `driver-review/sound.md`,
`driver-review/storage.md`, `driver-review/wifi-bringup.md`, `driver-review/wifi-stack.md`,
`drivers-config.md`, `dual-boot.md`, `getting-started/building.md`, `getting-started/index.md`,
`getting-started/phone.md`, `getting-started/qemu.md`, `index.md`, `install-safe.md`, `install.md`,
`legal-review.md`, `metal-plan.md`, `net-review.md`, `port-pkg110.md`, `porting/drivers.md`,
`porting/index.md`, `porting/repositories.md`, `reference/drivers.md`,
`reference/metal-measurements.md`, `reference/metal.md`, `reference/tools.md`, `ru/cellular.md`,
`ru/dual-boot.md`, `ru/metal.md`, `ru/notes.md`, `site/README.md`, `u-boot.md`, `uefi-boot.md`,
`versioning.md`, `windows.md`.
Code/docs outside docs/: `README.md`, `AGENTS.md`, `Makefile` (targets), `xl`, `mkxnuimg.py`,
`devices/manifest.conf`, `devices/peridot/README.md`, `devices/peridot/device.conf`,
`devices/peridot/peridot.conf`, `devices/peridot/metal.args`, `devices/peridot/soc.args`,
`devices/peridot/configs/peridot.config`, `devices/peridot/configs/peridot_defconfig`,
`devices/peridot/soc/soc.conf`, `devices/peridot/soc/configs/sm8635.config`,
`devices/peridot/prebuilt/mkbootimg.py`, `devices/peridot/prebuilt/ramdisk` (contents: `dummy`),
`devices/peridot/pull-firmware.sh`, `devices/peridot/pull-soc.sh`, `xnuloader/loader.c`
(payload/memory/USB/`efi_main` sections), `xnuloader/mkpayload.py`, `tools/mkubootimg.py`,
`drivers/core/hakios.board.c`, `xnu/files/bsd/sys/hakios.board.h`.
Cross-referenced local files: `Mu-Silicium/BootShim/BootShim.S`,
`unixnu/scripts/unixnu/bootimg.py`, `unixnu/scripts/unixnu/vendor_boot.py`.
Unresolved: none — every file listed was fetched successfully (one transient failure on
`docs/windows.md`, re-fetched OK). `docs/ru/notes.md` (473 KB) and `docs/air.md` (115 KB) were
keyword-swept, not read line by line; no hits for the boot topics beyond `xl ramdisk` (USB staging)
and Darwin's recovery ramdisk APFS volume.
