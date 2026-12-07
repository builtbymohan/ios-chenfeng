# Upstream research for the chenfeng iOS boot — what exists, what applies, what to do next

Date: 2026-12-06. Researched 2026-12-06 ~05:17–06:10 IST by three parallel sweeps
(hakios-xnu-kernel upstream; Redwood / Mu-Silicium / UniXNU-peridot; web + GitHub + GitLab search)
plus direct verification on this VM (byte-diffs and disassembly of the local driver binaries).
Companion docs: `BUILD-ATTEMPT.md` (§6.51–§6.69, the build record),
`UniXNU-chenfeng/COMPARISON.md` (peridot-vs-chenfeng hardware),
`UniXNU-chenfeng/peridot-patched-drivers.md` (peridot patch inventory, 2026-12-05),
`chenfeng/DEVICE-CHENFENG.md` (device dossier, built in parallel with this file).

Scope: booting iOS/Darwin (UniXNU, iPadOS 17.7.11-21H461, iPad7,1) on the Xiaomi 14 Civi
(chenfeng, SM8635 Snapdragon 8s Gen 3, "Qualcomm Technologies, Inc. Cliffs SoC", Adreno 735, 12 GB RAM),
via Mu-Silicium UEFI (chenfengPkg built from peridotPkg), BootShim, 64 MiB payload ramdisk.

## Evidence levels used in this file

- **[phone]** — seen working (or failing) on a real phone, by us or by upstream, with a photo/log.
- **[qemu]** — seen in QEMU only.
- **[host]** — host tests / static analysis only (no phone, no QEMU).
- **[doc]** — upstream documentation (may itself be aspirational; the doc's own evidence level is noted).
- **[unproven]** — reasoned from code or analogy, not observed anywhere.
- **[local]** — verified on this VM by byte-diff / disassembly / git, 2026-12-06.

A claim without a tag is the author's synthesis of tagged claims; treat it as [unproven]
unless it cites a tagged source. "Seen on a phone" by upstream means upstream's own report,
not our verification.

## Headline findings (what changes build choices)

1. **No public chenfeng UEFI/HakiOS port exists anywhere.** No chenfengPkg upstream,
   no chenfeng in Device-Binaries, no chenfeng in UniXNU's device registry, no chenfeng
   board in hakios-xnu-kernel, no chenfeng UEFI/HakiOS hits in web search. Peridot (POCO F6)
   and muyu (Xiaomi Pad 7 Pro) are the only public SM8635/cliffs ports, and both are the
   donor pool. [local] [doc]
2. **Peridot's fix for our exact DXE problems is patched binaries, not skipped drivers.**
   Peridot's `Binaries/peridot` ships `.patched.efi` files for ClockDxe, SPMIDxe, PmicDxeLa,
   UFSDxe, TzDxeLA (selected by the `.inf`, `PE32|ClockDxe.patched.efi`), and peridot reaches
   the UEFI menu and beyond with them. [phone] (peridot, via unixnu.com + local Binaries tree)
   Our current images neutralize whole drivers' entry points instead — a coarser version of
   the same idea. The narrow, proven patches should replace the whole-driver skips one by one.
3. **Peridot's SPMI patches apply to chenfeng VERBATIM.** Peridot's `SPMIDxe.efi` is
   byte-identical to chenfeng's (sha256 `a23a9894…`, 40,960 B). Its two patches — stub the
   7-arg SPMI transfer wrapper at 0x154c, stub the arbiter channel-enumeration function
   at 0x2d68 — are directly portable at the same offsets. [local]
4. **Peridot's ClockDxe patch neutralizes the whole 0xa5a0 CESTA-init function, and that
   function is byte-identical in chenfeng's build at the same offset** (sha 5d2600383623
   for 0xa5a0–0xa6dc). Bale_b's narrower patch neutralizes only the 0xa514 sub-entry
   processor (`Clock_CESTADisableDependencies`), which is also byte-identical in chenfeng
   (sha 91244ca16dc8 for 0xa514–0xa5a0). Both patches are available to us at known offsets.
   [local] Neither donor patch fixes the SPMI arbiter on chenfeng by itself — see §9.
5. **The UFS fix for our exact symptom is proven on a same-branch phone and its site in
   chenfeng's UFSDxe is verified.** Our sense data `70 00 02 04 02` ("logical unit not ready,
   initializing command required") is exactly what bale_b/peridot's UFS patch addresses:
   replace a sleep/state check with SCSI START STOP UNIT (start, active). The instruction
   pattern exists in chenfeng's UFSDxe at 0xaed8 (peridot's is at 0xa358); the patch site
   is ~0xaee0/0xaee4. No hibernate-exit cave is needed (our link is already active).
   [phone] (asteroids/bale_b/peridot) + [local] (site pattern verified)
6. **HakiOS upstream has nothing for our four faults.** The hakios-xnu-kernel repo contains
   no ClockDxe, NPA, CESTA, QSEE, or Keymaster handling; its loader assumes the firmware
   already works. All four chenfeng faults sit in the vendor DXE stage, before upstream's
   loader runs. Upstream's value to us is its *bring-up methodology* (bringup fragment →
   phone_first → phone_look → phone_metal → phone_ufs_check → phone_perf, read-only levels
   first) and its SPMI-v7/UFS rules — not DXE fixes. [doc]
7. **SM8635 is not register-compatible with SM8650/SM8550.** Vendor `gpucc-cliffs.c`
   defines no GDSCs at all while sm8650 defines two; the AP RSC answers on DRV2 0x17a20000,
   not DRV0. Do not transplant SM8650 clock/power data. [doc] (UniXNU-peridot commit 6988ff2)
8. **The two Mu-Silicium changes every HakiOS port carries are not what we are doing.**
   Upstream ports boot the loader directly from a reserved address (0xF0000000, 64 MB) instead
   of showing a menu. Our current goal is the BDS menu (the UniXNU/peridot precedent). That is
   a deliberate choice, not an oversight — but it should be revisited once BDS works. [doc]
9. **Local clones are nearly current.** hakios-xnu-kernel is ~1 day behind upstream
   (local 507298a 2026-12-02 → upstream e72c3ed 2026-12-03); Mu-Silicium is 1 commit behind
   (local 147965d7 2026-12-03 → upstream 5588e3fe 2026-12-05, a lime USB-PD status commit,
   irrelevant to chenfeng); unixnu, peridot-walymt, peridot-hoshikv are at upstream HEAD.
   [local]

## 1. Inventory — what exists upstream, and how stale our clones are

### 1.1 Repos (all public, checked 2026-12-06)

