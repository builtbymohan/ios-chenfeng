# Peridot `.patched.efi` drivers — what they are, and chenfeng's position

Source: `Mu-Silicium/Binaries/peridot/QcomPkg/Drivers/*/*.patched.efi` vs the
plain `.efi` next to them (byte-compared 2026-12-05). Eight `.inf` files
reference the `.patched.efi` name in their `[Binaries.AARCH64]` section:

- ButtonsDxe, ClockDxe, PmicDxeLa, SPMIDxe, TzDxeLA, UFSDxe,
  UsbConfigDxe, UsbMsdDxe.

## The patches (peridot .efi -> .patched.efi, same size, in-place)

| driver | regions | change (AArch64) | reading |
|---|---|---|---|
| ButtonsDxe | 2 (3 B) | `@0x3b18 4820->a801`, `@0x3b1c d6->ed` | small immediate/branch tweak |
| ClockDxe | 1 (8 B) | `fd7bbda9f65701a9` -> `000080d2c0035fd6` | `MOV X0,#0; RET` — function neutralised to return 0 |
| PmicDxeLa | 4 (24 B) | two `1f2003d5` NOPs; two `MOV W0,#0/2; RET` | two functions neutralised |
| SPMIDxe | 2 (16 B) | both -> `00008052c0035fd6` | `MOV W0,#0; RET` x2 |
| TzDxeLA | 1 (1 B) | `00 -> 01` | single flag/boolean flip |
| UFSDxe | 1 (8 B) | `4505009480fdff35` -> `210080d28f050094` | `MOV X1,#1; BL ...` — call-arg change |
| UsbConfigDxe | 3 (7 B) | `fd7bbfa9 -> c0035fd6` (RET); `a801->0d00`, `34->14` | early return + small tweaks |
| UsbMsdDxe | 1 (1 B) | `10 -> 00` | single byte clear |

These are peridot-porter binary hacks, almost certainly neutralising
hardware checks / waits that fail under Mu-Silicium (clock/PMIC/SPMI
timeouts, TZ calls, UFS init). They are peridot-build-specific: the
byte offsets are for peridot's driver builds only.

## Chenfeng decision (2026-12-05)

Do NOT copy peridot's `.patched.efi` files, and do NOT apply peridot's
byte offsets to chenfeng's drivers (different builds/sizes — that would
corrupt them). `Binaries/chenfeng` ships chenfeng's own stock drivers
extracted from the ZestOS ROM's `uefi.img`, placed under the
`.patched.efi` filenames the `.inf` files expect (see
`rom/build_binaries_chenfeng.py`, key `patched_name_stock_chenfeng`).

If the firmware boots but a specific driver hangs/fails, the equivalent
patch for chenfeng's build must be found by pattern-matching the same
function in chenfeng's driver (e.g. the `MOV X0,#0; RET` neutralisation
sites) — recorded here as the starting point, not yet done.
