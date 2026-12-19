# ios-chenfeng — iOS on the Xiaomi 14 Civi / Civi 4 Pro

Booting iOS on the Xiaomi 14 Civi / Civi 4 Pro (`chenfeng`, SM8635
Snapdragon 8s Gen 3, Adreno 735, 12 GB LPDDR5X / 512 GB UFS 4.0) via
the UniXNU (HakiOS) flow: a Mu-Silicium UEFI, a UniXNU loader, and a
built XNU kernel, all booted **RAM-only with `fastboot boot`**.
`userdata` (9.4 GB iOS image) is flashed on the owner's explicit
say-so; the boot image is only ever flashed after iOS is proven via
`fastboot boot`.

This is the first public chenfeng port attempt found anywhere. The
donor pool is peridot (POCO F6 / Redmi Turbo 3) and muyu, both
SM8635. No chenfeng UEFI, HakiOS board, or UniXNU device package
existed upstream before this work.

Upstream pins (do not move them without re-verifying the patches):

- UniXNU framework: https://github.com/UniXNU/UniXNU, commit
  `f383c9f` (merge PR #342). Local changes are in `unixnu/patches/`.
- Mu-Silicium UEFI: https://github.com/Project-Silicium/Mu-Silicium,
  commit `147965d7`. The chenfeng device package is in
  `mu-silicium/`; local changes are in
  `mu-silicium/patches/chenfeng-147965d7.patch`.
- OS profile: iOS 27.0.1 (24A446), iPhone 13 (iPhone14,5, A15),
  arm64e, XNU 12377.121.6 — NEW PROJECT 2026-12-10 (user decision).
  The iPadOS 17.7.11 / iPad7,1 work (builds 1–76) is preserved on
  branch `legacy/ipados-17.7.11`. iPhone 13 was chosen because it is
  5G-native (the user rejected iPhone X: a non-5G device likely shows
  no 5G toggle). The `ios-27.0.1-24A446` profile is carried in this
  repo at `chenfeng/profiles/os/ios-27.0.1-24A446/` and installed
  into the framework checkout by `setup.sh` (see BUILD-ATTEMPT.md
  §6.175); its [root] digests/UUIDs are the measured iPhone14,5
  values, the AMFI address is still unknown.

## HANDOFF — current issue for another AI / developer (build 80)

Read this section first if you are picking the project up cold.
Everything below it (build-by-build history, setup, build, test)
is the supporting record; `chenfeng/BUILD-ATTEMPT.md` is the full
engineering log (§6.163 onward for the iOS 27 target).

### Target and host

- Emulated target: **iPhone 13 (`iPhone14,5`, board D17AP) —
  iOS 27.0.1, build 24A446 (Rave24A446), arm64e, 5G-native**,
  XNU 12377.121.6. Chosen over iPhone X because it is 5G-native.
  iPhone X / plain arm64 is only a boot-first fallback. The old
  iPadOS 17.7.11 / iPad7,1 project (builds 1–76) is preserved on
  branch `legacy/ipados-17.7.11`; do not assume its patches apply
  to iOS 27 without re-verifying.
- Host phone: **Xiaomi 14 Civi / Civi 4 Pro (`chenfeng`),
  SM8635 Snapdragon 8s Gen 3, Adreno 735, 12 GB LPDDR5X /
  512 GB UFS 4.0**, unlocked + rooted, slot A. Donors: peridot
  (POCO F6 / Redmi Turbo 3) and muyu, both SM8635. **Never copy
  peridot LBAs/offsets or flash a peridot image on chenfeng.**
- Goal: boot to the iOS home screen, steady incremental progress.
  Roadmap order (owner decision): **software rendering first
  using all cores → Wi-Fi → DPU+GPU together → cellular.**
  Display/SpringBoard/touch come after the current gate; audio,
  camera, Adreno 735 Metal and the X70 modem bridge after a
  home screen.
- Repo rule: any package/repo in the workspace that carries our
  code changes has its **full code in this GitHub repo**; only
  untouched packages/repos are downloaded by `setup.sh`. No
  build script mutates workspace sources while building an
  image — changes live as clean tracked code/patches, scripts
  verify only.

### Architecture in one paragraph

Mu-Silicium UEFI (chenfengPkg) → UniXNU loader → prelinked XNU
kernel (39 bundles incl. APFS/AMFI/Image4/IOStorageFamily,
PAC 81-site IORPC fix, FIPS seal recomputed) booted RAM-only
via `fastboot boot`. Native drivers (UFS `NativeUfs`, software
AES `NativeAES`) are linked into the kernel fileset and bound
to original Apple kext symbols through a reviewed fixture.
Fileset binding state: **stubbed 3 functions / 3 refs**
(sandbox, AppleARMPlatform, IOAudio2Family), **missing 1**
(IOHID, fail-closed), `personalities_dropped []`,
cpusubtype `0xc0000002` root == members. PAC is never weakened,
stripped, or disabled; authenticated pointers are fixed by
correct discriminator signing / chained fixups, never by
removing authentication.

### Storage: SHNGROOT userdata (already flashed, do not reflash)

`userdata` holds SHNGROOT v1 `userdata-root.img`
(15,526,264,832 bytes, sha256
`735b3d5dcf7d609536b7be08dbdf08a0ac3d3f1d80fa8ddba2185387d69c973b`),
flashed 2026-12-12. Two raw APFS windows:

- OS window @0x100000, 9,512,681,472 bytes,
  `Rave24A446.D17OS`, volume UUID
  `B08D232D-F181-419C-A87D-CE38D6352193` — mounts as root.
- SystemOS cryptex window @0x237100000, 6,012,534,784 bytes,
  `Rave24A446.D17SystemCryptex`, volume UUID
  `0EC65A97-A5B0-45BA-9D60-8BBDF79A8A66` — one volume,
  fs_index 0, sealed, root contains `System/` + `usr/`.
  The dyld split cache lives here:
  `System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e`
  plus segments `.01`–`.77`. There is **no**
  `dyld_shared_cache_arm64e_x1` file on disk and no single-file
  cache. No DYLD/AppOS window, no Preboot-role volume.

Rebuild userdata only via `./build-user-data.sh` (AEA decrypt on
Linux via blacktop `ipsw`, `chenfeng/tools/build-shngroot.py`);
**userdata reflash is NOT needed for the current issue.**

### The current gate (build 80)

Gate passes only when **dyld loads libSystem and launchd stays
alive** (then core daemons start). Build 75 fixes the `_csfg_get_csblob`
misbinding in `XnuPrelink` exposed once build 74 passed TrustCache/AMFI,
and is ready for RAM-only video testing.

What already works, proven on device (build 72 + build 73 RAM-only videos):

- APFS mounts the real OS volume as root; devfs up; swap on.
- Image4 gate opens; NativeAES (real AES-CBC) registers;
  magazine slots reset; AMFI loads (`com.apple.driver.AppleMobileFileIntegrity`).
- launchd execs as pid 1 (`grade sub=2 feat=80000000 host=2`);
  **libignition completes** (`hello from launchd.1`,
  `goodbye: ignition sequence complete`).
- SystemOS cryptex mounts and verifies cleanly (`media boot1
  dev=/dev/disk1s1`, `verify sys=0 usr=0 cache=0 seg=0 main=0
  alt=2/2`, `cachehdr err=0 resid=0 magic=[dyld_v1 arm64e]`,
  `negpurge dirs=12/12 err=0`, `graft ok=1 probe=0/0/0/2/0/0/0/0`).
- **Build 73 fixed the `EBADF` cacheDirFD gate** (`WhatsApp Video
  2026-12-17 at 01.39.27.mp4`): `/System/Library/Caches/com.apple.dyld/`
  opens `err=0` after `libignition`, and `dyld_shared_cache_arm64e_x1 ->
  dyld_shared_cache_arm64e` opens with **`err=0`**. Build 73 then hit
  AMFI code-signature registration (`fcntl(fd, F_ADDFILESIGS_RETURN)` ->
  `mac_vnode_check_signature` -> `AMFI: '...dyld_shared_cache_arm64e':
  unsuitable CT policy 0 for this platform/device, rejecting signature`,
  `check_signature[pid: 1]: error = 1`, `code signature registration for
  shared cache failed`) because no trust cache was loaded in `payload.img`
  (`trust_cache_sha256: null`, `no external trust caches found (segment
  length is zero)`).
- **Build 74 loaded 4/4 TrustCaches cleanly** (`WA_1797454246699.mp4`):
  `attempting to load 4 external trust cache modules`, `loaded external
  trust cache module: 0..3`, `completed loading external trust cache
  modules`. `launchd`, `dyld`, and `dyld_shared_cache_arm64e` all passed
  AMFI signature validation without `CT policy 0` rejections, then
  panicked in `mmap -> mac_file_check_mmap -> AMFI (0xfffffff008e90ee4) ->
  csblob_find_blob_bytes(0, 0x86f94317a637, 11, 0xfade8181)` (`far=0`,
  `x22=0xfffffff5daf0807c` in DATA heap).
- **Build 75 fix (`fileset-24A446-d17ap-symbols.json`)**: `0xfffffff00a6c9508`
  (84 B, tail-calling `ubc_cs_blob_get`) is `_csfg_get_csblob`, not
  `_csfg_get_identity` (`0xfffffff00a6c9674`, 164 B). Rebound `0xfffffff00a6c9508`
  -> `_csfg_get_csblob` (`0xfffffff00a70b2cc`) and `0xfffffff00a6c9674` ->
  `_csfg_get_identity`, rebuilt kernel + payload (`--trust-cache`), and
  verified AMFI stub `0xfffffff008eb53f8` via `check-csfg-binds.py`.

What actually failed in build 72 (proven from the build72 video +
IPSW `RestoreRamDisk` `/usr/lib/dyld` disassembly):

```text
cryptex72 dyld env set prev=0
shared_region: [1(launchd)] check_np(0x16ef288c8) ... start=0 err=12
cryptex72 namei pid=1 n=1 path=/private/preboot/Cryptexes/OS/System/Library/Caches/com.apple.dyld -> err=0
...
libignition: 1: goodbye: ignition sequence complete
shared_region: [1(launchd)] check_np(0x16ef27f48) ... start=0 err=12
dyld[1]: result from check_np(): -1, errno 12
cryptex72 namei pid=1 n=2 x1=1 path=dyld_shared_cache_arm64e_x1 -> dyld_shared_cache_arm64e
cryptex72 namei-ret pid=1 n=2 err=9 x1=1 path=dyld_shared_cache_arm64e_x1
cryptex72 namei pid=1 n=3 x1=0 path=dyld_shared_cache_arm64e -> dyld_shared_cache_arm64e
cryptex72 namei-ret pid=1 n=3 err=9 x1=0 path=dyld_shared_cache_arm64e
cryptex72 namei pid=1 n=4/5 /usr/lib/libSystem.B.dylib err=2 -> namei-retry -> namei-retry-ret err=2
dyld[1]: Library not loaded: /usr/lib/libSystem.B.dylib (no such file, not in dyld cache)
launchd[1] fatal signal 6 -> critical-exit panic (initproc)
```

Key facts established from code + video:

1. **Build 72 failed with `err=9` (`EBADF`), NOT `err=2`**, on
   both `dyld_shared_cache_arm64e_x1` (`n=2`) and plain
   `dyld_shared_cache_arm64e` (`n=3`): iOS 27 `dyld` DOES fall
   back to the plain name automatically in `preflightMainCacheFile`,
   and both failed with `EBADF` in `namei_setup_at_dir ->
   vnode_getfromfd()`. (`err=2` was only `/usr/lib/libSystem.B.dylib`,
   which lives solely inside the shared cache.)
2. **Exact `EBADF` mechanism (`dyld` disassembly `CacheFinder` +
   `_ignite`):** `kern_exec.c` set `DYLD_SHARED_CACHE_DIR` in
   pid 1's `init_envp`, which caused `dyld::CacheFinder` to call
   `open(DYLD_SHARED_CACHE_DIR, 0, 0)` **before** `_ignite()`.
   Because pid 1 starts `load_init_program` with an empty fd table
   (fds `0..2` free), `open()` received **`fd = 0`** (`n=1 err=0`).
   `_ignite()` (`getpid() == 1`) then unconditionally reserved fds
   `0..2` via `__open_as` (`dup2` overwriting `fd = 0`!) and called
   `close(0); close(1); close(2);` on exit. `CacheFinder` kept its
   stale `cacheDirFD = 0`, so `preflightMainCacheFile`'s
   `openat(0, ...)` hit `EBADF (9)` — and build 72's `namei-retry`
   only caught `ENOENT`, never `EBADF`.
3. **`DYLD_SHARED_CACHE_DONT_VALIDATE=1` does not exist** in iOS 27
   `dyld`; `DYLD_SHARED_CACHE_DIR` IS read by `CacheFinder` for pid 1
   even on platform `launchd`.
4. **Build 73 fix** (`chenfeng-cryptex-mount.patch`, §6.241):
   - Remove `DYLD_SHARED_CACHE_DIR` (and `DYLD_SHARED_CACHE_DONT_VALIDATE`)
     from pid 1's `init_envp` in `bsd/kern/kern_exec.c` (keeping
     `DYLD_FALLBACK_LIBRARY_PATH=/private/preboot/Cryptexes/OS/usr/lib`),
     so `CacheFinder` runs `_ignite()` first with `cacheDirFD = -1` and
     then opens the already-grafted `/System/Library/Caches/com.apple.dyld/`
     **after** `_ignite()` finishes `close(0..2)`.
   - Extend `namei-retry` in `bsd/vfs/vfs_lookup.c` from `error == ENOENT`
     to `(error == ENOENT || error == EBADF)` so any user `*at(bad_dirfd, ...)`
     dyld cache lookup also recovers to `/private/preboot/Cryptexes/OS/...`.
5. Dead ends, do not retry: APFS mount via `kernel_mount`
   variants that mount an empty volume (enum5), name-in-blob
   mount variants (all ENOENT, builds 54–61), FAT/HFS+
   repackage (no msdosfs/hfs, no Linux APFS creation),
   probe21 (stopped, never retry), copying peridot anything.