| Repo | URL | Default branch / HEAD | Date | Local clone | Staleness |
|---|---|---|---|---|---|
| hakios-xnu-kernel | https://github.com/oosexgang/hakios-xnu-kernel | `common` / `e72c3ed` | 2026-12-03 | `507298a` (2026-12-02) | **~1 day behind** (a few commits; HEAD is docs-only: "Documentation/drivers.md: the system's sleep and XTRA") |
| Mu-Silicium | https://github.com/Project-Silicium/Mu-Silicium | `main` / `5588e3f` | 2026-12-05 | `147965d7` (2026-12-03) | **1 commit behind** ("lime: mark USB PD as working (#2211)") — irrelevant to chenfeng |
| UniXNU framework | https://github.com/UniXNU/UniXNU | `main` / `f383c9f` | 2026-12-04 | `f383c9f` | Current |
| UniXNU-peridot (board) | https://github.com/WaLymT/UniXNU-peridot | `main` / `22ee50b` | 2026-11-20 | `22ee50b` | Current |
| UniXNU-peridot (framework fork) | https://github.com/hoshikv/UniXNU-peridot | `main` / `110dfa9` | 2026-11-12 | `110dfa9` | Current |
| Device-Binaries | https://github.com/Project-Silicium/Device-Binaries | `main` / `f878f991` | (checked 2026-12-06) | Not cloned (read via API) | — |
| hakios-sm7325 (redwood device pkg) | https://github.com/oosexgang/hakios-sm7325 | `main` / `43e09ef` | 2026-12-01 | Not cloned | — |
| hakios-uefi | https://github.com/oosexgang/hakios-uefi | `main` / `93e98ee` | 2026-11-21 | Not cloned | — |
| UniXNU-muyu | https://github.com/is-qian/UniXNU-muyu | (created 2026-11-03) | — | Not cloned | — |

Note: the hakios-xnu-kernel README names `poco-x5-pro-device` / `poco-x5-pro-uefi`;
both 404. The real redwood repos are `hakios-sm7325` and `hakios-uefi`. [doc]

### 1.2 Local-only chenfeng material (absent upstream)

- `Mu-Silicium/Platforms/Xiaomi/chenfengPkg/` — DSC/FDF/DEC, APRIORI/DXE/RAW includes,
  MemoryMapLib/ConfigurationMapLib, SMBIOS "Xiaomi 14 Civi", framebuffer 1236×2750.
  `DXE.inc` is peridot's verbatim except the `Binaries/<device>` prefix. [local]
- `Mu-Silicium/Binaries/chenfeng/` — 334 files, full vendor driver set extracted from the
  ZestOS ROM's `uefi.img`, plus `RawFiles/uefiplat.cfg` and panel XMLs. [local]
- `~/workspace/hakios-chenfeng/phone.dts` + `ios-chenfeng-new/` — HakiOS `board.dts`/`soc.dtsi`
  generated by `tools/boards.py`, check passes. [local]
- `UniXNU-chenfeng/` + `UniXNU-sm8635-common/` — local-only UniXNU device-package drafts.
  `UniXNU-chenfeng/README.md` states: "DRAFT, NOT BUILT… No image was built. No boot was
  attempted." [local]
- `Binaries/` in the local Mu-Silicium clone is **untracked** (`git status` shows `? Binaries`)
  — it is local porter material, not part of the Mu-Silicium repo. [local]

### 1.3 What does NOT exist

- No `chenfengPkg` in upstream Mu-Silicium (`Platforms/Xiaomi/` has 36 packages incl.
  peridotPkg and muyuPkg; no chenfeng). No `chenfeng` directory in Device-Binaries.
  No `chenfeng` in UniXNU's `devices.toml` (SM8635 boards there: peridot, braveark, muyu).
  No chenfeng/cliffs/peridot/SM8635 board in hakios-xnu-kernel `arch/arm64/boot/dts/`
  (only `_template/`, `qemu-virt/`, `redmi-note-10-je/` on `common`). No chenfeng UEFI/HakiOS
  hits in web search. The `devices` branch the HakiOS docs cite does not exist (branches API
  + contents fetch 404), so redwood/renoir board packages cannot be fetched from that repo
  today. [local] [doc]
- GitLab `https://gitlab.com/xiaomi-chenfeng` re-checked 2026-12-06: still exactly the same
  11 LineageOS repos as surveyed 2026-12-06 (device, kernel, vendor, hardware, miuicamera
  device+vendor, OFRP, hardware_dolby, viper4androidfx, local_manifests, welcome); latest
  activity 2026-10-17; no UEFI/EDK2/HakiOS content. [local]

## 2. The donor patch database — what peridot/bale_b actually changed, and what transfers

This is the most valuable section of this file. Peridot's porter already neutralized the same
classes of problems we hit empirically. The table below is built from byte-diffs of the local
peridot tree (`Binaries/peridot/QcomPkg/Drivers/*/`) against stock, plus disassembly of the
patched functions, verified on this VM 2026-12-06. [local]

**Do NOT copy peridot's `.patched.efi` files, and do NOT copy its byte offsets blindly.**
Different builds of the same driver differ in size and offset (see the "chenfeng" column).
Port by pattern-matching the same function. The one exception is SPMIDxe, which is
byte-identical between peridot and chenfeng.

### 2.1 Verified peridot patch inventory

