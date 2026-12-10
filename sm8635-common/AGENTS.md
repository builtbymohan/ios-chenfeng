# Agent instructions

This repository owns shared SM8635 resources: the SoC DTSI, the SoC
kernel configuration fragment, and the SoC XNU patch series. Board
configuration, firmware selection, payload inputs and packaging
belong to the device repository. Build tools and the component
catalog belong to UniXNU.

Read before editing:

| Task | Required reading |
| --- | --- |
| Every change | https://unixnu.com/porting/soc-support and https://unixnu.com/porting/device-tree |
| Hardware values | The chenfeng stock DTB (`~/workspace/chenfeng-refs/chenfeng.dtb`, via `~/workspace/hakios-chenfeng/phone.dts`) and LineageOS `android_kernel_xiaomi_sm8635` (branch `lineage-24.0`) |
| Kernel | The selected OS profile and https://unixnu.com/xnu/source-and-patches |

Rules:

1. Every hardware value carries a citation to the phone.dts node it
   came from. Never fill a value by guesswork; leave it out and
   flag it `TODO(verify)` in the device repository instead.
2. Do not copy SM8550 values. `CONFIG_XNU_NATIVE_ADRENO`,
   `Sm8550Platform` and the Adreno 740 driver are SM8550-only and
   wrong here.
3. Only nodes carrying `unixnu,adt-name` are exported to the ADT:
   currently `gic`, `ufs`, `ufsphy` (the peridot-verified set).
   Never export a node whose lowest register is below 16 MiB.
4. Keep `patches/xnu/series` and `device:patches/xnu/series`
   disjoint — a patch listed in both is applied twice and the
   planner rejects it.
5. Do not use the `UniXNU-sm8550-common` clone in `/tmp/sm8550-ref`
   (execution-risk flag, 2026-12-05): its files were not copied
   into this package and must not be.