Next test gate (build 75):

- Watch early trust-cache init (~35–50s): `loaded external trust cache
  module: 0..3`, `completed loading external trust cache modules`.
- Watch late boot (last ~60–90s from `load_init_program` / `libignition`,
  1 frame every 5–7s is plenty): `n=2` `dyld_shared_cache_arm64e_x1 ->
  dyld_shared_cache_arm64e` `err=0`, `mmap`/`mac_file_check_mmap` completes
  with NO `csblob_find_blob_bytes` NULL-deref panic, `shared_region` maps,
  no `Library not loaded: /usr/lib/libSystem.B.dylib`, and `launchd` /
  core daemons start.

### Files/patches that own this issue

- `chenfeng/patches/xnu-12377/chenfeng-cryptex-mount.patch` —
  cryptex mount loop, graft, probes, namei trace/translation/
  retry (gated `chenfeng-cryptex-mount=1`).
- `chenfeng/patches/xnu-12377/chenfeng-dyld-arch-identity.patch`
  — A15 identity, FEAT mask, grade log, cachehdr,
  shared_region diagnostics (gated `chenfeng-a15-identity=1`).
- `chenfeng/patches/xnu-12377/peridot-cryptex-graft.patch`,
  `peridot-cryptex-init.patch`,
  `peridot-vm-unix-cryptex.patch` — framework owner graft /
  shared_region cryptex handling (adapted, verify before reuse).
- `chenfeng/profiles/os/ios-27.0.1-24A446/` — OS profile
  (root UUIDs/digests measured; AMFI address unknown;
  `app-macho-architecture` added build 71).
- Regression checks (each FAILED on the prior kernel, PASSED
  on the fixed one — keep this discipline):
  `chenfeng/tools/check-cryptex-mount.py`,
  `check-dyld-cache-x1.py`, `check-dyld-cache-x1-pid1.py`,
  `check-dyld-arch-identity.py`, `check-dyld-cache-retry.py`,
  `check-dyld-cache-ebadf.py`.
- Full log: `chenfeng/BUILD-ATTEMPT.md` §6.222–§6.240 for the
  cryptex/dyld gate; §6.209–§6.221 launchd/libignition;
  §6.163–§6.208 prelink/binding/PAC bring-up.

### Build / test loop

```sh
./setup.sh            # workspace + patches + toolchain (idempotent)
# kernel + payload: see "How to build" below
# assemble: chenfeng/tools/splice67.py + check67.py
#   (FD VERIFICATION PASSED + BOOTIMG VERIFICATION PASSED)
fastboot boot boot.img.ramdisk67-build92   # RAM-only, never flash boot
```

- Bump `chenfeng/BUILD_NUMBER` and the `chenfeng-build=N` boot
  arg together every build; update this README in the same
  commit; push every change to GitHub (pull first).
- Test evidence is a phone video of the fb console; wait at
  least 3 minutes before calling a boot hung. Watch for
  `namei-retry-ret err=0`, `shared_region file=1 ... reject=0`,
  and absence of `Library not loaded`.
- Kernel rebuild is needed for any cryptex/dyld patch change;
  firmware rebuild usually is not; userdata reflash is not.

### Safety rules (non-negotiable)

RAM-only `fastboot boot` until iOS is proven; flash custom
boot only at the very end. Never flash protected partitions
(xbl/abl/hyp/tz/uefi/GPT/persist/modemst/fsg/fsc/dtbo/vbmeta/
vendor_boot). No ZestOS boot, no Android recovery, no factory
reset. A refused boot can mark slot a unbootable —
`fastboot set_active a`. Never publish device serial/cpuid/
chip id; repo `chenfeng/local.toml` stays a placeholder, the
real chip id lives only in the gitignored workspace copy.
Never commit IPSW/ROM/userdata/boot images/FD/secrets/device
IDs. Never weaken PAC.

### Bring-up priority & post-home-screen roadmap

- **Immediate focus**: software rendering path first (GPU/Metal later) to reach Home Screen, with **USB + Wi-Fi** prioritized early for SSH and live log collection from PC to speed up debugging.
- **After Home Screen (locked easy → hard order)**:
  - **Easy (1–15)**: (1) Battery % / charging status, (2) Buttons — power/volume, (3) Brightness slider, (4) Vibration / haptics basic, (5) Torch / flashlight LED, (6) Accelerometer, (7) Gyroscope, (8) Magnetometer / compass, (9) Proximity sensor, (10) Ambient light sensor, (11) Barometer, (12) Speaker audio out, (13) Mic audio in, (14) USB charging / data / MTP-like file transfer, (15) Screenshot / screen recording basic.
  - **Medium (16–40)**: (16) Touch multi-touch / palm rejection, (17) Wi-Fi scan/connect, (18) Bluetooth scan/pair, (19) GPS / GNSS location, (20) Earpiece / call audio routing, (21) Headphones USB-C audio, (22) Auto-rotation / raise-to-wake, (23) Always-on display basic, (24) Thermal sensors / throttling, (25) Power management / sleep-wake / suspend, (26) NFC basic read, (27) IR blaster if present, (28) Hall sensor / flip cover, (29) SAR / grip sensors, (30) Flicker / color temperature sensor, (31) Rear camera photo, (32) Front camera photo, (33) Camera flash sync / autofocus, (34) Video recording 1080p, (35) HEVC hardware decode, (36) HEVC hardware encode, (37) AirDrop / AirPlay basic, (38) Hotspot Wi-Fi tethering, (39) VPN / network extensions, (40) Dual SIM detection / eSIM basic.
  - **Hard (41–61)**: (41) DPU display (120Hz, VRR, HDR, color calibration), (42) GPU Metal acceleration, (43) OpenGL ES acceleration, (44) Vulkan/Turnip backend, (45) Cellular LTE data, (46) Cellular voice calls VoLTE, (47) SMS / iMessage relay, (48) 5G NR data, (49) 5G voice VoNR, (50) Camera ISP (HDR, night mode, portrait, ultra-wide, telephoto), (51) 4K60 video / OIS/EIS stabilization, (52) Face unlock / Face ID emulation, (53) Fingerprint under-display, (54) Secure Enclave / SEP emulation & keychain, (55) Apple ID / App Store / FairPlay, (56) iCloud / APNs push notifications, (57) Wallet / Apple Pay NFC payment, (58) UWB / precision finding, (59) Satellite SOS, (60) Emergency SOS / crash detection, (61) Full power/thermal daily-driver stability.

### Recent commits

- Build 92 (`boot.img.ramdisk67-build92`, 95,432,704 bytes, sha256
  `cf06447d3e1f99e057f7e0be95c3713a879077b43d8b67f1ece45c77cfdfa1ae`)
  — build91 video (`WA_1797676611553.mp4`, 271.21 s; ran ~25 min)
  proved both the restored trust cache and build90's
  `_unixnu_kernel_stack_shift` fix worked: `xpcproxy[100]`
  (`com.apple.deviceconfigurationd`) cleared AMFI without the
  `OSEntitlements.cpp:863` panic, ~100+ daemons spawned including
  `SpringBoard[30]`, `backboardd[65]`, and `logd[28]`, and
  `keybagd[50]`/`sharingd[70]`/`distnoted[101]`/`remoted[49]`/
  `DumpPanic[52]`/`mobiletimerd[54]`/`backboardd[65]` all exec'd and
  triggered shared-region unnest. Then `launchd` logged
  `Flushed 44 logs [limit: 20]` (right after `logd[28]` launched) and
  `vm_unix.c` hit `shared_region_unnest_log_count_threshold` (5 per
  10 s), leaving the fb console silent with no panic or fatal signal.
  Add `chenfeng-hb-diag92.patch` (30 s `thread_call` heartbeat
  printing uptime, proc/zombie/`xpcproxy` counts, VM page/compressor
  counts, exec/exit totals + last exec/exit, and live PIDs for
  `SpringBoard`/`backboardd`/`logd`/`runningboardd`/`keybagd`/
  `CommCenter`/`IOMFB`, plus `exit92` logging even for `rv==0` exits
  of key daemons) to distinguish live/idle userspace vs 2 GiB
  `dram_size` OOM/thrashing vs deadlock, add `check-hb-diag92.py`,
  rebuild kernel (`623bf16e…`) + `--trust-cache` payload
  (`d84e7474…`) + `splice67.py` (§6.260).
- Build 91 (`boot.img.ramdisk67-build91`, 95,432,704 bytes, sha256
  `55c19d4d291c620a8040adf042f91bdf4888caa47ca5fc162ea0f6ba6e059965`)
  — build90 video (`WA_1797674200220.mp4`, 284.75 s / ~4m45s) booted
  `chenfeng-build=90`, then failed early in `launchd[1]` / `dyld[1]`
  with `AMFI: '/sbin/launchd': unsuitable CT policy 0`,
  `AMFI: '/usr/lib/dyld': unsuitable CT policy 0`, and
  `AMFI: '...dyld_shared_cache_arm64e': unsuitable CT policy 0` →
  `dyld cache '(null)' not loaded` → `Library not loaded:
  /usr/lib/libSystem.B.dylib` → `initproc failed to start`. Root
  cause: build90's `payload.img` had been rebuilt manually without
  `--trust-cache` (`payload.json` had `trust_cache_sha256: null`, and
  `kernel.macho.trustcache` + ADT `TrustCache` node were missing;
  `check-ios-trustcache.py` failed on build90), so build90 never even
  reached its `_unixnu_kernel_stack_shift` fix. Rebuild `payload.img`
  with `--trust-cache chenfeng-trust.bundle` (sha256
  `898594b109aaf040a65803787ba4c892c14b481e7dadf1877d2f9d70e7d43f6a`),
  keep the verified build90 `kernel.macho` unchanged
  (`5173559518c3381265d7bcfb00abbb19bf47561f8b43614c59849e32cd6c998a`),
  bump `BUILD_NUMBER`/`chenfeng-build=91`, and re-assemble with
  `splice67.py` (`BOOTIMG VERIFICATION PASSED`; FD byte-identical to
  build89; all regression checks pass including
  `check-ios-trustcache.py` and `check-kernel-stack-shift90.py`) (§6.259).
- Build 90 (`boot.img.ramdisk67-build90`, 95,432,704 bytes, sha256
  `515c36afd10b1ef00a45a1d27fdc4977b29b269022cce204a125984a185e8b20`)
  — build89 video (`WA_1797625775794.mp4`, 269.85 s) passed
  `IOUserClient::copyClientEntitlementVnode` and spawned ~100 daemons
  (`SpringBoard[30]`, `runningboardd[29]`, `backboardd[65]`,
  `CommCenter[97]`, `fseventsd[98]`, `iomfb_fdr_loader[99]`,
  `deviceconfigurationd[100]`, `uarpd[37]`, `uarpassetmanager[38]`,
  `healthd[40]`, `tccd[43]`, `powerd[44]`, `WirelessRadioMan[47]`,
  `seld[53]`), then panicked in `xpcproxy[100]` (`tid 309`,
  `com.apple.deviceconfigurationd`) inside `_mac_vnode_check_signature`
  → AMFI `0xfffffff008e99d18` → `OSEntitlements_asdict` →
  `ce_dict_to_osdict` → `ce_elem_to_osobject`
  (`"AMFI: failed to create OSDictionary copy: 14" @OSEntitlements.cpp:863`).
  AMFI's only reader of `_PAGE_SHIFT_CONST` (GOT `0xfffffff007e72ab0`)
  is `ce_dict_iterate` (`0xfffffff008ea5fa0`), which checks
  `(sp & ((1 << *slot) - 1)) < 0x80` and returns `2` (out of stack) on
  4 KiB pages (`_PAGE_SHIFT_CONST = 12` vs `14` on stock 16 KiB iOS),
  turning into error `14` in `ce_elem_to_osobject`. Add
  `chenfeng-kernel-stack-shift90.patch` publishing
  `_unixnu_kernel_stack_shift` (`15`, matching 32 KiB alignment for
  `kernel_stack_size + ptoa(3)` so every valid `sp` sits in
  `[8 KiB, 24 KiB)` modulo 32 KiB), bind AMFI's single GOT slot
  `0xfffffff007e72ab0` to `_unixnu_kernel_stack_shift` in
  `fileset-24A446-d17ap-symbols.json` (other 11 kexts keep
  `_PAGE_SHIFT_CONST`), bump `BUILD_NUMBER`/`chenfeng-build=90`, and
  add `check-kernel-stack-shift90.py` (§6.258).
- Build 89 (`boot.img.ramdisk67-build89`, 95,432,704 bytes, sha256
  `847775440dd6902d259a286779bb29a6acba70a7b92e4c055d54473e5dc8f7a2`)
  — build88 passed `_os_lockdown_mode_enabled()` and spawned ~80+ real
  iOS 27 daemons (`logd[28]`, `UserEventAgent[26]`, `DumpPanic[52]`,
  `identityservices[58]`, `remotepairingdev[59]`, `thermalmonitord[61]`,
  `sharingd[70]`, `driverkitd[79]`, `sleepd[81]`, `ptpd[82]`,
  `lockdownd[84]`, `rapportd[92]`, `mtmergeprops[93]`,
  `bluetoothd[94]`), then panicked in `xpcproxy[97]` during
  `posix_spawn` → `load_machfile` (`HARDENED_PROCESS_VERSION_STRING`)
  → `IOVnodeIsEntitlementPresentWithAnyValue` →
  `IOUserClient::copyClientEntitlementVnode` →
  `cs_entitlements_dictionary_copy_vnode` → AMFI
  `OSEntitlements_asdict` (`"AMFI: failed to create OSDictionary copy: 14" @OSEntitlements.cpp:863`); add
  `chenfeng-vnode-entitlement-query89.patch` introducing
  `cs_entitlement_copy_vnode()` using AMFI's single-key
  `copyEntitlementAsOSObject()` (matching `copyClientEntitlement()`),
  wire it into `IOUserClient::copyClientEntitlementVnode()`, bump
  `BUILD_NUMBER`/`chenfeng-build=89`, and add
  `check-vnode-entitlement89.py` (§6.257).
