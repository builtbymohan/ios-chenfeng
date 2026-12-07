# UniXNU SM8635 support

Shared Qualcomm SM8635 ("cliffs", Snapdragon 8s Gen 3) support for
UniXNU: CPU topology, GICv3, UFS and Adreno 735 resources, and the
XNU patch series. Created 2026-12-05 on this VM because no published
`UniXNU-sm8635-common` repository exists — peridot's own `feeds.toml`
pins it as `https://github.com/OWNER/UniXNU-sm8635-common` with
commit `TODO-40-CHARACTER-COMMIT`, a placeholder, and resolves it
through a local unpublished checkout.

`soc.toml` selects `ArmCpu` and `ArmDTPlatform` only. Device
repositories supply memory layout, peripherals, firmware, power
policy, and packaging.

## Contents

| Path | Contents |
| --- | --- |
| `soc.toml` | SoC profile and component selection |
| `configs/sm8635.config` | Kernel configuration fragment (comment-only: no SoC-level setting verified yet) |
| `dts/sm8635.dtsi` | Shared hardware resources, from the chenfeng stock DTB |
| `patches/xnu/series` | Ordered SoC patches (empty for now — see the file) |
| `kits/` | No platform kit yet (see `kits/README.md`) |

## Hardware data — provenance

Every register value in `dts/sm8635.dtsi` is copied from the
chenfeng stock DTB, `~/workspace/chenfeng-refs/chenfeng.dtb`
(model "Qualcomm Technologies, Inc. Cliffs SoC", compatible
"qcom,cliffs", `qcom,msm-id = <0x266 0x10000>`), converted to
`~/workspace/hakios-chenfeng/phone.dts` (18,547 lines). Each node
in the DTSI cites the phone.dts node it came from. Cross-checked
against peridot's stock DTS (WaLymT/UniXNU-peridot
`dts/vendor/peridot-stock.dts`, same SoC) where noted. Nothing is
guessed; every unverified value is flagged `TODO(verify)` in the
device repository, not filled in here.

Clock-driver detail comes from LineageOS
`android_kernel_xiaomi_sm8635`, branch `lineage-24.0`
(`drivers/clk/qcom/gcc-cliffs.c` in `~/workspace/chenfeng-refs/`).

## Verified devices

None yet. Chenfeng (Xiaomi 14 Civi) is the first intended device;
no chenfeng boot has happened. Peridot (POCO F6, same SoC) is the
reference port — its evidence is peridot evidence, never presented
as chenfeng evidence.

## Build

Build through the UniXNU CLI from the framework checkout, with the
device repository pointing at this checkout via `local.toml`
(`[[source]] kind = "soc", name = "sm8635",
local = "../UniXNU-sm8635-common"`):

```sh
./unixnu defconfig chenfeng_defconfig -D ../UniXNU-chenfeng
./unixnu fetch
./unixnu status --json -D ../UniXNU-chenfeng
```

## Known gaps

- No SoC-level XNU patches yet (series is empty); the two patches
  peridot applies first live in the device series for now.
- No `Sm8635Platform` kit (GMU/GPU SMMU/clocks); peridot's
  platform operations live in its device `package/` instead.
- `clocks` properties are omitted from the DTSI nodes: their
  providers (gcc, dispcc) are disabled here, and a clocks
  reference to a disabled provider fails ADT generation. Clock
  wiring is TODO.
- Panel, touch, userdata GPT and the UEFI port are board-level
  gaps, not SoC gaps — see the chenfeng device repository.