| Driver | Peridot patch (diff vs stock) | What the patched code does (disassembly) | Chenfeng's build | Transfers? |
|---|---|---|---|---|
| **ClockDxe** (217,088 B) | @0xa5a0: `MOV X0,#0; RET` — whole 0xa5a0 function neutralized | 0xa5a0 is the CESTA-init function: calls four clock-table loops; Loop 4 (0xa6b4–0xa6d4) calls 0xa514 per CESTA entry. `Clock_InitCESTA` prints "Clock_InitCESTA failed" on error. | 217,088 B, sha `183c06d2` vs peridot `d6c70f8a` (different tables). **0xa5a0 function is byte-identical** to peridot's (sha `5d2600383623` over 0xa5a0–0xa6dc); **0xa514 is also byte-identical** (sha `91244ca16dc8`). | **Yes, at the same offset** — either the whole-0xa5a0 patch (peridot) or the 0xa514-only patch (bale_b, below). |
| **SPMIDxe** (40,960 B) | @0x154c: `MOV W0,#0; RET` (4 bytes) and @0x2d68: `MOV W0,#0; RET` (4 bytes) | 0x154c = 7-arg SPMI transfer wrapper: takes a lock via protocol, calls the core routine 0x2b0c, then unlocks. 0x2d68 = arbiter channel enumeration/init: walks channels with a 0x2000 stride, calls 0x2e80 per active channel. The faulting 0x3700 sits inside the related big enumeration function starting at 0x2f58. | **Byte-identical to peridot's** (sha `a23a9894f445`, 40,960 B both). | **Yes, verbatim at the same offsets.** |
| **PmicDxeLa** (241,664 B peridot) | Four diffs: two `bl`→NOP at 0x39b8 and 0x39c0 ("Removed PMIC Post Init"); two function neutralizations at 0x1304c and 0x13e40 (each 8 bytes → `mov w0, #0; ret`) | 0x39b8/0x39c0 are the 3rd and 4th `bl` calls in a function at 0x39a4 that ORs four call results (post-init steps). 0x1304c is inside a lookup/validation function at 0x12f60 (arg validation + DebugPrint via 0x445c) — the patch makes it return 0 mid-function ("make a failing SPMI function call always return EFI_SUCCESS"). 0x13e40 is inside a PMIC register-address computation function at 0x13b88 (flag at [0x37000+0x664], index math into a table at [0x37000+0x668]). | 249,856 B, sha `67477c75` (different build). | **By fuzzy matching, not offsets.** The four shapes (two NOPed `bl`s in a 4-call OR chain; a return-0 inside a lookup/validation function; a return-0 inside a register-address computation function) are findable in chenfeng's build. |
| **UFSDxe** (143,360 B peridot) | @0xa360: `mov x1, #1; bl` — SCSI START STOP UNIT (start, active) — part 1 only, NO hibernate-exit cave | The patch site is a `cmp w20, #208; b.ne; bl; cbnz` pattern that gates on the UFS sense/status value; the `bl` is the START UNIT call. The hibernate-exit cave (bale_b's part 2) retries forever when the link is already active. | 147,456 B, sha `a0edb392` (different build). **The same pattern exists at 0xaed8 in chenfeng's build** (`cmp w20, #208; b.ne; bl; cbnz`), so the patch site is ~0xaee0/0xaee4. | **Yes, by pattern match at 0xaee0/0xaee4** (see §2.3). |
| **TzDxeLA** (65,536 B) | 1 byte @0xe568: `00`→`01` (global TZ-applet flag) | The flag is read by the TZ-applet loader; setting it TRUE makes UEFI not crash during boot (redwood's README says the same patch "makes UEFI not crash during boot"). | 65,536 B, sha `ab60cb59` vs peridot `2e0fd406` (different build). | **By finding the flag's readers** (squadri's method: find code that reads the flag via `adrp`+`ldrb`, then locate the flag), not by copying 0xe568. |
| ButtonsDxe | @0x3b18–0x3b19 + @0x3b1c (immediate/branch tweak) | Power key → ENTER (bale_b/peridot). | — | Low priority (input only). |
| UsbConfigDxe | @0x18ac early RET + tweaks | Remove USB deinit on ExitBootServices (redwood README: Gus33000). | — | Later (USB stage). |
| UsbMsdDxe | @0x3ff1: `0x10`→`0x00` | Removable→non-removable (redwood README: N1kroks). | — | Later (USB stage). |

### 2.2 Bale_b's documented patch table (squadri.me Part 3, the canonical write-up)

Bale_b (Realme GT Neo6, SM8635/Palawan, same `BOOT.MXF.2.1` branch) is the best-documented
donor. Its `Device-Binaries/bale_b/README.md` (verified verbatim via the Device-Binaries API):
- **SPMIDxe** — "Removed SPMI Handle Function… must be paired with the PmicDxe patch".
- **PmicDxe** — "Force call of `dead_battery_check`" + "Make failing SPMI Function call
  always return EFI_SUCCESS".
- **ClockDxe** — "Removed `Clock_CESTADisableDependencies` function call… to keep some
  important clocks on". NOTE: bale_b's patch removes the *disable-dependencies call* (0xa514,
  the sub-entry processor), not the whole CESTA init. Peridot's patch is the bigger hammer
  (whole 0xa5a0). Our chenfeng 0xa514 prologue (`sub sp, sp, #0x40; stp x29, x30, [sp, #0x10]`)
  matches bale_b's patched function prologue exactly — i.e. bale_b's neutralized function
  IS our 0xa514. [local] [doc]
- **TzDxeLA** — applet flag FALSE→TRUE.
- **UFSDxe** — "UFS Sleep call replaced with UFS Wakeup Call" + "Added UFS Gear Wake Up call".
- **ButtonsDxe** — power key → ENTER. **UsbConfigDxe / UsbMsdDxe** — as in §2.1.

Squadri's method (Part 3, read directly 2026-12-05 23:47 UTC): fuzzy byte-matching with
masked PC-relative immediates (`llvm-objdump` + `llvm-mc` + `cmp -l`), binary bisection
(cut0–cut5) to isolate which patch matters, and the warning that **"ported patches encode
the donor's bootloader assumptions — test parts separately"** and **"patch the narrowest
thing that works"**. [doc]

**Correction to an earlier claim in this project:** a sweep reported peridot's second SPMI
stub at 0x2e58. That is the *asteroids* (Nothing Phone 3a) offset. The local peridot tree's
second stub is at **0x2d68**, verified by byte-diff. Do not mix donor offsets. [local]

### 2.3 Our UFS patch site, verified

Chenfeng's UFSDxe (sha `a0edb392`, 147,456 B) contains the same `cmp w20, #208; b.ne; bl; cbnz`
pattern as peridot's patch site, at **0xaed8** (peridot's is at 0xa358). The patch site is
therefore ~**0xaee0/0xaee4**. The `bl` target (the START UNIT function, peridot's 0xb9a0)
must be found in chenfeng's build by fuzzy-matching peridot's 0xb9a0 function — that step
is still open. The expected sense data after the patch is `70 00 06 00 / 00 00 00 0a /
00 00 00 00 / 29 02 00 00` (unit attention, power on/reset) instead of our current
`70 00 02 04 02` (not ready, LUN initializing). [local] [unproven — the function match]

### 2.4 The SPMI pair, and why it must be applied as a set

Peridot's two SPMI patches and PmicDxeLa's four patches are one coherent unit:
- SPMI transfer wrapper stubbed (0x154c) means the bus is never actually driven.
- PmicDxeLa's "failing SPMI call returns success" (0x1304c) means PmicDxeLa *believes* its
  writes succeeded.
- The trap squadri documents: if a write is stubbed to success but a later poll waits for
  the write's effect (e.g. battery/charger detection polling a register after a write that
  never happened), the poll loops forever — peridot's two NOPed `bl`s (0x39b8/0x39c0) remove
  exactly those detection calls ("Removed PMIC Post Init"). [doc] [local]
- Therefore: **apply the SPMI pair + the PmicDxeLa set together, never the SPMI stubs alone.**
  [unproven for chenfeng, proven on bale_b/peridot]

### 2.5 A correction to a sweep-B claim (read before acting on it)

Sweep B reported "local chenfeng already has the patched binaries" and "the current hangs
are not explained by 'drivers are unpatched'". That framing is wrong. Chenfeng's
`.patched.efi` files were created by `rom/build_binaries_chenfeng.py` as **stock chenfeng
drivers placed under the `.patched.efi` filenames the `.inf` files expect** — they were
never peridot's patches ported to chenfeng (the 2026-12-05 decision was deliberately NOT
to copy peridot's `.patched.efi` files or byte offsets, because the builds differ). The
only patches the chenfeng `.patched.efi` files have carried since are the ones this project
applied itself (the entry-point skips in builds 21–28). Sweep B's recommendation — verify
the chenfeng `.patched.efi` pairs against peridot's pairs with `cmp -l` — is still the right
next verification; the expected result is "chenfeng's files are stock except for our own
skips", which is the baseline this §2 works from. [local]

Related: our skips are **entry-point neutralizations in the `.patched.efi` binaries**, not
removals from `DXE.inc`. The committed `chenfengPkg/Include/DXE.inc` contains no skips and
is byte-identical to upstream peridotPkg's except the `Binaries/<device>` prefix — that is
expected, not a discrepancy. [local]

## 3. HakiOS kernel upstream (`oosexgang/hakios-xnu-kernel`)

**State:** public, default branch `common`, HEAD `e72c3ed` (2026-12-03, docs-only commit
"Documentation/drivers.md: the system's sleep and XTRA"). Local clone is ~1 day behind
(local `507298a`, 2026-12-02). Do NOT use the `main` branch (old xnu-8796 / iOS 16.5 tree).
[doc] [local]

**What it is:** Darwin 27.2 (24B119, iPhone12,1 files). Home screen on a Snapdragon 780G phone
(Renoir) **from RAM, drawn in software (`gpu=0`)**, 2026-11-10, 115 s to home screen;
Darwin 26.6.2 home screen 2026-10-31. [phone] (upstream's own reports)

**Porting guide** (`Documentation/porting.md`, 8 steps): board via `tools/boards.py new --dts`;
UEFI step = "Port Mu-Silicium for the phone: the platform package with the phone's memory map,
the UEFI drivers extracted from the phone's own firmware"; shared bits in the org's
`hakios-uefi` repo; **"the two changes every Mu-Silicium port carries: the boot shim copies
the payload following the UEFI image to a reserved address (convention `0xF0000000`, 64 MB);
the boot manager starts the loader from it instead of showing a menu"** — i.e. upstream
boots the loader directly, not the menu. [doc]

**Bring-up method:** `KCONFIG_FRAGMENTS=bringup` kernel + defconfig ladder
`phone_first` → `phone_look` → `phone_metal` → `phone_ufs_check` → `phone_perf`,
read-only levels first. Defconfigs: phone_first/look/metal/ufs_check/perf/bt, debug,
qemu_metal. `Documentation/chipsets.md` gives a bring-up-a-chip recipe and the SPMI
arbiter v7 layout (SM8450/8550/8650 "and their relatives", two buses behind one arbiter,
`spmi { bus}` with `qcom,bus-id`); **"The v7 and v8 layouts have not been run on a phone."**
[doc] [qemu/host]

**What applies to chenfeng:** the porting.md 8 steps; the `boards.py` board workflow
(our `ios-chenfeng-new/` already passes its check); the defconfig ladder for the kernel
stage; the SPMI v7 helper (with the caveat above); the UFS rule — first read through the
UEFI driver, native driver only trusted after `phone_ufs_check` byte-compare. [doc]

**What does NOT apply / does not exist:**
- No ClockDxe, NPA, CESTA, QSEE, or Keymaster anywhere in the repo (zero hits in the
  tree). Upstream has nothing for our four DXE faults. [doc]
- No cliffs/chenfeng/peridot/redwood/renoir board in `arch/arm64/boot/dts/` on `common`.
  The `devices` branch the docs cite does not exist (404). Renoir's resident loader and
  user-space root tree are unpublished ("the gap between this repository and booting Renoir
  from a clean checkout"). [doc]
- GPU driver covers Adreno 642/642L only — **no Adreno 735**; GPU/Metal for chenfeng is
  UniXNU-side work (see §6). [doc]
- Open issues: zero hits for SM8635/cliffs/chenfeng/peridot/ClockDxe/NPA/SPMI/UFS/QSEE/
  Keymaster. Issues #59 (onyx SM8735, loader boots to USB init, blocked on platform early
  init) and #21 (SM8350 post-GIC panic / IMPDEF / UEFI path) bodies unread (GitHub 429).
  PR #69 OpenCore/OpenDuet (ABL starts OpenDuet as Linux, no per-phone Mu-Silicium port;
  QEMU-only, untested on a phone — watch, don't depend on it). PR #68 zeus (SM8450):
  TrustZone PAS calls "resume after interrupted" retry logic. [doc] [unproven — 429-blocked]

## 4. Redwood (`hakios-sm7325` + `hakios-uefi`) — a template, not a donor

**Repos:** https://github.com/oosexgang/hakios-sm7325 (device package, `main`/`43e09ef`,
2026-12-01, 24 commits, 7 stars/8 forks) and https://github.com/oosexgang/hakios-uefi
(U-Boot EFI, *not* a Mu-Silicium port, `main`/`93e98ee`, 2026-11-21, 15 commits; README:
"There are no device profiles in this repository yet."). [doc]

**Device:** POCO X5 Pro 5G, Snapdragon 778G (**SM7325, "yupik"**), Adreno **642L** — a
different SoC package (`KodiakPkg`) and different CPU/GPU generations from chenfeng
(SM8635/Palawan, Cortex-X4/A720/A520, Adreno 735). **What generalizes:** the UEFI port shape
(device package + SoC package + vendor binaries + 2 Mu-Silicium changes), the DXE/APRIORI
driver-list pattern, the TzDxeLA applet-flag patch, and the kernel-side
`board.dts`/`soc.dtsi`/defconfig workflow. **What does not:** clock tables, GIC/CPU details,
panel/GPU specifics, and any binary patch offsets (those are per-binary/per-branch). [doc]

**Structure:** `sm7325-device/board.dts`, `sm7325-device/soc.dtsi`, `configs/` defconfigs,
`device.conf`, `soc.args`, `uefi/` (Mu-Silicium port: `uefi/README.md`, `apply.sh`,
`export.sh`, `files/Platforms/Xiaomi/SM7325DevicePkg`, `files/Resources/Configs/*.toml`,
`files/Resources/DTBs/*.dtb`, `files/Binaries/sm7325-device` — vendor drivers, **not
tracked**, only a README documenting patches is kept), `uefi-profiles/qualcomm/sm7325-device`
(U-Boot profile), `firmware/sm7325-device/` (committed blobs), `DOCS/building.md`,
`DOCS/storage.md`. [doc]

**What redwood's UEFI port does about the drivers:** **No skips, no ClockDxe patch.**
`SM7325DevicePkg/Include/DXE.inc` and `APRIORI.inc` list the full vendor set in order,
including ClockDxe, SPMIDxe, PmicDxeLa, UFSDxe, TzDxeLA (and `ScmDxeLA.inf`), with
NpaDxe/RpmhDxe/CmdDbDxe/PwrUtilsDxe before ClockDxe, same as peridot. No `QseeComDxe`
anywhere. Documented binary patches (`uefi/files/Binaries/sm7325-device/README.md`,
firmware `OS1.0.3.0.UMSMIXM` / `BOOT.MXF.1.0-00852-LAHAINA-2.12801.8`) — the entire list:
ButtonsDxe (power key `0x102`→Enter, Gus33000); DALSYSDxe (cache coherence for UFS,
Gus33000); **TzDxeLA (global TZ-applet variable FALSE→TRUE, N1kroks — "to make UEFI not
crash during boot")**; UsbConfigDxe (remove USB deinit on ExitBootServices, Gus33000);
UsbMsdDxe (removable→non-removable, N1kroks). **No ClockDxe, SPMI, Pmic, or UFS patches.**
The port is "modelled on `lisa` (the same `KodiakPkg` SoC package)". [doc]

**SoC closeness note:** the HakiOS docs describe SM7325 and SM7350 only. A new SoC is
"one more file in the package" (`soc.dtsi`). [doc]

## 5. Mu-Silicium upstream (`Project-Silicium/Mu-Silicium`)

**State:** https://github.com/Project-Silicium/Mu-Silicium, `main`/`5588e3f`, 2026-12-05
16:03 UTC ("lime: mark USB PD as working (#2211)"). Local clone 1 commit behind
(`147965d7`, 2026-12-03); the only intervening commits are that one plus Dependabot
submodule bumps (`Common/Mu` #2208, `Mu_Basecore` #2209, 2026-12-03). **No recent changes
to QcomPkg driver handling.** [doc] [local]

**SM8635 work:** no `chenfengPkg` upstream. But the SoC package exists:
`Silicon/Qualcomm/PalawanPkg/` — `PalawanPkg.dsc.inc` + `Library/PlatformSecLib` only.
It defines `SOC_TYPE 0 = SM8635`, `1 = SM7675`; GIC distributor `0x17100000`,
redistributors `0x17180000`; 8 cores / 3 clusters; `armv9.2-a+crypto+rcpc`; SMBIOS
"Snapdragon (TM) 8s Gen 3 @ 3.00 GHz" / part number "SM8635"; includes
`QcomPkg/QcomPkg.dsc.inc` and adds `QcomPkg/Drivers/IortDtDxe`. **No ClockDxe tables,
NPA tables, or guidance for a new SoC's clocks** — those live in the vendor binaries.
[doc]

**What a new platform package must provide** (from the peridotPkg/chenfengPkg/
SM7325DevicePkg shape): `<name>.dec`, `<name>.dsc` (includes the SoC `dsc.inc`, e.g.
`!include PalawanPkg/PalawanPkg.dsc.inc`, sets `SOC_TYPE`, memory-map PCDs, SMBIOS
strings, framebuffer size), `<name>.fdf`, `DeviceBuild.py`, `Include/{DXE.inc,
APRIORI.inc, RAW.inc}` (driver list), `Library/{MemoryMapLib, ConfigurationMapLib}`
(`ConfigurationMapLib.c` supplies the `uefiplat.cfg` values Qcom drivers query at
runtime). Vendor drivers come from the `Binaries` submodule (`Binaries/<device>/QcomPkg/
Drivers/...`, extracted from the phone's own firmware). [doc]

**Practical new-SoC walkthrough (external, highly relevant):** squadri.me "Windows on the
Nothing Phone (3a)" Part 2 (https://squadri.me/posts/asteroids-woa-2-uefi-project/) and
Part 3 (https://squadri.me/posts/asteroids-woa-3-going-green/): new SoC `MilosPkg` copied
from **`PalawanPkg`** ("closest supported SoC: same generation, same GIC layout"), device
package copied from `bale_bPkg` (Realme GT Neo6, a Palawan phone on the same `BOOT.MXF.2.1`
branch); first boot hangs at `PmicDxe.efi`; fix is binary patching with `llvm-objdump`/
`llvm-mc`/`cmp -l`. Part 3's donor-patch table is reproduced in §2.2. [doc]

**Related repo:** https://github.com/Project-Silicium/Device-Binaries (HEAD `f878f991`,
785 commits) holds per-device `QcomPkg` binaries + patch READMEs at repo root per device
(`bale_b`, `peridot`, `muyu`, `salami`, …). **No `chenfeng` directory exists there.**
Peridot has `.patched.efi` for ClockDxe, SPMIDxe, PmicDxeLa, UFSDxe, TzDxeLA — but **no
peridot README.md documenting what those patches change** (404 at `peridot/README.md`;
same for `muyu/README.md`). The canonical patch documentation is bale_b's README. [doc]

## 6. UniXNU / peridot — the same-SoC precedent

**Repos (all at upstream HEAD, verified 2026-12-06):** `WaLymT/UniXNU-peridot`
(board repo: board.toml, `dts/peridot.dts`, Adreno735 + ShengUfs drivers,
`docs/uefi-bringup.md`, `porting.toml`), `hoshikv/UniXNU-peridot` (a fork of the
UniXNU framework itself with peridot work in it — drivers, `package/UniXNUPkg` — **not**
a clean board repo; it has **no Mu-Silicium platform package and no QcomPkg driver
handling**, so it offers nothing on the ClockDxe/SPMI/UFS faults), `UniXNU/UniXNU`
(framework: tools, component catalog, OS profiles, docs at unixnu.com). [doc] [local]

**Peridot's own bring-up doc** (`peridot-walymt/docs/uefi-bringup.md`, 2026-10-26/27,
real `fastboot boot` on Redmi Turbo 3): stock Mu-Silicium `peridotPkg`, 3 MiB
`SILICIUM_UEFI.fd`, BootShim, menu appears on panel. **It records no ClockDxe/SPMI/UFS
hang** — its three fixes are elsewhere: (1) the entry-arg HOB has no producer in
Mu-Silicium (inject it in `SiliciumPkg/Sec/Sec.c` *after* `ProcessLibraryConstructorList()`);
(2) the stock DTB's `/chosen/linux,initrd-start/end` are stale (patch to `0x11000000` +
size); (3) `unixnu.toml` needs VFAT long-name slots. Boot image must be header v0 +
pagesize 4096. [phone] (peridot, via the doc)

**Peridot's UEFI driver handling:** upstream `peridotPkg` includes every problem driver
(ClockDxe, SPMIDxe, PmicDxeLa, UFSDxe, TzDxeLA + `ScmDxeCompat.inf`, not `ScmDxeLA.inf`),
with NpaDxe/RpmhDxe/CmdDbDxe/PwrUtilsDxe dispatched **before** ClockDxe and PmicDxeLa
dispatched early (right after TLMM, before UFSDxe/ClockDxe). No driver is commented out
except `RscDxe` and `GLinkDxe`. The fix is patched binaries via `.inf` (see §2). [doc]

**Peridot's kernel-side achievements** (unixnu.com/peridot-walymt, 2026-11-15): XNU on 8
cores, framebuffer console, native UFS GPT read, **mounts real APFS RestoreRamDisk from UFS
userdata, launchd runs**. [phone] (upstream's device page)
**Muyu** (Xiaomi Pad 7 Pro, SM8635, unixnu.com/muyu): iPadOS 17.7.11 boots to desktop,
Adreno 735 GMU cold-start + full HFI 2026-10-30, GX rail blocked (RPMh ARC voter). [phone]
Other SM8635 boards in the UniXNU registry: `braveark` (tattwamashi/UniXNU-braveark,
"XNU BSD init on 8 CPUs"); peridot's docs cite `yehua123-oos/UniXNU-muyu` and
`tattwamashi/UniXNU-braveark` as SM8635/cliffs references. [doc]

**No chenfeng/cliffs work upstream:** upstream `devices.toml` (local clone = upstream
HEAD) has no `chenfeng` entry (the c-block runs camellia → cas → cepheus → cheeseburger →
chiron → clover → cmi → cupid). [local]

## 7. GitLab and the web — chenfeng search results

- **GitLab `xiaomi-chenfeng`:** 11 LineageOS repos only, last activity 2026-10-17, no
  UEFI/EDK2/HakiOS content (re-checked 2026-12-06; unchanged from the 2026-12-06 survey).
  [local]
- **Web/GitHub/GitLab search** (SM8635 UEFI, "cliffs" UEFI, chenfeng Mu-Silicium/UEFI,
  ClockDxe SM8650/SM8635, QcomPkg SPMI/NPA, HakiOS porting a new phone, iOS on SM8635):
  **no public chenfeng UEFI/HakiOS port exists** in search results. Best sources: squadri.me
  Parts 2 & 3 (above), unixnu.com/peridot-walymt and unixnu.com/muyu, the HakiOS and
  Mu-Silicium repos, and the Device-Binaries patch READMEs. GitHub code search needs auth
  (401) — not pursued. [doc]
- **hakios-developers.com:** a JS single-page app (port registry + forum). No technical
  docs; no chenfeng entry confirmed (the list is JS-rendered and not enumerable, so absence
  is not proven). [doc]
- **CESTA background** (linux-msm series, Jagadeesh Kona, 2026-04-20): CESTA = Client State
  Aggregator; the CRMC sub-block holds clock frequency LUTs; clocks are scaled by votes to
  CRM, not by programming clock-controller registers directly. This is consistent with our
  observation that ClockDxe's CESTA processing is a vote/dependency operation, not a
  register write. [doc]
- **QSEECOM:** deprecated, replaced by SMCInvoke from SM8x50. [doc]

## 8. Local facts that ground the recommendations (our own phone evidence)

These are from the build record (`BUILD-ATTEMPT.md` §6.51–§6.68), all [phone] unless noted.

- **ClockDxe** hangs deterministically on chenfeng in Loop 4's 0xa514 sub-entry processor
  (`Clock_CESTADisableDependencies`). Loop 4 has exactly 2 entries: entry 0 = **cam_cesta**
  (MMIO `0xadda000`), entry 1 = **pcie_cesta** (MMIO `0x1d05000`). The hang is in the 0x4688
  name→clock-id resolver → 0x3d4c client-list walk, which appears cyclic/corrupt for the
  camera clocks: sub[2] `cam_cc_drv_ahb_clk` (id 0x10048) hangs, sub[1] `cam_cc_drv_xo_clk`
  (id 0x1004f) hangs, sub[0] `gcc_camera_ahb_clk` (id 0x100ce) never observed (its resolver
  call was never reached). Pcie_cesta's sub-table is NULL with count 0 — its 0xa514 is a
  no-op; skipping entry 0 only (build 23) still faults at SPMI, so entry 1 is not the
  enabler. The clock tables are chenfeng's own stock tables — no config blob exists to
  transplant (the transplant path is dead). Resolver bypass was judged UNSAFE because
  0x3edc (the action step) walks the same corrupted list. [local]
- **SPMI fault** (original, still open): PmicDxeLa's first SPMI transfer faults — ELR
  `0xC1BD2700` (SPMI+0x3700, `ldr w9, [x3, x4]`), FAR `0xC751008` (channel 0x251),
  ESR `0x96000010` (DFSC 0x10, bus transaction failed). The SPMI arbiter's clock is dead,
  tangled with the camera-clock work: Loop 4's processing enables something the arbiter
  needs (proven by the bisection builds), and the enabler is inside entry 0's sub-table,
  untested because the resolver hangs on sub[2] then sub[1]. [local]
- **NPA assert (resolved):** `ASSERT npa_graph.c +944: 0` was our own DebugPrint stub
  (76 bytes at 0x1e7a0) overwriting the QDSS NPA resource definition at ClockDxe+0x1e790.
  Moving the stub to 0x1e900 killed both the assert and the later wild-PC abort. NpaDxe
  is back to stock. [local]
- **UFS assert:** sense data `70 00 02 00 / 00 00 00 0a / 00 00 00 00 / 04 02 00 00`
  (sense key 0x02 NOT READY, ASC 0x04 / ASCQ 0x02 "logical unit not ready, initializing
  command required"), `ASSERT_EFI_ERROR (Status = Device Error)`; phone then reset into
  installed Android. [local]
- **QSEE/Keymaster assert:** inside TzDxeLA (there is NO standalone QseeComDxe — the code
  is compiled into TzDxeLA.efi): `LoadImageFromPartitionUsingGuid Failed: 14`, status 0xE
  = Not Found — because UFS is skipped. [local]
- **Build 28 (`boot.img.skipqsee`, sha `0544604b…`, FD `6ed10ab1…`)** is the furthest
  image: Loop 4 neutralized + PmicDxeLa + UFSDxe + TzDxeLA entries neutralized; dispatch
  reached FeatureEnablerDxe. Remaining drivers to BdsDxe (the UEFI menu), 14 APRIORI
  entries: SimpleFbDxe, PILProxyDxe, PILDxe, SPSSDxe, GLinkDxe, WatchdogTimerDxe,
  SecurityStubDxe, EmbeddedMonotonicCounter, RealTimeClockRuntimeDxe, PrintDxe,
  DevicePathDxe, CapsuleRuntimeDxe, HiiDatabaseDxe, then BdsDxe. **User test result for
  build 28 is still awaited** as of this writing. [local]
- **Fix-later list:** UFSDxe LUN init, SPMI arbiter clock / 0x3d4c list corruption,
  ClockDxe Loop 4, TzDxeLA/QSEE/Keymaster. [local]
- **Known orthogonal issues (not current blockers):** `uefiplat.cfg` missing from the FD
  (GUID DDE58710, absent from RAW.inc — source of the recurring "region not present in cfg
  file" / "CPU_Vectors region not present in cfg file" error); `uefipil.cfg` and
  `QcomChargerCfg.cfg` are peridot's versions (stock versions extracted to
  `chenfeng/tools/cfgtrans/`). Cleanup build after boot works: add uefiplat.cfg, swap in
  stock configs. [local]

## 9. How upstream handles each of our current blockers

| Blocker | Upstream handling | Applies to chenfeng? |
|---|---|---|
| **ClockDxe Loop 4 hang** (0x4688 resolver → 0x3d4c list walk) | Peridot: neutralize whole 0xa5a0 (CESTA init). Bale_b: neutralize only 0xa514 (`Clock_CESTADisableDependencies`). Redwood: no patch — its ClockDxe doesn't hang (different SoC/build). HakiOS kernel: nothing (no ClockDxe in repo). | **Yes, directly** — both functions are byte-identical in chenfeng's build at the same offsets (§2.1). But neither donor patch fixes the SPMI arbiter (see below); both only get past ClockDxe. |
| **SPMI arbiter clock dead** (fault SPMI+0x3700, FAR channel 0x251) | Peridot/bale_b: stub the SPMI transfer wrapper (0x154c) + the arbiter channel-enumeration function (0x2d68) so the bus is never driven, and make PmicDxeLa believe its writes succeeded (0x1304c) while NOPing the post-init detection polls (0x39b8/0x39c0). The arbiter clock is never fixed — it is bypassed. | **Yes, directly** — SPMIDxe is byte-identical (§2.1); PmicDxeLa by fuzzy match (§2.1). This is the fastest path past the fault, and it defers the real arbiter fix. |
| **UFSDxe LUN not ready** (sense 02/04/02) | Bale_b/peridot: replace the sleep/state check with SCSI START STOP UNIT (start, active) at the `cmp w20, #208` site; no hibernate-exit cave (link already active). Redwood: DALSYSDxe cache-coherence patch only. HakiOS kernel: first read through the UEFI driver; native driver only after `phone_ufs_check` byte-compare. | **Yes** — the patch site is verified at chenfeng's 0xaee0/0xaee4 (§2.3); the START UNIT function target still needs fuzzy-matching. |
| **TzDxeLA / QSEE / Keymaster load fails** (status 0xE, GUID E6287857…) | Peridot/bale_b/redwood: **one byte** — the global TZ-applet flag FALSE→TRUE. There is no QseeCom driver to skip or include anywhere (redwood, peridot, chenfeng); the code is inside TzDxeLA. HakiOS kernel: nothing (QSEECOM deprecated, replaced by SMCInvoke from SM8x50). | **Yes, by finding the flag's readers** — do NOT copy peridot's 0xe568 offset (different build). Note: our current failure is "Keymaster image not found because UFS is skipped" — the flag patch addresses a different (earlier) TzDxeLA crash, so the Keymaster load path should be re-tested *after* UFS works. |
| **DXE dispatch to BDS/menu** | Peridot: menu appears with stock peridotPkg + BootShim (uefi-bringup.md). Redwood: full driver list, no skips. HakiOS: boot manager starts the loader directly (0xF0000000, 64 MB), no menu. | **Yes** — the menu is the proven peridot milestone; the direct-loader convention is a later decision. |
| **Entry-arg HOB / initrd-start / VFAT** | Peridot uefi-bringup.md: inject the HOB in `SiliciumPkg/Sec/Sec.c` after `ProcessLibraryConstructorList()`; patch `/chosen/linux,initrd-start/end` to `0x11000000` + size; VFAT long-name slots in `unixnu.toml`. | **Yes** — these are already on our TODO(verify) list; apply after BDS works. |
| **Adreno 735 GPU / Metal** | HakiOS GPU driver covers Adreno 642/642L only (no 735). Muyu (SM8635): GMU cold-start + full HFI 2026-10-30; GX rail blocked (RPMh ARC voter). Peridot: Adreno735 driver in the board repo. | **Partially** — GPU work is UniXNU-side (peridot/muyu), not HakiOS-kernel-side, and comes after the loader runs. |

## 10. Recommendations — the shortest path to a booting image on chenfeng

Ordered; each step is testable on the phone with `fastboot boot` (RAM only).

1. **Replace the whole-driver skips with peridot's narrow patches, one driver at a time,
   narrowest first** (squadri's rule: "patch the narrowest thing that works"; "test parts
   separately"). The whole-driver skips (builds 26–28) proved the dispatch *can* proceed;
   the narrow patches are what make the drivers actually work. Order by confidence:
   - **(a) UFS first.** Apply the START STOP UNIT patch at chenfeng's 0xaee0/0xaee4
     (fuzzy-match peridot's 0xb9a0 START UNIT function first — §2.3). Highest confidence:
     our sense data is exactly the symptom this patch fixes on a same-branch phone, and
     the site is pattern-verified. If UFS comes up, the Keymaster load path and the
     whole post-UFS chain change.
   - **(b) SPMI + PmicDxeLa as a set.** Apply peridot's two SPMI stubs verbatim (0x154c,
     0x2d68 — SPMIDxe is byte-identical) **together with** PmicDxeLa's four patches by
     fuzzy match (0x1304c write→success + 0x39b8/0x39c0 NOPs + 0x13e40). Never the SPMI
     stubs alone (§2.4 — the poll-forever trap). This replaces the PmicDxeLa whole-driver
     skip and should get past the first-SP MI-transfer fault.
   - **(c) TzDxeLA flag.** Find the TZ-applet flag by its readers (adrp+ldrb) and flip it
     to TRUE; re-test the Keymaster load *after* UFS works (the current Keymaster failure
     is a consequence of UFS being skipped, not of the flag). This replaces the TzDxeLA
     whole-driver skip.
   - **(d) ClockDxe — choose the scope by test, not by guess.** Two options, both
     available at known offsets: bale_b's narrow 0xa514 neutralization
     (`Clock_CESTADisableDependencies`) vs peridot's whole-0xa5a0 neutralization.
     Our evidence: skipping Loop 4 (bale_b-equivalent, build 26) and neutralizing whole
     0xa5a0 (peridot-equivalent, build 13) both get past ClockDxe but both leave the SPMI
     arbiter dead — **neither donor patch fixes the arbiter on chenfeng**, because the
     arbiter clock is enabled by 0xa514's 0x3edc action, which hangs in the resolver.
     So: adopt the narrow 0xa514 patch as the standing ClockDxe fix (it keeps the other
     CESTA loops running), and treat the arbiter clock as a separate problem (step 2).
2. **The SPMI arbiter clock is the one genuinely chenfeng-specific problem. Three paths,
   in order of preference:**
   - **(i) Accept the SPMI stub (peridot's way) and fix the bus later.** The stubbed bus
     gets BDS and the loader running; PMIC/SPMI-dependent features (charger, battery,
     regulators) are fixed gradually afterwards — exactly the user's standing skip policy
     ("boot first, fix gradually", 2026-12-06). This is the recommended path.
   - **(ii) Find the enabler.** The prime candidate is sub[0]'s 0x3edc action
     (`gcc_camera_ahb_clk`, id 0x100ce) — a GCC AHB clock whose enable would bring up the
     arbiter's AHB domain. To test it, sub[0] must be reached: skip sub[2]+sub[1] in the
     resolver (they hang) or fix the 0x3d4c list corruption (root cause unidentified).
     Expensive; defer unless (i) blocks the loader.
   - **(iii) Fix the 0x3d4c list corruption.** Root cause unidentified; two different
     records hang, so the corruption is systematic. No upstream help exists (no ClockDxe
     source anywhere). Only pursue if (i) and (ii) both fail.
3. **Keep dispatching to BDS; the menu is the milestone.** 14 APRIORI entries remain
   after FeatureEnablerDxe (§8). Skip any that hang, per the standing policy. Once the
   menu appears, apply peridot's bring-up fixes (§9: HOB injection in `Sec.c`, initrd
   start/end 0x11000000, VFAT long-name slots) before chasing kernel-stage problems.
4. **Then follow the HakiOS bring-up ladder, not the UniXNU one, for the kernel stage:**
   `KCONFIG_FRAGMENTS=bringup` + `phone_first` → `phone_look` → `phone_metal` →
   `phone_ufs_check` → `phone_perf`, read-only levels first; UFS native driver only after
   `phone_ufs_check` byte-compare against the UEFI driver's reads. Our HakiOS board
   package (`ios-chenfeng-new/`) already passes `boards.py` check. [doc]
5. **Decide the menu-vs-direct-loader question after BDS works.** HakiOS convention is
   direct loader start from 0xF0000000 (64 MB); UniXNU/peridot shows the menu. The menu
   is a useful diagnostic milestone; the direct start is a later, small change. [doc]
6. **Do not chase these:** copying peridot's `.patched.efi` files (different builds);
   copying any donor byte offset without verifying it against chenfeng's build (the 0x2e58
   vs 0x2d68 mix-up, §2.2); transplanting clock tables (they are chenfeng's own — no blob
   exists); SM8650/SM8550 clock or power data (not register-compatible, §1); OpenCore/
   OpenDuet (PR #69, QEMU-only, untested on a phone — watch, don't depend on it); the
   `devices` branch of hakios-xnu-kernel (does not exist); a chenfeng board anywhere
   upstream (there is none).
7. **Housekeeping:** fetch the hakios-xnu-kernel updates (local is ~1 day behind upstream
   e72c3ed) and the Mu-Silicium commit (1 commit behind, lime USB-PD — irrelevant, but
   cheap). Do not re-clone either repo (the BootShim patch and chenfengPkg live in the
   local trees). Re-verify the chenfeng `.patched.efi` pairs against peridot's pairs with
   `cmp -l` when porting (§2.5 baseline: chenfeng's files are stock except for our own
   skips).

## 11. Sources

- https://github.com/oosexgang/hakios-xnu-kernel — README, Documentation/porting.md,
  Documentation/chipsets.md, Documentation/drivers.md, arch/arm64/boot/dts/, Kconfig/defconfigs,
  tools/boards.py, issues, PRs #68/#69. HEAD e72c3ed (2026-12-03).
- https://github.com/oosexgang/hakios-sm7325 — device package (redwood). HEAD 43e09ef (2026-12-01).
- https://github.com/oosexgang/hakios-uefi — U-Boot EFI. HEAD 93e98ee (2026-11-21).
- https://github.com/Project-Silicium/Mu-Silicium — HEAD 5588e3f (2026-12-05). PalawanPkg.
- https://github.com/Project-Silicium/Device-Binaries — per-device binaries + patch READMEs
  (bale_b canonical). HEAD f878f991.
- https://github.com/UniXNU/UniXNU — framework. HEAD f383c9f (2026-12-04).
- https://github.com/WaLymT/UniXNU-peridot — board repo, docs/uefi-bringup.md. HEAD 22ee50b.
- https://github.com/hoshikv/UniXNU-peridot — framework fork. HEAD 110dfa9.
- https://github.com/is-qian/UniXNU-muyu — muyu board repo.
- https://squadri.me/posts/asteroids-woa-2-uefi-project/ and
  https://squadri.me/posts/asteroids-woa-3-going-green/ — Nothing Phone (3a) UEFI port,
  bale_b patch table, fuzzy matching, binary bisection.
- https://unixnu.com/peridot-walymt and https://unixnu.com/muyu — peridot/muyu device pages.
- https://gitlab.com/xiaomi-chenfeng — 11 LineageOS repos (re-checked 2026-12-06, unchanged).
- https://hakios-developers.com — port registry + forum (JS SPA, no technical docs).
- Local: `~/workspace/hakios-chenfeng/peridot-chenfeng/` — chenfengPkg, Binaries/chenfeng,
  Binaries/peridot, UniXNU-chenfeng, UniXNU-sm8635-common, `BUILD-ATTEMPT.md` §6.51–§6.68,
  `chenfeng/tools/cfgtrans/`, `chenfeng/peridot-patched-drivers.md`.