- Build 88 (`boot.img.ramdisk67-build88`, 95,432,704 bytes, sha256
  `edafc30e2edd850e5cbbfe5c13828bf8353e30f75d054cdc3b26f727c34f798d`)
  — build87 passed `launchd_cache_loader[24]`
  (`AMFIUserClient::isCdhashInTrustCache` returned `0x0`, cache sent
  to `launchd`, `exit=0`), `workload-properties-init`, and
  `init-exclavekit[25]` (`exit=0`), then `launchd[1]` aborted
  (`SIGABRT`, `reason_code=0x6`) right after
  `_os_lockdown_mode_enabled` (`launchd` slide `0x588000`,
  `0x100024d8c`): iOS 27 `libsystem_darwin` queries
  `security.mac.lockdown_mode_state_public` (64-bit) and crashes on
  `-1` (`ENOENT`); add `chenfeng-lockdown-mode-public88.patch`
  exporting `security.mac.lockdown_mode_state_public`
  (`CTLTYPE_QUAD | CTLFLAG_RD | CTLFLAG_LOCKED | CTLFLAG_ANYBODY`)
  from `get_lockdown_mode_state()`, bump
  `BUILD_NUMBER`/`chenfeng-build=88`, and add
  `check-lockdown-mode88.py` (§6.256).
- Build 87 (`boot.img.ramdisk67-build87`, 95,432,704 bytes, sha256
  `dc9162063ca5e800b01afac7d1ee3d4782cf1a0c0bf473e0ae6d9be707eac22d`)
  — build86 `tzinit[19]` passed (`exit=0`, no `EROFS`) along with
  `FinishRestoreFromBackup[20]`, `finish_demo_restore[21]`,
  `sysstatuscheck[22]` (`exit=1`, non-fatal), and `prng_seedctl[23]`
  (`exit=13`, non-fatal), then panicked in `launchd_cache_loader[24]`
  with `PAC failure from kernel with IA key while branching to x3` at
  `IOUserClient::externalMethod + 0x2a0` (`braaz x3`, zero-context)
  calling `AppleMobileFileIntegrityUserClient::isCdhashInTrustCache`
  (`x3=0x68a8bcf008e8ab80`, stripped `0xfffffff008e8ab80`, AMFI
  `__DATA_CONST` chained fixup signed `IA`, `addr_div=0`,
  `div=0xbcad`); add `chenfeng-iouserclient-dispatch-ptrauth87.patch`
  qualifying `IOExternalMethodDispatch::function` and
  `IOExternalMethodDispatch2022::function` with
  `CHENFENG_SPTR(IOExternalMethodAction)` (`0xbcad` / `#48301`),
  bump `BUILD_NUMBER`/`chenfeng-build=87`, and add
  `check-iouserclient-dispatch87.py` (§6.255).
- Build 86 (`boot.img.ramdisk67-build86`, 95,432,704 bytes, sha256
  `ab7f2239cb67448a98e19beea2543d8c01f22e3c0c0d404316e01d1990768938`)
  — build85 `keybagd[12]` (`MKB_INIT`) passed and boot progressed
  through `usermanagerd[13]`, `dirs_cleaner[14]`, `xpcroleaccountd[15]`,
  `init_featureflags[16]`, `auearlyboot[17]`, and `aidearlyboot[18]`
  before `tzinit[19]` exited `30` (`EROFS`) in `force_system_dataset()`:
  `/private/var/db/timezone` was missing from the `/private/var` ramfs
  skeleton, so union lookup fell through to the sealed read-only APFS
  root vnode when creating `/var/db/timezone/zoneinfo`; add
  `chenfeng-timezone86.patch` to create `/private/var/db/timezone` and
  seed `/private/var/db/timezone/localtime ->
  /var/db/timezone/zoneinfo/America/Los_Angeles` in writable ramfs before
  `load_init_program`, bump `BUILD_NUMBER`/`chenfeng-build=86`, and add
  `check-timezone86.py` (§6.254).
- Build 85 (`boot.img.ramdisk67-build85`, 95,432,704 bytes, sha256
  `85de1d4d709a39cc20f3fbc43779f63601dfacf8bc5663b328541d2f5bd52139`)
  — build84 `keybagd[12]` failed `MKBDeviceSupportsEnhancedAPFS()`
  (`dt=-8, bootarg=0`), logged `MKB_INIT: FATAL KEYBAG ERROR: failed to
  load system bag`, and called NVRAM/IOKit where Sandbox formatted a
  property check (`value:"%s"`) via stub `0xfffffff009f8a734` (GOT
  `0xfffffff0080d9138`), crashing in `___doprnt` (`far=0x0`) because
  `XnuPrelink` had bound `0xfffffff00a74a430` (`_sbuf_printf`) to
  `_sbuf_vprintf` (`x2=0` `va_list`); fix `0xfffffff00a74a430 ->
  _sbuf_printf` (+ `0xfffffff00a74a33c -> _sbuf_vprintf`) in
  `fileset-24A446-d17ap-symbols.json`, add `-apfs_shared_datavolume`
  to `board.toml` `kernel_args` so `MKBDeviceSupportsEnhancedAPFS()`
  returns `1` and `MKB_INIT` takes the non-fatal eAPFS empty-keybag
  path (`No system keybag loaded.`), and add `check-sbuf-printf85.py`
  (§6.253).
- Build 84 (`boot.img.ramdisk67-build84`, 95,432,704 bytes, sha256
  `ecb39efde0df109043f15857cc05f5ee835bc916c3ddd5a49c8248080d9afead`)
  — build83 dir+ADT alone still MKB_INIT ENOENT systembag.kb,
  Cryptor -7/-8, FATAL dt=-8; create empty systembag.kb (0600)
  before launchd (`keybag84 file=`) (§6.252).
- Build 83 (`boot.img.ramdisk67-build83`, 95,432,704 bytes, sha256
  `f1178b7bc87a07a36faf4353b2eb11d4168c459d3ace540f59df98451974d94a`)
  — build82 normal boot, daemons pid2-12, FIPS POST passed, then
  MobileKeyBag MKB_INIT ENOENT `/private/var/keybags/systembag.kb`,
  FATAL KEYBAG dt=-8 panic; create keybags dir in ramfs skeleton
  (`keybag83 mk=`) + ADT `/defaults/no-effaceable-storage=1`
  (§6.251).
- Build 82 (`boot.img.ramdisk67-build82`, 95,432,704 bytes, sha256
  `0df98a6f6c505235de4b856854b3a3a86d9d480d9986adf40166b288313e2d94`)
  — build81 scrub wrote PE_boot_args() (read-only CommandLine) in
  place and faulted before launchd (ESR 0x9600004f); scrub `rd=*`/
  `-restore` from the writable sysctl copy in
  sysctl_sysctl_bootargs instead, diag `normal-boot82 scrubbed=N`
  (§6.250).
- Build 81 (`boot.img.ramdisk67-build81`, 95,432,704 bytes, sha256
  `3ebb3d387316a88859a37193b75d64b3560464592ee83b884b3aadbecb9188d5`)
  — build80 still Restore environment without `-restore`: remaining
  trigger `rd=md0` in kern.bootargs; scrub `rd=*`/`-restore` from
  PE_boot_args() in load_init_program after mounts, before launchd
  exec, diag `normal-boot81 scrubbed=N` (§6.249). REGRESSION:
  faulted before launchd, superseded by build82.
- Build 80 (`boot.img.ramdisk67-build80`, 95,432,704 bytes, sha256
  `71556010ea9e739c5462b598a99f24ae803f2cb2298dc6981f8f7c2f74dcf089`)
  — remove legacy `-restore` boot arg (launchd restore environment,
  keybag/usermanagerd skipped, abort signal6 ~10.9s after logging
  init in build79) for normal daemon bootstrap + skip initproc
  coredump (90.785s ENOSPC ramfs waste) (§6.248).
- Build 79 — 47-bit user VA T0SZ=17 + writable /private/var ramfs +
  launchd diag (§6.245-6.247); launchd boot tasks ran, abort signal6.
- Build 76 (`boot.img.ramdisk67-build76`, 95,432,704 bytes, sha256
  `5b5a19201832cdf9e4ede1a45b10bd50a1b1269efcc6adcfef044f8096086925`)
  — shared-region auth-section subtype mask + `cryptex76 auth-remap`
  diag (§6.244). Build75 dyld gate passed, launchd SIGSEGV signal11.
- Build 75 (`boot.img.ramdisk67-build75`, 95,432,704 bytes, sha256
  `580ad62d24c376c7222cfcfdf47c8b3ccdfd02d7d3bb172b6507f1340759f3ec`)
  — fix `_csfg_get_csblob` (`0xfffffff00a6c9508`) vs `_csfg_get_identity`
  (`0xfffffff00a6c9674`) in `XnuPrelink` fixture + `check-csfg-binds.py` (§6.243).
- `55a7368` build74 (`boot.img.ramdisk67-build74`, 95,432,704 bytes, sha256
  `eac48de563693e315fc1cf250f638c11b563b10bf992ed91dcacaec4ea804478`)
  — add deterministic iOS 27.0.1 (`24A446`) 4-module TrustCache bundle
  (`StaticTrustCache` + `Cryptex1,SystemTrustCache` +
  `Cryptex1,AppTrustCache` + `RestoreTrustCache` v1->v2) and wire
  `--trust-cache` into `build-boot-image.sh` (§6.242).
- `a0cfe1f` build73 (`boot.img.ramdisk67-build73`, sha256
  `5e511b0b9728df177a41d88afe80c5f826b15589ef71f77fb3195f5edc2036af`)
  — remove pre-ignition `DYLD_SHARED_CACHE_DIR` from pid 1's
  `init_envp` + extend `namei-retry` to `EBADF` (§6.241).
- `3e9cc9b` / `ed10091` build72 namei canonical retry + graft forcing +
  negative purge + dyld env + AFP/GPI mask (§6.240)
- `f9e390d` build71 A15 dyld arch identity (§6.239)
- `96fcb1d` build70 bcopy-direction fix (§6.238)
- `88dd737` build69 `_x1` namei translation (§6.237)
- `dde95f8` build68 exact-path probes + adaptive graft (§6.236)
- `4980853` build67 media poll yield — SystemOS mount verified
  correct for the first time (§6.235)

## Current state (2026-12-17, iPhone 13 / iOS 27.0.1, build 75)

The iPhone 13 (iPhone14,5) / iOS 27.0.1 (24A446) arm64e target boots
RAM-only via `fastboot boot` (boot partition never flashed; testing
is photo-of-stop-point per build). The SHNGROOT iOS userdata image
(OS + SystemOS cryptex windows) is flashed to `userdata`. Progress
is tracked build by build in BUILD-ATTEMPT.md (§6.163 onward);
recent milestones:

- Build 36: `vfs_mountroot` reached, root device published from UFS.
- Build 39: APFS mounting the root volume `Rave24A446.D17OS`
  (vol-uuid `B08D232D-F181-419C-A87D-CE38D6352193`, 4096-byte blocks,
  2,322,432 blocks, unencrypted).
