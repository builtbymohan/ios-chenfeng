#!/usr/bin/env python3
"""Swap the Mu-Silicium tree .patched.efi files for firmware build 30
(direct-write diagnostic). Run ONLY after the UFS build-29 agent has
finished (its completion arrives as a handoff) — this touches the shared
tree and the firmware build paths.

Pre-swap state (verified against the task-start state):
  ClockDxe.patched.efi   == d8a9f849 (skipclkpmic)
  PmicDxeLa.patched.efi  == dba32448 (skipclkpmic)
  UFSDxe.patched.efi     == 03db5003 (ufsfix, build-29 agent's variant)
  TzDxeLA.patched.efi    == c0d41142 (skipqsee, unchanged)
  NpaDxe.patched.efi / SPMIDxe.patched.efi == their stock .efi (verified
    by comparing to the .efi files, not hardcoded shas)
Post-swap (build 30):
  ClockDxe.patched.efi   = ClockDxe.clkwrites.efi (e9295a5f...)
  PmicDxeLa.patched.efi  = stock PmicDxeLa.efi (67477c75...)
  UFSDxe.patched.efi     = UFSDxe.skipufs.efi (9b1617fe...) — the proven
    skip, NOT the untested ufsfix, so the SPMI question is isolated
  TzDxeLA.patched.efi    = unchanged (c0d41142, skipqsee)
  NpaDxe / SPMI          = unchanged (stock)
The ufsfix variant stays in tools/ (UFSDxe.ufsfix.efi); nothing is
deleted. After this, run the firmware build:
  cd peridot-chenfeng/unixnu && PATH=/usr/lib/llvm-18/bin:$PATH \\
    CLANG_BIN=/usr/lib/llvm-18/bin ./unixnu/unixnu firmware \\
    --uefi ../Mu-Silicium 2>&1 | tee ../logs/chenfeng-firmware-build30.log
then copy Mu-Silicium/Build/chenfengPkg/DEBUG_CLANGPDB/FV/SILICIUM_UEFI.fd
to chenfeng/tools/fd30.bin and run check30.py."""
import hashlib, os, shutil, sys

ROOT = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng'
D = os.path.join(ROOT, 'Mu-Silicium/Binaries/chenfeng/QcomPkg/Drivers')
T = os.path.join(ROOT, 'chenfeng/tools')

def sha(p):
    return hashlib.sha256(open(p, 'rb').read()).hexdigest()

def check(p, exp, what):
    got = sha(p)
    assert got == exp, f'{what}: {got[:12]} != expected {exp[:12]}'
    print(f'{what}: {got[:12]} OK')

# pre-swap verification
check(os.path.join(D, 'ClockDxe/ClockDxe.patched.efi'),
      'd8a9f849cdfb08377974c8eb8f6680d199ff0c4731fdbb1363287f6c76215b80', 'ClockDxe.patched.efi (skipclkpmic)')
check(os.path.join(D, 'PmicDxe/PmicDxeLa.patched.efi'),
      'dba32448874ae2778571f4ebe3ec454004b05e58432c51df30eae226b3a68838', 'PmicDxeLa.patched.efi (skipclkpmic)')
check(os.path.join(D, 'UFSDxe/UFSDxe.patched.efi'),
      '03db5003b24cd56a98931bd3f7e3621b8ae966eedb1a5a63505b419215f3ecbe', 'UFSDxe.patched.efi (ufsfix)')
check(os.path.join(D, 'TzDxe/TzDxeLA.patched.efi'),
      'c0d41142287c2b47bfcd1dfc81674b497cc7d8a673ba77757664b7395a4a35a0', 'TzDxeLA.patched.efi (skipqsee)')
for name in ('NpaDxe', 'SPMIDxe'):
    a = sha(os.path.join(D, f'{name}/{name}.patched.efi'))
    b = sha(os.path.join(D, f'{name}/{name}.efi'))
    assert a == b, f'{name}.patched.efi != {name}.efi (not stock)'
    print(f'{name}.patched.efi == {name}.efi (stock {a[:12]}) OK')

# swap
shutil.copyfile(os.path.join(T, 'ClockDxe.clkwrites.efi'),
                os.path.join(D, 'ClockDxe/ClockDxe.patched.efi'))
shutil.copyfile(os.path.join(D, 'PmicDxe/PmicDxeLa.efi'),
                os.path.join(D, 'PmicDxe/PmicDxeLa.patched.efi'))
shutil.copyfile(os.path.join(T, 'UFSDxe.skipufs.efi'),
                os.path.join(D, 'UFSDxe/UFSDxe.patched.efi'))
print('swapped ClockDxe->clkwrites, PmicDxeLa->stock, UFSDxe->skipufs')

# post-swap verification
check(os.path.join(D, 'ClockDxe/ClockDxe.patched.efi'),
      'e9295a5ff4cad0c324d3a36995d83df548cd2c4c1e68288cbbc02c208cb0c504', 'ClockDxe.patched.efi (clkwrites)')
check(os.path.join(D, 'PmicDxe/PmicDxeLa.patched.efi'),
      '67477c7519d9594bf4dee5ca6d191b9620470afcc0a2e9e488526d49da0ade35', 'PmicDxeLa.patched.efi (stock)')
check(os.path.join(D, 'UFSDxe/UFSDxe.patched.efi'),
      '9b1617fede44003f0813a87f8bde95bf0bb04e30c49edc6343f36c64e22d7c04', 'UFSDxe.patched.efi (skipufs)')
check(os.path.join(D, 'TzDxe/TzDxeLA.patched.efi'),
      'c0d41142287c2b47bfcd1dfc81674b497cc7d8a673ba77757664b7395a4a35a0', 'TzDxeLA.patched.efi (skipqsee)')
print('SWAP OK — tree is build-30 state')
