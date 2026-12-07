# chenfeng device repo (UniXNU)

Xiaomi 14 Civi / Civi 4 Pro, codename `chenfeng`, SM8635 Snapdragon 8s
Gen 3 ("cliffs"), Adreno 735. This is the device repo for the UniXNU
port: board config, device tree, kernel defconfig and patches, the
ShengUfs UFS driver source, the UEFI driver set, and the build/verify
scripts. The full build guide is the **root `README.md`** of this
repository — start there.

## What is in this directory

- `board.toml` — chenfeng board config (UniXNU format 2), derived
  from peridot's. Every copied value cites its source; every
  chenfeng value is flagged VERIFIED (from the live DTB) or
  TODO(verify).
- `local.toml` — local checkouts + your device's `unique_chip_id`.
  The value in this repo is a placeholder: replace it with your own
  device's SoC serial before building the payload (see the root
  README). Never copy another device's chip id.
- `dts/chenfeng.dts` — board device tree, derived from the live DTB.
- `configs/chenfeng_defconfig` — kernel defconfig deltas.
- `feeds.toml`, `porting.toml` — feed pins and the porting record.
- `drivers/ShengUfs/` — the ShengUfs UFS driver source (NativeUfs),
  including the chenfeng bring-up instrumentation and fixes.
- `drivers-stock-backup/` — the stock chenfeng UEFI drivers, for
  restoring a driver to stock.
- `package/` — UniXNU package additions (ShengPlatformPower,
  sm8635-gpu skeleton, `unixnu.toml` with the kernel boot args).
- `patches/` — XNU kernel patch series applied by the framework.
- `refs-kernel/` — the Xiaomi kernel-source references the bring-up
  relied on (GCC/camcc clock tables, SPMI arbiter, UFS host).
- `scripts/` — driver/kit build helpers.
- `tools/` — the per-build check/splice/retarget scripts
  (`checkNN.py`, `spliceNN.py`, `ramdisk_bpbNN.py`) plus the
  ClockDxe/NPA investigation scripts and the stock config blobs.
- `BUILD-ATTEMPT.md` — the full build log: what was tried, what
  worked, what failed, and why. Device identifiers in it are
  redacted (placeholders) in this public copy.
- `DEVICE-CHENFENG.md`, `RESEARCH-UPSTREAM.md`,
  `RESEARCH-PERIDOT-FORK.md`, `COMPARISON.md`,
  `CHENFENGPKG-PLAN.md`, `binaries-chenfeng-report.json`,
  `peridot-patched-drivers.md` — device dossier, upstream research,
  and the Binaries/chenfeng provenance record.

## What is NOT in this directory

No IPSW, no ROM, no userdata image, no boot image, no live DTB, no
device identifiers. See the root README for where each of those lives
and how to get it.