- Build 40: deeper into the mount (NATIVE_UFS ioctl #28), then a PAC
  panic in `_VNOP_LOOKUP` dispatching to `apfs_vnop_lookup` —
  `vfs_fsadd` stored ops-vector entries zero-signed while dispatch
  authenticates discriminator `0x307a` (§6.209).
- Build 41: `vfs_fsadd` ops-vector locals qualified (entries now
  discriminator-signed), plus `DKIOCGETCOMMANDPOOLSIZE` and adjacent
  disk ioctls answered by the UFS bdev. **LAUNCHD REACHED**: APFS
  root mounted, userspace started (`shared_region: [1(launchd)]`),
  Darwin Ignition Sequence / libignition ran (ignition level 0x5),
  then a gate-handoff panic in vm_reclaim (`locks.c:2533`, gate
  owned by another thread) — `gate_wait` may return `GATE_OPENED`
  and both vm_reclaim callers assumed `GATE_HANDOFF` (§6.210).
- Build 42: both vm_reclaim gate callers retry on `GATE_OPENED`
  until ownership is actually held, with a diagnostic log if the
  retry path is taken. RAM-only test: identical libignition gate
  panic, no vm_reclaim retry log — the gate was not vm_reclaim's.
- Build 43: root cause was three misbound AppleImage4 gate KPI
  fixture entries (GOT-alphabetical evidence is ambiguous):
  `lck_mtx_gate_try_close` was bound to native `gate_handoff`,
  `gate_open` to `gate_destroy`, `gate_steal` to `gate_free`, so
  Image4's first try_close (ignition-blob getter) called native
  gate_handoff on another thread's gate. All three rebound with
  body evidence (§6.211); vm_reclaim retry kept (genuine latent
  bug). RAM-only test: gate panic fixed, now **hangs at
  libignition** after printing arguments (ignition level 0x5) — no
  panic, no further output.
- Build 44: hang diagnosed as launchd blocking in AppleImage4's
  `ignition_blob` sysctl handler (userspace-cork `gate_wait` with
  deadline 0, then an unbounded `IOSleep` flag poll; uncork is
  AppleImage4::start steal+open, flag set via the img4 interface).
  `com.apple.security.Image4` added to the prelink roots — its
  IOKit personality was being stripped as a non-root dependency, so
  Image4::start could never match; capped `chenfeng: gate ...`
  diagnostics added to the native lck_mtx gate KPI to discriminate
  which release event never fires; `wdt=-1` boot arg added (§6.212).
  RAM-only test: still hung — gate try_close ret=5, gate wait entered
  (deadline 0), no return.
- Build 45: chain break proven — AppleImage4::start finalize waits
  unboundedly for `IOAESAccelerator`, whose only original provider
  (AppleS8000AES) is not in the closure and the framework NativeAES
  is not linked (prelinked-crypto requirement), so the cork gate is
  never uncorked and Image4::start queued behind it never sets the
  flag. New `chenfeng-aes-standin.patch` lazily registers a base-class
  IOAESAccelerator stand-in (operations fail closed) on first wait
  (§6.213). RAM-only test: AES stand-in worked, gate opened,
  Image4::start ran, then panic "Image4: unable to initialize
  magazine: 7" — magazine init unconditionally reads
  /chosen/boot-manifest-hash (48-byte capacity), absent from the ADT.
- Build 46: profile publishes the d17ap template's 48-zero-byte
  boot-manifest-hash placeholder (= no Apple boot manifest; not a
  fabricated hash) as ["adt"."chosen"."bytes"]; gid-aes-key and
  boot-command deliberately left absent (truthful: no Apple GID AES,
  no iBoot boot mode; both fail gracefully / immutable NVRAM).
  New check-boot-manifest-adt.py asserts the ADT-shaped entry in the
  payload (§6.214). RAM-only test: magazine panic gone, gate opened,
  then silence — launchd in the ignition_blob flag poll,
  Image4::start stalled before the flag setter.
- Build 47: audit proves the only unbounded silent waits in the
  Image4::start path are the flag poll and magazine init's
  NVRAM-write thread_call poll (callback 0x9ef9cb4 entered at kernel
  priority, done-flag IOSleep(10) poll; first executed in build46,
  reused per slot). New chenfeng-image4-nvram-tc-inline.patch runs
  that one callback inline (immutable-NVRAM fast path only
  creates/releases an OSSymbol and sets done) and adds capped
  diagnostics: thread_call dispatched print, waitForMatchingService
  name/timeout/return for long waits, Image4 selector34 print
  (digest loop reached => flag setter next) (§6.215). RAM-only
  test: inline callback worked, slots reset
  (c1gn/c1ge/c1er/c1ab/d1ma/c1ai/c1al), then panic
  "encryption failed: 0xe00002c1" — AppleImage4 nonce entanglement
  (selector 0x8a4, AES-128-CBC) called performAES on the fail-closed
  base-class stand-in.
- Build 48: NativeAES software AES-CBC provider linked
  (CONFIG_XNU_NATIVE_AES=y; original bindings regenerated for the
  iOS 27 closure; build-script prelinked-mode gate narrowed to
  source-corecrypto, which registers g_crypto_funcs early) and
  instantiated synchronously from the aes-standin hook instead of
  the base class — no personality (config-thread deadlock risk), no
  base-class fallback. Selector 0x8a4/0x899 keys derive from
  /chosen/unique-chip-id (NativeAESSoftwareKeysOnly); GID/other
  hardware selectors remain unsupported (§6.216). RAM-only test:
  identical "encryption failed: 0xe00002c1" panic — the base
  class's unique return, so the helper's fresh lookup returned a
  base-class instance, not NativeAES.
- Build 49: registration defect fixed — NativeAES::start registers
  asynchronously (options 0), which set NeedConfigState and queued
  the match job so the hook's synchronous registerService never ran
  doServiceMatch inline. Every NativeAES registration is now
  upgraded to synchronous in registerService itself; the hook
  verifies the allocated class name, latches only on success,
  prints class/vptr/slot-170 diagnostics, and terminates any
  competing non-NativeAES IOAESAccelerator instance; wait
  diagnostics now cover every IOAESAccelerator wait with returned
  class/slot-170 (§6.217). RAM-only test: early regression — data
  abort at the IOResources wait return, before libignition.
- Build 50: regression root-caused — the §6.217 slot-170
  diagnostics dereferenced the PAC-signed vptr raw
  (`ldr w8,[x8,#0x550]`, far = signed vptr + 0x550). All three
  diagnostic sites now canonicalize the vptr (low32 | kernel base)
  before dereferencing, and the wait-return slot-170 read is
  restricted to IOAESAccelerator waits; AES registration fix
  unchanged (§6.218). RAM-only test: repeated IOResources
  unbounded-wait diagnostics, then instruction-fetch abort at
  pc `0xfffffff00c753174`, lr in `NativeAES::MetaClass::alloc`.
- Build 51: fetch abort root-caused — NativeAES.o calls the
  original `IOAESAccelerator` C2/D2 with direct BRANCH26
  relocations, but the bindings were plain `.set` absolute symbols,
  so ld emitted raw relative branches from the native link address
  and XnuPrelink moved native text (+0x2ea8000) without fixing the
  displacement: alloc branched to unmapped `0xc753174` instead of
  the original C2 at `0x98ab174`. (Build48 never reached alloc —
  its hook latched on an early wait before the class registered;
  §6.217's latch-on-success retry exposed the branch.) Direct-branch
  originals now go through native `BTI c; B` stubs with
  `<stub>.original` N_ABS targets that XnuPrelink retargets:
  IOAESAccelerator C2/D2 and, class-wide, IOBlockStorageDevice C2
  (same latent defect, 5 sites); IOBlockStorageDevice D2 binds the
  native `_unixnu_fileset_unmapped` stub by name instead of a stale
  previous-build address. Wait diagnostics no longer print routine
  IOResources unbounded waits (§6.219). RAM-only test: nested
  panic — original panic scrolled off, then
  `pe_init.c:805 Assertion failed: panic_info` recursed past the
  nested limit (backtrace tail in `ast_taken_user` /
  `user_take_ast` / `fleh_synchronous`, so the original panic was
  in the AST/user-return path, past the AES alloc fetch abort).
- Build 52: nested panic root-caused — the panic region was never
  configured on any boot: `PE_create_console` returned before
  `check_for_panic_log()` (dead code, compiler-eliminated), the ADT
  carries no `pram` node, the DT lookup returned before the
  `panic-base`/`panic-size` fallback, and those boot args were
  absent, so `panic_info` stayed NULL and the first nested panic
  asserted on it. `check_for_panic_log` now runs before the console
  early return, DT failures fall through to the boot-arg fallback
  (board passes `panic-base=3863216128` = pram `0xe6440000`,
  `panic-size=262144`), and every panic-path `panic_info` consumer
  is NULL-guarded with no asserts/spins (`PE_update_panicheader_
  nestedpanic`, `PE_get_offset_into_panic_region`,
  `do_print_all_panic_info`, `SavePanicInfo`, corefile flags), so
  an original panic prints, is preserved in pram for the next
  boot's PREVIOUS XNU LOG, and reboots cleanly (§6.220). RAM-only
  test: clean panic, no nested recursion — backtrace symbolizes to
  a critical process dying by fatal signal (below).
- Build 53: build52 panic symbolized against the build52 kernel —
  `ast_taken_user` → `bsd_ast` → `postsig_locked` (SIG_DFL) →
  `exit_with_reason` → `proc_prepareexit` →
  `proc_handle_critical_exit` → `panic_with_options("%s %s -- exit
  reason namespace %d subcode 0x%llx description: %.800s")`, last
  started kext IOSurface. A critical process (initproc or a
  `POSIX_SPAWN_PANIC_*` daemon) exited by signal with an exit
  reason; its identity scrolled off the photo (SIGKILL-to-initproc
  is ruled out — that panics earlier in `psignal_internal`). New
  `chenfeng-critical-exit-diag.patch` names process/signal/
  exception/exit-reason/sender at `psignal_internal`,
  `postsig_locked`, `exit_with_reason` and
  `proc_handle_critical_exit` (repeated right before the panic),
  and board passes `panic_on_crash_disabled=1` so a crashing
  non-init critical daemon no longer panics the whole bring-up
  boot — initproc still panics, now with its identity printed
  (§6.221). RAM-only test (video): identity prints named it —
  launchd[1] itself, fatal signal 6 after libignition completed
  (below).
- Build 54: libignition now completes (`hello from launchd.1`,
  `goodbye: ignition sequence complete`), then dyld kills launchd:
  `Library not loaded: /usr/lib/libSystem.B.dylib` (no such file,
  not in dyld cache). Nothing mounted the SystemOS cryptex —
  `peridot-cryptex-probe=20` has no handler in the xnu-12377
  series and the window is only a raw block device (`/dev/nu1`).
  New `chenfeng-cryptex-mount.patch` (gated
  `chenfeng-cryptex-mount=1`, before `load_init_program`): ramfs
  at `/private/preboot`, mkdir `Cryptexes/OS`, APFS-mount
  `/dev/nu1` there with the framework owner blob (0x150 bytes,
  mode 1, anonymous-owner 99) plus mode/helper variants, each
  errno printed, then probe the dyld cache paths and continue to
  launchd either way (§6.222). RAM-only test: mount finished yet
  dyld still found no cache (below).
- Build 55: build54's mount loop broke on the first mount success
  without verifying the cache — a container-device APFS mount can
  succeed on an empty volume, and that success then blocks every
  later variant (EBUSY); and even a correct mount at
  `/private/preboot/Cryptexes/OS` was invisible to dyld's search
  paths. Now: verify the cache (`.01`/`.03` segment) after EVERY
  successful mount and unmount+continue when absent, 29 blob
  variants (owner blob, modes 0–8 ± anonymous-owner, by-name
  volume name/UUID at blob +0x14/+0x1c) plus the device-path
  helper, then symlink/bindfs visibility (`/System/Cryptexes/OS`,
  bindfs over `/System/Library/Caches/com.apple.dyld`,
  `/private/preboot/{System,usr}`) and `DYLD_SHARED_CACHE_DIR` +
  fallback path in launchd's env. Also fixes a latent NULL deref
  in `peridot-vm-unix-cryptex.patch` (it set `preboot_vp = NULL`
  then dereferenced it) and drops its `v_parent` requirement
  (§6.223). RAM-only test: tries failing slowly (`fsindex: -1`,
  conversion-mount ENOENT, dir/seg probe EPERM), mount only
  finished ~286 s into the video — per-transfer NU-SUBMIT/
  NU-POLL-ENTER fb-console logs plus 29 variants with the
  by-name ones last.
- Build 56: per-transfer NU-SUBMIT/NU-POLL-ENTER IOLog removed
  (failures still log), strat log throttled; cryptex variants
  cut 29 → 14 with by-name/UUID first; a mount whose `System/`
  exists is accepted even if sealed-snapshot cache probes EPERM
  (only empty mounts are unmounted/retried); `sys=` added to
  the try line (§6.224). RAM-only test: faster, crypto mount
  finished ~94 s, video ended before launchd; try0 mounted but
  dir/seg probes EPERM and it was unmounted/retried, and `sys=`
  was never actually probed.
- Build 57: `System/` probed for real (`sys=`); a mount is
  accepted when sys/dir/seg is 0 or EPERM(1) (sealed snapshot,
  kernel context) — only ENOENT empty volumes are unmounted;
  helper mount likewise; graft + load_init_program stage
  prints; NATIVE_UFS ioctl/strat logs throttled further
  (§6.225). RAM-only test: try2 (mode=5, name at blob+0x14)
  mounted (`kernel_mount fs=apfs -> 0`), then hung with no
  try=2 line — hang is in the new post-mount probes.
- Build 58: known-working variant first (mode=5, anon=1, name
  `Rave24A446.D17SystemCryptex` at blob+0x14); mount `err=0`
  accepted outright, NO post-mount System/dir/seg probes,
  stage print immediately after `kernel_mount` returns;
  symlink-only graft with per-step prints, bindfs removed;
  final cache probes removed (§6.226). RAM-only test: graft
  ok, dyld env set, `shared_region` check_np returned 0x1
  errno 12 (expected empty region), then dyld never mapped —
  it could not open the cache.
- Build 59: mode=1+anon+name@blob+0x14 first (build56 try0
  mounted the right volume), mode=5 second, fallbacks after;
  mount `err=0` accepted outright, immediate mount-ret print,
  NO post-mount probes; graft each step printed, continue on
  error — `/private/preboot/{System,usr}` symlinks, symlink
  `/System/Library/Caches/com.apple.dyld` and
  `/System/Library/dyld` to the cryptex cache dir,
  `/System/private` → `/private`, bindfs only if a symlink
  fails non-EEXIST; DYLD env kept; gated `shared_region` map
  diagnostics (file count, first vnode, final error) in
  vm_unix.c (§6.227). RAM-only test: mode1+name err=2, mode5
  mount err=0, preboot symlinks ok, but every /System graft
  failed on the sealed RO root (mkdir EEXIST, symlink EROFS,
  bindfs mountpoints ENOENT); dyld never opened the cache
  (`Library not loaded`, no shared_region file= line).
- Build 60: mode5+anon+name@blob+0x14 first (build59's only
  err=0 mount), mode1 second, fallbacks after; mount `err=0`
  accepted outright, NO post-mount probes; graft is bindfs
  UNION mounts over EXISTING dirs only, specific-first, each
  printed, plain-bind retry (cryptex Caches → /System/Library/
  Caches, Library → /System/Library, /private/preboot/Cryptexes
  → /System/Cryptexes, cryptex root → /System/Cryptexes/OS,
  usr → /usr), `native_bindfs_boot_mount` set around each
  bindfs `kernel_mount`; optional ramfs union over
  /System/Library/Caches + `com.apple.dyld` symlink first;
  preboot symlinks + DYLD env kept (§6.228). RAM-only test:
  mount-ret try0 mode5 err=0, preboot symlinks + ramfs union
  ok, but bind-caches/bind-library/bind-usr ENOENT — the
  mode5-mounted volume interior is EMPTY (legacy probe14:
  enum5 mounts an empty volume; the blob u16 is a mount_apfs
  enum, not fs_index); dyld still blind, launchd panic.
- Build 61: enum1+name@blob+0x18 first, other enums/offsets
  after, enum5 last; mount verified by vnode_lookup only,
  empty mounts force-unmounted (§6.229). RAM-only test: every
  name-bearing variant err=2 (ENOENT), only empty mode5
  variants mounted, helper mount err=14 (EFAULT); dyld still
  blind, launchd critical-exit panic.
- Build 62: owner-exact mount first — the framework owner
  mechanism mounts a VOLUME IOMedia device with a NAME-FREE
  blob (mode1 + anonymous-owner 99, rest zero), a form builds
  54–61 never reached (mode5 accepted first, then a name was
  always written into the blob). Owner-exact on `/dev/nu1`
  first, then the SystemOS window is also published as an
  IOBlockStorageDevice (probe55; bdevsw nu1 kept), storage
  matching bootstrapped at bsd_init (incl. whole-media APFS
  container personalities for the raw container, and no
  early-return when a driver personality already matches),
  volume media resolved by UUID/ancestry and mounted
  owner-exact; fallbacks after, verify by vnode_lookup only,
  empty mounts force-unmounted, graft/bindfs/DYLD env kept;
  `peridot_apfs_mount` helper fixed (kernel-pointer data +
  BASESYSTEMROOT was the EFAULT) (§6.230). RAM-only test:
  EARLY PAC REGRESSION — devfs not ready for nu0/nu1 nodes,
  then IA PAC failure branching to x8 (last kext sandbox)
  before root/launchd.
- Build 63: regression root-caused — probe55 published the
  SystemOS IOBlockStorageDevice in NativeUfs::start, and
  NativeUfsBlock::start() calls registerService(), so storage
  matching ran synchronously pre-devfs/pre-root. Publication
  is now deferred entirely to the bsd_init bootstrap (root
  mounted, devfs ready); probe55 records host/window only
  (`NU-SYSOS-MEDIA deferred`), restoring the build61
  early-boot path. nu0/nu1 devfs nodes (made before devfs is
  ready) are retried in bsd_init before the mount loop
  (`cryptex63 devfs nodes=%d`). Owner-exact mount sequence,
  whole-media personalities and graft unchanged (§6.231).
  RAM-only test: PAC failure in
  `native_ufs_bootstrap_systemos_media+0x148`, the authenticated
  virtual `device->init(nullptr)` call — deferral moved the
  fault, cryptex loop/launchd never reached.
- Build 64: init-slot PAC root-caused — the 7 NativeUfsBlock
  vtable slots inherited from the N_ABS-bound
  IOBlockStorageDevice originals (init, getProperty,
  setProperties, requestIdle, doUnmap, doSetPriority,
  doGetProvisionStatus) carried auth-rebase-shaped words but
  no chained-fixup entry, so the loader never signed them and
  the first authenticated call through one faulted. The other
  183 slots (start/stop/free/attach/detach/registerService and
  every native override) were already chained with Apple-equal
  signing. XnuPrelink `relocate_native()` now chains exactly
  the authenticated pointers whose target is a declared N_ABS
  value in retained executable code — which also fixes the 8
  identically unchained NativeAES slots. PAC not weakened;
  `cryptex64` strings (§6.232). RAM-only test: init-slot fault
  gone — NativeAES/Image4 ok, root mounted, SystemOS device
  published and opened by IOBlockStorageDriver
  (mediastate/blocksize/vendor/product answered), then IA PAC
  failure branching to x8 in
  `NativeUfsBlock::doAsyncReadWrite+0x1c0`.
- Build 65: completion-action PAC root-caused — the faulting
  instruction is `blraaz x8` on `completion->action`.
  IOStorageFamily signs that action IA with type discriminator
  `0xe90c` (no address diversity) and `IOStorage::complete`
  authenticates exactly that, but the public header declares the
  field as a plain function pointer, so the native call
  authenticated a zero discriminator. `doAsyncReadWrite` now
  completes through a `__ptrauth(0, 0, 0xe90c)` overlay
  (`completeStorage`), and the driver's own test completion is
  signed the same way. Class-wide audit: no unchained
  authenticated-pointer-shaped word in live native data
  (`__NDATA_CONST`/`__NDATA`) or any of the 31 retained bundles;
  the only other driver `blraaz` (NativeAES completion, plain in
  Apple's ABI, working since build48) is unchanged. PAC not
  weakened; `cryptex65` strings (§6.233). RAM-only test: completion
  PAC gone — APFS mounts disk0 (checkpoint xid 15, ARV enabled,
  roothash import fails error 2, async crypto cleanup), then hangs
  with no cryptex verify/launchd.
- Build 66: build65 hang root-caused — the bsdinit thread blocks in
  the SystemOS media poll's `IOSleep(500)`, and deadline wakeup never
  arrives on this port (proven build50/51; the rd-wait already spins
  for this reason; build64's config-thread panic masked it). The poll
  now spins 500 ms on `mach_absolute_time` (iteration-bounded) with a
  print per poll, and each mount try prints try-enter before
  `kernel_mount`. Class-wide, `doAsyncReadWrite` now completes every
  request exactly once, including validation rejects (previously an
  error return with no completion could hang the driver's request
  queue / APFS mount teardown silently), with a capped
  `NU-ASYNC-REJECT` log. Roothash/ARV audited in the build65 kernel:
  one-time init, failure non-fatal, done-flag set — not the hang.
  PAC not weakened; `cryptex66` strings (§6.234). RAM-only test:
  media poll ran but `NU-SYSOS-MEDIA none seen=0` for all 40 polls,
  media tries skipped, try12 mode6 mounted the empty crypto volume
  (verify all ENOENT), then repeated driver opens / disk0 APFS
  mounts and stuck — no launchd.
- Build 67: build66 media/verify failure root-caused — the pure
  500 ms spin poll starved the IOKit config thread (build65's
  IOSleep at least yielded, so the driver ran; build66's spin did
  not, so no IOMedia ever appeared during the poll), the
  IOBlockStorageDriver personality had no IOMatchCategory (a new
  driver per catalogue addition: repeated NU8 opens, disk0
  nx_mount loop), registration happened before the personalities
  landed, and the empty mode6 mount's force-unmount then blocked
  bsdinit. Fix: media owner tries first, poll spins in 2 ms slices
  with `thread_block` yields (180 polls, periodic rematch +
  driver/media counts), match category + single-open guard +
  re-register after personalities, empty mount tolerated once
  (unmount-enter print, then break to helper/launchd, never walk
  the remaining empty-prone modes), alt cache paths accepted.
  PAC not weakened; `cryptex67` strings (§6.235). RAM-only test:
  media bootstrap worked (`media boot=1 path=/dev/disk1s1`, try0
  mode1 err0, verify sys0 usr0 cache0 seg0 alt2/2, graft bind
  err0, libignition complete) but dyld still died `Library not
  loaded: /usr/lib/libSystem.B.dylib` with no `shared_region
  file=` line — dyld never opened the cache.
- Build 68: build67 graft was never probe-verified at dyld's
  exact paths (verify probed the mount interior `.01` segment
  only, main cache file never probed; bind err0 does not prove
  child lookup through stacked ramfs-union + bindfs-union;
  `DYLD_*` env is ignored for platform launchd; the framework
  owner's proven composition is a SystemOS RO union over `/`).
  Fix: exact-path `vnode_lookup` probes (def/cry/pre/lib) after
  every graft step, adaptive binds (skip a bind whose dyld path
  already resolves, so stacking cannot break a working view),
  main cache file added to verify, fallbacks only while both
  cache paths fail — direct APFS mount at `/System/Cryptexes/OS`,
  then owner-style bindfs union of the cryptex over `/` — and a
  capped pid1 namei trace for dyld_shared_cache / libSystem /
  com.apple.dyld / Cryptexes paths. PAC not weakened; `cryptex68`
  strings (§6.236). RAM-only test: graft verified (verify sys0
  usr0 cache0 seg0 main0, probes def0 cry0 pre0 lib2 at every
  stage, graft ok, bind-skip path-ok, libignition complete) yet
  dyld still died `Library not loaded: /usr/lib/libSystem.B.dylib`
  — pid1 namei showed dyld asks for
  `dyld_shared_cache_arm64e_x1`, which does not exist on disk.
- Build 69: dyld asks for the `arm64e_x1` cache variant while the
  on-disk split cache is `dyld_shared_cache_arm64e` + `.01`–`.77`
  segments, and dyld does not fall back to the plain name. Fix:
  gated namei translation of the `_x1` cache-name variant to the
  plain on-disk name for every process (main file, subcache
  suffixes, relative/openat names), 8-path exact probes (plain +
  `_x1` at def/cry/pre, lib, def `_x1.01` segment), namei
  entry+ret errno trace, shared_region filename+pid print. PAC
  not weakened; `cryptex69` strings (§6.237). RAM-only test:
  graft verified (verify sys0 usr0 cache0 seg0 main0, graft ok,
  libignition complete) yet pid1 namei `arm64e_x1` err=2,
  libSystem err=2, dyld `Library not loaded`, `check_np` -1
  errno12, launchd fatal signal 6, under huge pid0 namei spam.
- Build 70: build69's in-place `_x1` removal had its `bcopy`
  arguments reversed (`bcopy(src, dst, len)` copied FROM the
  `_x1` TO after it, overwriting the terminating NUL with `_`
  and leaving `...arm64e_x1_...` as the lookup component), so
  every translated lookup failed — pid0 x-probes and pid1
  alike; only plain-name probes succeeded. Fix: single gated
  helper `chenfeng_translate_dyld_cache_x1` (correct copy
  direction, every occurrence, NUL/pathlen consistent) called
  from namei copyin, volfs realpath and symlink expansion, so
  no path form bypasses it; per-pid namei trace caps (pid0 8,
  pid1 96, other translated 32). PAC not weakened; `cryptex70`
  strings (§6.238). RAM-only test: translation fixed yet dyld
  still blind — pid1 asked `arm64e_x1`, `check_np` -1 errno12,
  `Library not loaded`, no `shared_region file=` line, launchd
  fatal signal 6.
- Build 71: `arm64e_x1` is a newer CPU subtype-12 slice (A20/M6
  class); the d17ap cache is plain arm64e. Exec grading already
  rejects subtype 12, so dyld's arch choice came from identity
  inputs this host got wrong: `hw.cpufamily`/`hw.cpusubfamily`
  and commpage CPUFAMILY were UNKNOWN (Snapdragon part unlisted),
  SM8635 FEAT globals advertised x1-class features A15 lacks
  (MTE/CSS C/HBC/SME/SPECRES2/PACIMP/FPACCOMBINE), and the ADT
  had no `/product/app-macho-architecture`. Fix (gated
  `chenfeng-a15-identity=1`): A15 Blizzard/Avalanche cpufamily +
  HP subfamily at the single source, x1-class FEAT globals +
  commpage SME bits masked (PAuth/PAuth2/FPAC kept, PAC not
  weakened), ADT `app-macho-architecture = "arm64e"` in board +
  OS profile, explicit subtype-12 grade reject + capped grade
  log, in-kernel main-cache header read (`cachehdr` magic/
  platform/shared-region fields), and `shared_region`
  check/map-enter/map-setup prints so the video discriminates
  open vs header-validate vs map stage. Namei `_x1` translation
  kept as belt-and-braces; `cryptex71` strings (§6.239).
  RAM-only test: SystemOS mount verified, graft ok,
  libignition complete, grade sub=2, yet pid1 namei
  `dyld_shared_cache_arm64e_x1` err=2, libSystem err=2,
  `check_np` -1 errno12, dyld `Library not loaded`.
- Build 72: pid1 ENOENTs while pid0 kernel probes err=0, so
  the grafted view cannot be trusted from pid1. Fix: (1)
  namei canonical retry — user LOOKUP/OPEN only
  (`cn_nameiop == LOOKUP`, never CREATE/DELETE/RENAME,
  pid>0) of a `dyld_shared_cache_arm64e*` component or
  `/usr/lib/libSystem.B.dylib` that ENOENTs is re-driven
  once at the canonical preboot cryptex path (plain name,
  `_x1` stripped), saved ndp state restored,
  `namei-retry`/`namei-retry-ret` prints; (2) graft forcing
  — direct-APFS + union-root fallbacks run while def OR cry
  fails, ramfs/bind skips require the `_x1` probe to resolve
  too; (3) `cache_purge_negatives` over every graft/cache
  directory after graft + cachehdr; (4) dyld env always set
  (`DYLD_SHARED_CACHE_DIR` + `DYLD_SHARED_CACHE_DONT_VALIDATE=1`
  + `DYLD_FALLBACK_LIBRARY_PATH` to the cryptex usr/lib),
  overwriting any owner env; (5) AFP/GPI cleared
  (`gARM_FEAT_AFP`/`kHasFeatAFP` + `kHasArmv8GPI` bit; GPI global is `gARM_FEAT_PACIMP`, already cleared)
  with `afp=/gpi=/bits=` in the feat-mask print. PAC not
  weakened; `cryptex72` strings (§6.240). Also: RamDiskDxe
  `PAYLOAD_SIZE` 88 MiB moved into the tracked framework
  patch — build/setup scripts verify only, no sed of
  workspace sources. RAM-only test (2026-12-17 video): graft
  ok, libignition complete, yet pid1 namei
  `dyld_shared_cache_arm64e_x1` err=2, namei-retry err=2,
  `/usr/lib/libSystem.B.dylib` err=2, `shared_region check_np`
  -1 errno12, dyld `Library not loaded: /usr/lib/libSystem.B.dylib`,
  launchd fatal signal 6, critical-exit panic. Current gate
  unchanged — see the handoff section below.

Fileset binding is nearly complete: 3 stubbed functions / 3 refs and
1 missing (IOHID). Root mount and launchd exec are done; next
gates, in order: SystemOS cryptex mount for the dyld shared
cache, core daemons, display framebuffer
(Apple logo), then SpringBoard (software renderer first). Touch, audio, Wi-Fi/BT, camera, Adreno 735 Metal and the
X70 modem bridge come after a home screen. The iPadOS project below
(build 66 state) is the legacy record, not the current target; it is
preserved on branch `legacy/ipados-17.7.11`.

## Current state (2026-12-09, build 66) — LEGACY iPadOS project

The kernel boots, the UFS driver works end to end, and the build-56
test reached the expected `no NXSB` panic: the driver read the whole
184 MiB container from userdata and found no APFS superblock. The
userdata image (9.4 GB) has since been flashed (hash verified, sparse
flash 12/12 chunks OKAY) — and the panic did not change: builds 56
and 57 both still panic with `no NXSB at +0x20 (magic 00000000)`.
Root cause, found in §6.101: the image is **SHNGROOT** (manifest +
OS window + SystemOS window), not raw APFS. The APFS container is the
OS window's first GPT partition, at image byte 1,065,984 (NXSB at
1,066,016), but the driver's probe-18 path reads 184 MiB from the
partition start expecting NXSB at +0x20 and finds the manifest
(zeros). Build 58 was the fix, config-only: it switches
`native-ufs-probe` from 18 to **55** in `chenfeng/board.toml`, which
selects the shngroot root path — it parses the manifest and moves
onto the APFS container instead. The build-58 test proved probe 55
runs (`NU-START probe=55`) and the `no NXSB` panic is gone — but it
also proved a new blocker: after `NU-HB-LUN` the UFS thread goes
silent, the rd-wait count climbs to 8900 over ~16 minutes, and the
boot ends in `panic: IOFindBSDRoot: specified root memory device,
md0, has not been configured @IOKitBSDInit.cpp:980` + `MACH Reboot`.
The root device was never published: no `NU-HB-DONE`, no `NU-PUB`,
no shngroot lines, no `NU-HB-LANE` at any point. Diagnosis,
code-verified in §6.104: the build-57 4-lane pipeline allocation
hangs — the 139,264 B contiguous `IOBufferMemoryDescriptor`
allocation after TUR success never returns (and never fails, so the
non-fatal path is never reached). Two builds without lanes complete
bring-up; two with lanes hang at the same point. Build 59 is the
fix, one change in `NativeUfs.cpp`: when probe is 55, the
TUR-success branch logs `NU-HB-LANE skipped for probe 55
(single-lane bdev root)` and skips the lanes 1..3 allocation loop.
Probe 55 reads the root on demand via the single-lane `hostRead4k`
path and does not need the pipeline; probe 18 keeps it. The
build-59 test proved the lane skip works — and reached a major
milestone: **launchd (pid 1) STARTED**, so the whole UFS → shngroot
→ APFS → launchd chain works. Then AMFI killed pid 1 over dyld
(`'/usr/lib/dyld' is adhoc signed`, `unsuitable CT policy 0`,
`unexpected SIGKILL of launchd`) because **no trust cache was
loaded**: the ADT had no `TrustCache` node and the payload had no
trust-cache file (the build-58 boot already logged `no external
trust caches found`). Boot-arg bypasses cannot fix it — the failure
is AMFI's MAC hook, which no boot arg gates. Build 60 is the fix,
payload-only: it delivers the trust cache bundle
(`chenfeng-trust.bundle` — StaticTrustCache v2, 2478 entries, plus
the converted RestoreTrustCache v2, 267 entries) in the payload so
AMFI can validate dyld. The kernel is unchanged from build 59. The
build-60 test proved the trust cache works (`loaded external trust
cache module: 1`, no AMFI dyld rejection anywhere) — launchd got
past dyld, then died on the missing dyld shared cache: `Library
not loaded: /usr/lib/libSystem.B.dylib (no such file, no dyld
cache)`, `pid 1 exited`, `panic: initproc failed to start` +
`MACH Reboot`. The cache lives in the SystemOS cryptex
(Cryptex1,SystemOS); the cryptex probe code was already in the
kernel (peridot's `peridot-cryptex-init.patch`, gated by the
`peridot-cryptex-probe` boot-arg) but never ran because no probe
boot-arg was set. Build 61 is the fix, config-only: it adds
`peridot-cryptex-probe=9` + `peridot-cryptex-continue=1` to
`chenfeng/board.toml` kernel_args — probe 9 mounts the SystemOS
APFS container (nu1, already grafted by the driver) at
`/private/preboot/Cryptexes/OS` and at `/System`, writes stage0,
then continues to launchd instead of panicking. The kernel is
unchanged from build 59. Peridot itself is stuck at the same
place — its own STATUS.md says launchd starts but dyld aborts on
the missing cache because the SystemOS cryptex has no graft. The
build-61 test proved probe 9 RAN (ramfs mounted, both
`/private/preboot/Cryptexes` mkdirs OK) — but the first APFS
mount of nu1 failed: the only probe-9 printf is
`peridot-cryptex: probe9 mnt2=-1`, and `mnt2` is initialized to
-1 and assigned only inside the second loop, so -1 means the
second loop never ran, i.e. the first mount failed on all 9
mount-arg variants and the cryptex was never mounted anywhere
(the `/System` mount was never even attempted). The failure is
identical to build 60, line for line: same `Library not loaded:
/usr/lib/libSystem.B.dylib (no such file, no dyld cache)`,
same `panic: initproc failed to start`, same caller
`0xfffffff00772e4c0`. The probe-9 printf withholds the first
mount's error code, so build 62 is a DIAGNOSTIC, config-only:
it removes `peridot-cryptex-continue=1` from
`chenfeng/board.toml` kernel_args (keeping
`peridot-cryptex-probe=9`), so probe 9 panics BY DESIGN with
`peridot-cryptex: probe9 a=%d dev=%d mk=%d/%d cry=%d
e=%d/...` — the `cry` value is the first mount's error code,
which is what the build-63 fix follows from. The kernel is
unchanged from build 59; the trust cache is still delivered.
Build 62 will not boot to launchd — photograph the panic line.
The build-62 test printed the answer: `panic(cpu 0 caller
0xffffffff0076fb0a0): peridot-cryptex: probe9 a=0 dev=0 mk=0/0
cry=22 e=2/2/0/2/2/2/2/0/0/0/0/2/2/2/2 @bsd_init.c:1688` —
`cry=22` is EINVAL: `mount_common` rejects the kernel mount
before the APFS code ever runs, because the mount targets a
`VFC_VFSLOCALARGS` filesystem with no VOLBYROLE/BASESYSTEMROOT
flag. The first fix direction (a probe-10 `vfs_mountroot`
bypass) was superseded in code review: peridot's own
`peridot-mount-debug.patch` — already applied in chenfeng's
series — adds a `peridot-kernel-localargs` boot-arg escape
hatch that skips that EINVAL rejection; with `>= 2` the devpath
is read directly from the probe's blob, namei uses
`UIO_SYSSPACE`, and the `vcount > 1` EBUSY check is also
skipped. So probe 9's `kernel_mount` call is correct once
`peridot-kernel-localargs=2` is set, and no probe-10 bypass is
needed. Build 63 is the fix, config-only: it adds
`peridot-kernel-localargs=2` + `peridot-mount-debug=1` to
`chenfeng/board.toml` kernel_args and restores
`peridot-cryptex-continue=1` (the diagnostic panic must NOT
stay in). The kernel is unchanged from build 59; the trust
cache is still delivered. Expected: probe 9 mounts the SystemOS
cryptex (`mnt2=0`, `stage0=0`, plus `pm: localargs=` lines),
launchd gets past libSystem, Apple logo → lock screen → home
screen. The build-63 test got past the EINVAL (localargs=2
active — the `pm: localargs=2` line printed and the mount
proceeded) but crashed with a kernel data abort: `panic(cpu 0
caller 0xfffffff0074b44e4): Kernel data abort. (saved state:
0xfffffff0074b42f8)` — pc `0xfffffff0074b44e4` is `ldr x8,
[x9], #8` in `mount_common`, FAR=0x1300, ESR 0x9600000f
(synchronous external abort, not a NULL deref). The
localargs>=2 block in `mount_common` directly dereferences the
mount-data pointer 0x1300 (peridotScratch=0x1000, a low address
the kernel cannot dereference from EL1). Build 64 is the fix,
config-only: `peridot-kernel-localargs=2` → `1` in
`chenfeng/board.toml` kernel_args (probe=9, continue=1,
mount-debug=1 kept). localargs=1 reads the devpath via `copyin`
instead, which works on the low scratch page, while still
skipping the EINVAL rejection and the `vcount > 1` EBUSY check.
The kernel is unchanged from build 59; the trust cache is still
delivered. Expected: probe 9 mounts the SystemOS cryptex
(`mnt2=0`, `stage0=0`, `pm: localargs=1` line), launchd gets
past libSystem, Apple logo → lock screen → home screen. The
build-64 test video (last 1:30, read frame by frame) proved
the first mount SUCCEEDS: `pm: kernel_mount fs=apfs -> 0` at
`/private/preboot/Cryptexes/OS` (v~18 s), no data abort anywhere
(the localargs=1 copyin fix worked) — but the second mount at
`/System` fails EBUSY (16) on every variant (`pm: kernel_mount
fs=apfs -> 16`, `peridot-cryptex: probe9 mnt2=16`): `/System`
is already the root mount, so the kernel refuses a second mount
on the same path. The cryptex IS mounted — the dyld cache is
reachable under `/private/preboot/Cryptexes/OS/...` — but dyld
looks in `/System/Library/Caches/...`, so launchd still died on
the same `Library not loaded: /usr/lib/libSystem.B.dylib` /
`initproc failed to start` panic (same caller
`0xfffffff00772e4c0`). The problem is no longer the mount call
— it is the graft: `FSIOC_GRAFT_FS` is not viable (it needs a
file vnode, and the 3.3 GB copy is infeasible at the measured
read rate). Build 65 is the fix, a kernel rebuild: new probe
10 mounts ramfs at `/System` and symlinks `/System/Library`
to the cryptex's Library dir (new `peridot_kernel_symlink`
helper in `bsd/vfs/vfs_syscalls.c`, new probe 10 in
`bsd/kern/bsd_init.c`; the probe checks the runtime layout —
cache at `.../OS/System/Library/...` first, `.../OS/Library/...`
fallback — and always continues to launchd). Kernel sha
`f44371d2…` (was `b845a6649…` since build 59); `board.toml`
probe=10, continue=1, localargs=1, mount-debug=1 kept; the
trust cache is still delivered. The build-65 test (last 2 min of video, read frame
by frame) proved probe 10 mounts the cryptex — `cry=0` — but
finds the dyld cache at NEITHER expected path: `lib=(none)`,
`sysramfs=-1`, `sym=-1`, so the ramfs+symlink step was skipped
and launchd still died on the same `Library not loaded:
libSystem.B.dylib` panic. The mount works; the layout is
unknown — the cryptex's Library dir is not where probe 10
looked. Build 66 is the fix, a kernel rebuild: new probe 11
maps the mounted cryptex level by level (12
`peridot_path_probe` calls, printed as `p=...`, one per path
from the mount point down to the cache file) so the real
layout shows up in the log; if the cache IS found at one of
the two known paths, probe 11 still does the ramfs+symlink
and continues to launchd. Kernel sha `59dd56d9…` (was
`f44371d2…`); `board.toml` probe=11, continue=1, localargs=1,
mount-debug=1 kept. Expected:
probe 11 prints `peridot-cryptex: probe11 a=0 dev=0 mk=0/0
cry=0 lib=... p=...` with the layout revealed, and if the
cache is found, `sysramfs=0 sym=0` and launchd gets past
libSystem — Apple logo → lock screen → home screen.

What works, seen on the phone:

- Firmware boots to the Project Silicium boot manager, then the
  UniXNU menu lists `UniXNU (chenfeng)` and boots it on timeout.
- The XNU kernel boots: VM bootstrap, zone_init, trust-cache load,
  AMFI/Sandbox, IOKit driver matching. No AppleARMCPU panic since
  build 43 (the CPU device-tree fix).
- The NativeUfs driver starts on the expert device; build 58 uses
  `probe=55` (shngroot path) and enters the APFS root step through
  the manifest instead of expecting NXSB at the partition start.
  Earlier builds used `probe=18`. The `no NXSB` panic is gone
  under probe 55. Build 58 hung after `NU-HB-LUN` in the lane
  allocation; build 59 skips it, and the build-59 test reached
  **launchd (pid 1) starting** — the root device published, APFS
  mounted the SHNGROOT OS window, and the kernel exec'd
  `/sbin/launchd` from it. The `no NXSB` and `IOFindBSDRoot`
  panics are both gone.
- launchd starts, and with build 60's trust cache loaded it gets
  past dyld (`loaded external trust cache module: 1`, no AMFI dyld
  rejection) — but then dies on the missing dyld shared cache
  (`Library not loaded: /usr/lib/libSystem.B.dylib`, `initproc
  failed to start` panic). Build 61 mounted the SystemOS cryptex
  (probe 9): probe 9 ran (ramfs + mkdirs OK) but the first APFS
  mount of nu1 failed on all 9 variants (`probe9 mnt2=-1`,
  second loop never ran), so the failure was identical to
  build 60. Build 62 is a diagnostic that panics by design to
  reveal the first mount's error code — and it did: `cry=22`
  (EINVAL), the `mount_common` rejection before the APFS code
  ever runs. Build 63 used peridot's own `peridot-kernel-localargs=2`
  escape hatch to skip that rejection, and the test proved the
  EINVAL was gone — but it crashed with a kernel data abort
  (FAR=0x1300, the localargs>=2 block dereferencing the low
  scratch page). Build 64 uses `peridot-kernel-localargs=1`
  instead: the `copyin` path for the devpath, which works on the
  low scratch page while still skipping the rejection — and the
  build-64 test proved it: no data abort, and the first mount
  SUCCEEDED (`pm: kernel_mount fs=apfs -> 0` at
  `/private/preboot/Cryptexes/OS`). The second mount at `/System`
  failed EBUSY (16) on every variant (`probe9 mnt2=16`) because
  `/System` is already the root mount — so the cryptex is
  mounted but dyld still cannot see it. Build 65 uses probe 10
  (ramfs at `/System` + a symlink from `/System/Library` to the
  cryptex's Library dir) — and the test proved the mount works
  (`cry=0`) but the cache is at neither expected path
  (`lib=(none)`, so the symlink was skipped). Build 66 uses
  probe 11, which maps the mounted cryptex level by level so
  the real layout shows up in the log.
- UFS power and clocks are ON (build 46 proved it with a read-only
  register dump: GDSC PWR_ON set, all branch enables set).
- The UFS host-controller registers answer MMIO reads and writes;
  the SMMU bypass config passes its own readback checks.
- The fDeviceInit handshake completes (`NU-DEVINIT-SET result=0`,
  `NU-DEVINIT-POLL poll=0 v=0 done`, `NU-HB-DEVINIT result=0`).
- The NOP succeeds with transaction code `0x00` (`NU-NOP-OUT try=0
  ucd0=00 tag=1`, `NU-NOP-RESULT try=0 ocs=0 rsp=20 ...`). The
  build-47 write of `0x20` was wrong: `0x20` is the NOP IN response
  code, not NOP OUT. Build 54 removed it.
- `hostBringUp` completes (`NU-HB-PWR/WAKE/LUN/DONE`) and `part_find`
  finds userdata (`first=253000`).
- The container read completes: 1408 chunks of 128 KiB, ~0.60 s per
  chunk (~213 KiB/s, ~14 minutes), logged by `NU-READ-PROG` every
  4 MiB, ending `read=45056 remain=0 total=45056`.
- The `no NXSB` panic proves the driver works end to end
  (`NATIVE_UFS apfs-md: no NXSB at +0x20 (magic 00000000)
  @NativeUfs.cpp:3495`).

What is happening now:

- `userdata-root.img` (9.4 GB) is flashed; Android user data is
  wiped, Android system partitions untouched. The phone can still
  boot Android again because the stock boot image was restored, and
  `fastboot boot` works again. iOS is proven with `fastboot boot`
  first; the owner targets iOS-only boot, so the boot image is
  flashed only after iOS is proven that way. Do not erase userdata
  — it holds the good SHNGROOT image; do not re-flash it.
- Build 65 is tested and superseded by build 66. Build 65's
  test video (last 2 min, read frame by frame) proved probe 10
  mounts the cryptex (`cry=0`) but finds the dyld cache at
  NEITHER expected path (`lib=(none)`, `sysramfs=-1`, `sym=-1`):
  the ramfs+symlink step was skipped, so launchd still died on
  the same `Library not loaded: /usr/lib/libSystem.B.dylib`
  panic. The mount works; the layout is unknown. Build 66 is
  the fix, a kernel rebuild: new probe 11 maps the mounted
  cryptex level by level (12 `peridot_path_probe` calls,
  printed as `p=...`, one per path from the mount point down to
  the cache file) so the real layout shows up in the log; if
  the cache IS found at one of the two known paths, probe 11
  still does the ramfs+symlink and continues to launchd.
  Kernel sha `59dd56d9…` (was `f44371d2…`); `board.toml`
  probe=11, continue=1, localargs=1, mount-debug=1 kept. On
  test it should print `peridot-cryptex: probe11 a=0 dev=0
  mk=0/0 cry=0 lib=... p=...` with the layout revealed, and if
  the cache is found, `sysramfs=0 sym=0` and launchd gets past
  libSystem. Send a 5+ min video.
- Build 55 tried 512 KiB transfers to speed the read; the 532,480 B
  contiguous DMA allocation never completed, so build 56 reverted
  to 128 KiB and gave the root-device wait ~900 s instead. A larger
  transfer needs a multi-entry PRDT, not a bigger single allocation.
  Build 57 takes the other route: 4 lanes of 128 KiB each, pipelined,
  so the read should run ~4x faster (~212 s instead of ~847 s). A
  multi-entry PRDT was not built — it would consume the same 4
  buffers the pipeline uses. Note: probe 55 reads the root on demand
  via the single-lane path, so boot speed under probe 55 is a
  separate later concern.

What is not working / not built yet:

- Root filesystem mount and launchd now work (build 59); the trust
  cache loads and launchd gets past dyld (build 60). Home screen
  is blocked on the SystemOS cryptex mount: build 61's probe 9
  ran but the first APFS mount of nu1 failed on all 9 variants
  (`mnt2=-1`); build 62's diagnostic panic printed the reason,
  `cry=22` (EINVAL) from `mount_common`. Build 63 used
  peridot's `peridot-kernel-localargs=2` escape hatch to skip
  that rejection — the test proved the EINVAL was gone, but it
  crashed with a kernel data abort (FAR=0x1300, the
  localargs>=2 block dereferencing the low scratch page).
  Build 64 uses `peridot-kernel-localargs=1` instead (the
  `copyin` path) — the test proved the data abort is gone and
  the first mount SUCCEEDS, but the second mount at `/System`
  fails EBUSY (16) on every variant because `/System` is
  already the root mount. Build 65 uses probe 10 (ramfs at
  `/System` + symlink `/System/Library` to the cryptex's
  Library dir) — the test proved the mount works (`cry=0`)
  but the cache is at neither expected path (`lib=(none)`),
  so the symlink was skipped. Build 66 uses probe 11, which
  maps the mounted cryptex level by level (12 path probes,
  printed as `p=...`) so the real layout shows up in the
  log — untested as of this writing.
- Touch (Synaptics S3905S, not peridot's Goodix), camera, network,
  USB, audio, haptics, GPU (the Adreno 735 driver is a skeleton),
  buttons in UEFI, SPMI/PMIC bring-up, ClockDxe Loop 4, TzDxeLA /
  Keymaster (skipped for now), UsbConfigDxe (needs the QFPROM
  region mapped). Peridot's known kernel-stage limits also apply:
  the dyld shared-cache abort is the exact place peridot itself is
  stuck, plus no writable Data volume.
- The full fix-later list is in `chenfeng/BUILD-ATTEMPT.md` §6.88
  and the build log.

## Safety rules

- **RAM-only boot.** Test with `fastboot boot <image>` only. A
  reboot restores Android.
- **Never flash** `xbl`, `abl`, `hyp`, `tz`, `uefi`, GPT, `persist`,
  `modemst1/2`, `fsg`, `fsc`, `boot`, `dtbo`, `vbmeta`, or
  `vendor_boot`. Flashing `vendor_boot` is not authorized at all.
- **Flash `userdata` only when the owner explicitly says so at the
  time.** It wipes Android data (the 9.4 GB `userdata-root.img`
  replaces the partition). Never flash a peridot image on chenfeng,
  and never copy peridot LBAs or offsets.
- No UART / test points / opening the phone: software-only,
  screen-visible debugging only.

## Prerequisites

- Linux x86_64 (built on Ubuntu 24.04), ~150 GiB free disk, 8 GiB
  RAM or more. On a small VM, build with `-j1`: parallel clang
  jobs OOM. Ubuntu 22.04 also works — `setup.sh` installs the
  missing pieces itself (python3.11, a newer CMake, the LLVM apt
  repo for llvm-18).
- macOS / Windows also work: `setup.sh` detects the host, installs
  Docker Desktop if needed, builds the `ios-chenfeng-build` image
  from the `Dockerfile`, and runs the Linux setup inside it with
  the repo folder mounted — the workspace persists on the host.
  Give Docker Desktop at least 8 GiB RAM and 150 GiB disk
  (Settings > Resources). USB/fastboot does not pass through to
  Docker on a Mac, so flashing still happens from the host terminal.
- `fastboot` / `adb` (Android platform-tools) and a USB cable.
- An unlocked Xiaomi 14 Civi / Civi 4 Pro, slot A.
- Git, Python 3.12, and the packages below.
- The Apple IPSW (see "Where to place what"). It is not in this
  repo. The ZestOS ROM is not needed at all: the files taken from
  it are in this repo (see "Stock firmware").

Install the host packages (Ubuntu 24.04):

```sh
apt-get update && apt-get install -y --no-install-recommends \
  git patch flex bison bzip2 cpio rsync curl wget ca-certificates \
  tcsh unifdef cmake clang lld mtools build-essential pkg-config \
  ninja-build python3 python3-dev xz-utils libssl-dev zlib1g-dev \
  libbsd-dev uuid-dev llvm-dev libclang-dev device-tree-compiler \
  aria2 7zip
```

## Repo layout

```text
chenfeng/        device repo: board config, DTS, kernel patches,
                 ShengUfs driver source, UEFI driver set, docs,
                 build/verify scripts (tools/)
mu-silicium/     chenfengPkg (UEFI device package), chenfeng.toml,
                 Silicium-ACPI tables, Binaries/chenfeng (driver
                 binaries), stock/uefi.img (the stock UEFI image
                 the drivers were extracted from) + fv_parse.py
                 (the extractor), the patches vs Mu-Silicium
                 147965d7, and the script that built
                 Binaries/chenfeng
unixnu/          patches vs UniXNU f383c9f (RamDiskDxe, devicetree.py,
                 DarwinBoot guard) + FRAMEWORK-DEVIATIONS.md
sm8635-common/   shared SM8635 SoC package (DTS, kernel config, patches)
```

## Where to place what

Builds are done from one workspace directory with this layout
(paths below are relative to it; the build commands assume it).
The workspace lives inside this repo as `workspace-files/`
(created by `setup.sh`, gitignored — it holds the framework
checkouts, the IPSW, the toolchain, and build output):

```text
ios-chenfeng/workspace-files/
  unixnu/               UniXNU @ f383c9f + unixnu/patches/ applied
  Mu-Silicium/          Mu-Silicium @ 147965d7 + mu-silicium/ files
                        copied in + mu-silicium/patches/ applied
  UniXNU-sm8635-common/ sm8635-common/ from this repo
  chenfeng/             chenfeng/ from this repo
  UniXNU-chenfeng -> chenfeng/   (symlink; the framework is
                        invoked with -D ../UniXNU-chenfeng)
  ipsw/
    iPhone14,5_27.0.1_24A446_Restore.ipsw
  toolchain/            UniXNU toolchain (built by setup-toolchain.py)
  tmp/                  build work dir (TMPDIR)
```

### IPSW (Apple, 11.1 GB — not in this repo)

iPhone 13 iOS 27.0.1 (24A446). The old iPad Pro iPadOS 17.7.11 IPSW
(21H461) belonged to the iPadOS project, now on branch
`legacy/ipados-17.7.11`.

```text
https://updates.cdn-apple.com/2026FallFCS/90c4b7bf-5459-4bc4-9699-76de783e3f74/iPhone14,5_27.0.1_24A446_Restore.ipsw
```

Verify before use:

```text
size    11,144,737,412 bytes
sha256  85c9b4a022e41d8d3d1e39e351cb6ccfabee80d1ed5f836eb9b7462d5127438c
```

Place it at `ipsw/iPhone14,5_27.0.1_24A446_Restore.ipsw`.

### Stock firmware (from ZestOS — now in this repo)

No ROM download is needed. The files taken from the ZestOS ROM
are in this repo already:

- `mu-silicium/stock/uefi.img` — the stock UEFI firmware-volume
  image (2,818,048 bytes, sha256
  `9b7677bda39efaaf22735e98847e139b61874aeb9556fd686d874f6c8d73fb0a`),
  extracted from `ZestOS-2.1-OS3.0.306.0_chenfeng_by_xeon_man.zip`
  (sha256
  `26486511e6c1500f0a22e2ae2c4209ca704933e7c41eb1140991f3f7385b136d`,
  Xiaomi 14 Civi Updates channel, @xeon_man). The ROM zip itself
  is **not** in this repo and is not needed: it stays local only.
  Standing rule — if a new file is ever needed from ZestOS, add
  only that extracted file, never the full ROM.
- `mu-silicium/fv_parse.py` — the firmware-volume parser that
  extracts the drivers from `uefi.img` (usage:
  `fv_parse.py <image> [outdir]`).
- `mu-silicium/Binaries/chenfeng` — the driver set the firmware
  build uses, already in this repo (334 files). Regenerating it
  from stock is only needed if you want to rebuild it from
  scratch:

```sh
python3 mu-silicium/fv_parse.py mu-silicium/stock/uefi.img /tmp/fv_uefi
python3 mu-silicium/build_binaries_chenfeng.py <workspace> /tmp/fv_uefi
```

`<workspace>` is the `workspace-files/` directory from the layout
above; it must already contain `Mu-Silicium/Binaries/peridot`
(the peridot driver template, from the peridot UEFI tree —
hoshikv/UniXNU-peridot, linked under Upstream references) and
`Mu-Silicium/Platforms/Xiaomi/chenfengPkg`. The script matches the
extracted drivers by FILE_GUID, verifies every chenfengPkg
reference resolves, and writes its report to
`chenfeng/binaries-chenfeng-report.json`. What it produces is the
**stock** tree: our driver patches (the `.patched.efi` files, and
the `NpaDxe.inf` edit pointing at `NpaDxe.patched.efi`) are
already in the repo's `Binaries/chenfeng` — re-apply them after
regenerating, with the scripts in `chenfeng/tools/` (see
`chenfeng/BUILD-ATTEMPT.md` for which patch goes where; the stock
backups are in `chenfeng/drivers-stock-backup/`).

The stock `boot.img` is **not** in this repo either — it is a
reference only, and only its header values matter. Verified from
the ROM's `boot.img` (100,663,296 bytes): `ANDROID!` magic, header
version 4, `header_size` 0x630, `kernel_size` 35,432,960,
`ramdisk_size` 0; the kernel Image header has `text_offset` 0 and
`flags` 0xa (see `chenfeng/BUILD-ATTEMPT.md`). The stock
`vendor_boot.img` is likewise not in the repo: it only proved the
`/chosen` initrd is the vendor ramdisk, not our payload.

### Device tree

The build uses `chenfeng/dts/chenfeng.dts`, derived from the live
DTB pulled from a rooted phone (`/sys/firmware/fdt`, 803,852
bytes). The SoC-only DTB from the prebuilt-kernel repo
(`gitlab.com/xiaomi-chenfeng/android_device_xiaomi_chenfeng-kernel`,
`images/dtbs/01_dtbdump_Qualcomm_Technologies,_Inc._Cliffs_SoC.dtb`,
475,377 bytes) is a fallback reference, not the live tree: it has
no panel, no touch and an empty memory node. Never commit a DTB
with device identifiers in it.

### Your device's chip id (required, not in this repo)

The payload step needs a per-device seed, `unique_chip_id`. Read
it from your own phone (rooted Android):

```sh
cat /sys/devices/soc0/serial_number   # decimal; convert to hex
# or: fastboot getvar cpuid — the low 32 bits are the same value
```

Put it in `chenfeng/local.toml` (`unique_chip_id = "0x..."`) or
pass it on the payload command line (below). The value in this
repo is a placeholder — replace it. Do NOT copy another device's
chip id: the seed must be stable per device and never reused
across boards.

## Setup scripts

Run these from the repo root (`ios-chenfeng/`).

### setup.sh — create / repair the workspace

```sh
./setup.sh [--skip-toolchain] [--skip-kernel] [--skip-firmware]
           [--builds-only] [--download-ipsw]
           [--chip-id 0x...] [--ipsw-url <link>]
```

Idempotent — safe to re-run. It checks the host, installs the host
packages, clones UniXNU @ `f383c9f` and Mu-Silicium @ `147965d7`
into `workspace-files/`, applies the chenfeng patches, copies the
device files in, checks/downloads the IPSW, asks for the phone's
chip id (written to the workspace's `chenfeng/local.toml` only —
the repo copy stays the placeholder), builds the toolchain, then
runs the README §3 defconfig/fetch/status, §4 kernel, and §6
firmware steps. It does NOT build a boot image. On macOS /
Windows it runs the whole setup inside Docker (see Prerequisites).
If an old sibling `peridot-chenfeng/` workspace is still beside
the repo, it moves it into `workspace-files/` instead of
re-cloning.

### build-user-data.sh — build the userdata image

```sh
./build-user-data.sh
```

Asks whether to upload to Gofile (default yes) and whether to split
into 1 GB parts, then builds the userdata image (skipped if it
already exists and hashes correctly), verifies it (SHNGROOT
manifest + APFS volume identities), splits, and uploads. Ubuntu
only. The iOS 27 OS/SystemOS images are AEA-encrypted; the build
decrypts them on Linux with the blacktop `ipsw` tool (pinned
release, sha256-verified, downloaded into the workspace toolchain
if absent) via `chenfeng/tools/build-shngroot.py`, one window at a
time. Needs the Gofile token in `.env` only if uploading (copy
`env.example` to `.env`). It does NOT flash anything.

### clean.sh — undo the setup

```sh
./clean.sh
```

Removes temp files created outside the repo folder, uninstalls the
host packages `setup.sh` installed (Linux), removes the Docker
container and image used for the build, asks whether to keep
Docker, and asks whether to remove ALL files in this repo folder
(the whole `ios-chenfeng/` directory — workspace, IPSW, toolchain,
everything; a fresh `git pull origin main` + `./setup.sh` brings
it back). Every destructive step asks first (default: no).

## How to build

All commands run from inside `workspace-files/unixnu/` unless
noted. The toolchain step is slow the first time (the LLVM build
is 3,136 ninja steps, ~2–2.5 h on a small VM); later steps are
minutes.

### 1. Checkouts + patches

```sh
git clone --recurse-submodules https://github.com/UniXNU/UniXNU.git unixnu
git -C unixnu checkout f383c9f
git -C unixnu apply ../unixnu/patches/chenfeng-f383c9f.patch
git -C unixnu/drivers/DarwinBoot apply ../../unixnu/patches/darwinboot-guard.patch

git clone https://github.com/Project-Silicium/Mu-Silicium.git Mu-Silicium
git -C Mu-Silicium checkout 147965d7
# copy the chenfeng files into the checkout:
cp -r ../mu-silicium/Platforms    Mu-Silicium/
cp -r ../mu-silicium/Resources    Mu-Silicium/
cp -r ../mu-silicium/Silicium-ACPI Mu-Silicium/
cp -r ../mu-silicium/Binaries     Mu-Silicium/
git -C Mu-Silicium apply ../mu-silicium/patches/chenfeng-147965d7.patch

cp -r ../sm8635-common UniXNU-sm8635-common
cp -r ../chenfeng chenfeng
ln -s chenfeng UniXNU-chenfeng
```

The Mu-Silicium patch carries the BootShim payload-copy fix
(the stack size must cover the payload), the marker paints, the
entry-arg HOB injection and the framebuffer/entry changes. The
UniXNU patch carries the RamDiskDxe fixed-address payload delivery
and the device-tree CPU properties. The DarwinBoot patch is the
`DARWIN_PRINT` guard (the loader asserts on a NULL console before
the console drivers run).

### 2. Toolchain

```sh
mkdir -p ../tmp ../toolchain
cd unixnu
TMPDIR=/home/hatch/workspace/ios-chenfeng/workspace-files/tmp \
UNIXNU_TOOLCHAIN=/home/hatch/workspace/ios-chenfeng/workspace-files/toolchain \
python3 scripts/linux/setup-toolchain.py \
  ../toolchain -j1
```

Use a prefix under `/home`, not the default `/opt/unixnu-linux`,
if `/opt` is a small overlay (7.5 GiB is too small for an LLVM
build); the work dir must also be under `/home` (`/var/tmp` is a
2 GiB tmpfs and the LLVM tree alone is ~3 GiB). `-j1` is for
low-RAM machines; use more jobs if you have the RAM. The script
installs the patched clang, ld64, mig, iig, lzfse and the
`xcrun`/`plutil`/`codesign` shims. Verify with
`xcrun -find clang` (it must point at the toolchain clang).

VM-restart caveat: a restart wipes apt packages, `/usr/bin`
shims, `/opt` and `/tmp`. After one, reinstall the apt packages
above, re-run the setup script (it resumes from the surviving
LLVM build tree if the work dir is under `/home`), and re-check
`xcrun -find clang` before building.

### 3. defconfig / fetch / status

```sh
cd unixnu
TERM=dumb NO_COLOR=1 python3 unixnu defconfig chenfeng_defconfig -D ../UniXNU-chenfeng
TERM=dumb NO_COLOR=1 python3 unixnu fetch -D ../UniXNU-chenfeng
TERM=dumb NO_COLOR=1 python3 unixnu status --json -D ../UniXNU-chenfeng
```

### 4. Kernel

```sh
./unixnu kernel --ipsw ../ipsw/iPhone14,5_27.0.1_24A446_Restore.ipsw
```

About 3 minutes. Output:
`unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/kernel/kernel.macho`.

### 5. Payload

```sh
UNIXNU_UNIQUE_CHIP_ID=0x<your-chip-id> ./unixnu payload
```

The bare `./unixnu payload` fails asking for the chip id. Output:
`unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/payload/payload.img`
(64 MiB FAT: kernel trust cache, the ADT device tree, `unixnu.toml`).

### 6. Firmware

```sh
./unixnu firmware --uefi ../Mu-Silicium
```

Note the **space** after `--uefi`; the joined form
`--uefi../Mu-Silicium` is rejected. About 4–6 minutes. Output:
`Mu-Silicium/Build/chenfengPkg/DEBUG_CLANGPDB/FV/SILICIUM_UEFI.fd`
(3 MiB). Copy it to `chenfeng/tools/fdNN.bin`.

### 7. Verify + assemble the boot image

```sh
python3 chenfeng/tools/checkNN.py chenfeng/tools/fdNN.bin chenfeng/tools/fdNNwork
python3 chenfeng/tools/spliceNN.py chenfeng/tools/fdNN.bin boot.img.ramdiskNN
```

`checkNN.py` is a section-aware FD verification (it extracts the
nested FVMAIN, matches PE32s against the on-disk `.efi` files and
checks every driver patch). `spliceNN.py` assembles the boot
image from the previous image (shim + DTB, verified) + the new FD
+ the new payload. Use the latest `NN` scripts in
`chenfeng/tools/`; each build's scripts hard-code the previous
image and its sha256 as the base.

Boot-image layout (Android v4 header, `header_size` 0x630):

```text
shim     0x00-0xE0          BootShim (copies the payload to 0xF0000000)
FD       0xE0-0x3000E0      SILICIUM_UEFI.fd (3 MiB)
DTB      0x3000E0-0x301A84  6,564 bytes
padding  to 0x302000
payload  0x302000-0x4302000 64 MiB FAT payload
kernel_size 0x4302000, ramdisk_size 0, file 70,266,880 bytes
```

The payload travels inside the kernel section (the peridot model):
a GKI vendor ABL rejects a ramdisk in `boot.img`, so the shim
copies the payload to the fixed address `0xF0000000` and the
RamDisk driver maps it there first (`MapFixedPayload`), falling
back to the `/chosen` window and a memory-map scan.

### 8. userdata (only if flashing — see Safety rules)

```sh
./build-user-data.sh   # from the repo root; answer n/n to skip upload/split
```

Output:
`workspace-files/unixnu/out/chenfeng/ios-27.0.1-24A446/chenfeng/userdata/userdata-root.img`
— SHNGROOT v1, 15,526,264,832 bytes (14.46 GiB), sha256
`735b3d5dcf7d609536b7be08dbdf08a0ac3d3f1d80fa8ddba2185387d69c973b`
(measured 2026-12-12, BUILD-ATTEMPT.md §6.175). Windows: `OS` at
0x100000 (9,512,681,472 bytes, raw APFS container
`Rave24A446.D17OS`, volume UUID
`B08D232D-F181-419C-A87D-CE38D6352193`) and `SystemOS` at
0x237100000 (6,012,534,784 bytes, `Rave24A446.D17SystemCryptex`,
volume UUID `0EC65A97-A5B0-45BA-9D60-8BBDF79A8A66`). Unlike the
iPadOS 17 OS image there is no GPT/UDIF wrapper — both decrypted
images are raw APFS containers. No DYLD or AppOS window: the dyld
split cache (arm64e + .01–.77) lives in the SystemOS cryptex, and
making it visible to launchd is kernel cryptex-graft work, not an
image change. The image is built, not uploaded and not flashed,
until the owner explicitly says to flash it (flashing wipes
Android).

Kernel boot args (in `chenfeng/package/unixnu.toml`):

```text
-v native-ufs-probe=55 sheng-pmgr=2 amfi_get_out_of_my_way=1
chenfeng-allow-unsigned-root=1 offline-apfs-load=1 rd=md0
amfi-allows-trust-cache-load=1 amfi_allow_any_signature=1
cpus=8 bootcpu=7 peridot-cryptex-probe=11 peridot-cryptex-continue=1
peridot-kernel-localargs=1 peridot-mount-debug=1 -restore
```

## What to run (test)

```sh
sha256sum boot.img.ramdiskNN   # verify against the build log first
fastboot boot boot.img.ramdiskNN
```

Video the whole boot. What you should see, in order: the
BootShim/SEC/PEI marker paints, the Project Silicium boot
manager, the UniXNU menu listing `UniXNU (chenfeng)`, the kernel
log (zone_init, trust cache, AMFI/Sandbox, IOKit matching), then
the NativeUfs `NU-` lines (`NU-START probe=55 ... expert=1`,
`NU-MD-ENTER`, `NU-HB-*` stage lines, `NU-NOP-OUT ucd0=00 tag=1`).
The last `NU-HB-` line printed is the hanging step if it stops.
Send the video and a photo of the final screen: the video is what
lets the next fix be read frame by frame.

If the bring-up completes, the expected next result is the shngroot
lines (`os off=100000 sz=16a408600`, `APFS partition at +0x4400`),
then APFS mount and launchd starting — which build 59 already
reached, and build 60 got past dyld with the trust cache loaded.
Build 61's probe 9 ran but the first cryptex mount failed
(`probe9 mnt2=-1`), so the failure was identical to build 60.
Build 62's diagnostic panic printed the reason: `cry=22`
(EINVAL), the `mount_common` rejection before the APFS code
ever runs. Build 63 was the fix: `peridot-kernel-localargs=2`
skips that rejection (peridot's own escape hatch, already in
the kernel) — the test proved the EINVAL was gone, but the
localargs>=2 block crashed with a kernel data abort at
FAR=0x1300 (it dereferences the low scratch page directly).
Build 64 is the fix: `peridot-kernel-localargs=1` reads the
devpath via `copyin` instead, which works on the low scratch
page while still skipping the rejection, so probe 9 should
mount the SystemOS cryptex (`mnt2=0`, `stage0=0`, plus `pm:
localargs=1` line) and launchd should get past libSystem —
Apple logo, lock screen, home screen. No `Library not loaded: /usr/lib/libSystem.B.dylib`, no
`no NXSB` panic (probe 55 does not take that path) and no
`IOFindBSDRoot` panic (build 59 skips the lane allocation that
hung build 58). **Do not flash userdata
on the basis of any panic alone** — it only proves the driver
works; flashing is a separate decision. If it is ever flashed:

```sh
fastboot flash -S 256M userdata userdata-root.img
```

The raw image is 9.4 GB against a 768 MiB max-download-size, so
sparse-chunk it (`-S 256M`) first, `img2simg` second. The userdata
partition is `sda31` (start sector 19,496,960, size 1,009,532,888
sectors). Flashing it wipes Android data.

## What is NOT in this repo

- The IPSW, the ZestOS ROM zip, the stock `boot.img` and
  `vendor_boot.img` (their header values are documented above),
  the live DTB,
  `userdata-root.img`, any `boot.img.ramdiskNN` image, any
  `SILICIUM_UEFI.fd` / `fdNN.bin`, the theos toolchain or any
  iPhoneOS SDK, peridot binaries (`Binaries/peridot`), or any
  device identifiers (chip id, serial, cpuid). Those live outside
  the repo as described above.
- The `.gitignore` covers all of them; do not commit them.

## Upstream references

- UniXNU framework and docs: https://github.com/UniXNU/UniXNU,
  https://unixnu.com/building
- Peridot (donor, same SM8635): https://github.com/WaLymT/UniXNU-peridot
  and https://github.com/slayedkaito/xnu-kernel-peridot-amiaxf
  (branch `peridot-2.3.4`); framework fork
  https://github.com/hoshikv/UniXNU-peridot
- HakiOS: https://github.com/oosexgang/hakios-xnu-kernel,
  https://hakios-developers.com/
- Xiaomi kernel source (chenfeng-u-oss, Android 14, kernel 6.1):
  https://github.com/MiCode/Xiaomi_Kernel_OpenSource
- Chenfeng AOSP trees: https://gitlab.com/xiaomi-chenfeng
- ZestOS ROM (source of the stock `uefi.img` now in this repo):
  https://t.me/Xiaomi_14_Civi_Updates (@xeon_man)

## Build log

`chenfeng/BUILD-ATTEMPT.md` is the full log of every build: what
was tried, what worked, what failed, and why — including the dead
ends (do not re-chase them: the ClockDxe table transplant, the
vendor-ramdisk delivery, the `AppleARMKCPU` misread, the
`function-*` string properties). Device identifiers in it are
redacted in this public copy.
