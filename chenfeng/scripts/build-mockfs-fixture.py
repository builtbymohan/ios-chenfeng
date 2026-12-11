#!/usr/bin/env python3
"""Compile XNU's minimal executable-root filesystem for offline tests.

Chenfeng copy of the framework's build-mockfs-fixture.py (the device tree
prefers chenfeng/scripts/ over the framework's scripts/). The only change
from the framework version is the --target rewrite below: the kernel's
vfs_conf.o.json compile record pins --target to ios17 (the xnu build's base
triple), but the OS profile passes -miphoneos-version-min=27.0, and the
--target wins, so the object came out with deployment 17.0 while
kernel_target.check_object expects 27.0 (archive-07, build-16).
"""
import json
import os
import re
from pathlib import Path
import subprocess

from kernel_target import ARCH, IOS_VERSION, check_object

ROOT = Path(__file__).resolve().parents[1]
recipe = ROOT / 'build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/bsd/DEVELOPMENT/vfs_conf.o.json'
record = json.loads(recipe.read_text().strip().rstrip(','))
out = ROOT / 'build/mockfs-fixture'
out.mkdir(parents=True, exist_ok=True)
objects = []
for name in ('mockfs_fsnode', 'mockfs_vfsops', 'mockfs_vnops'):
    source = ROOT / '.cache/xnu-work/bsd/miscfs/mockfs' / (name + '.c')
    destination = out / (name + '.o')
    arguments = record['arguments']
    command = []
    index = 0
    while index < len(arguments):
        value = arguments[index]
        if value == record['file']:
            command.append(str(source))
        elif value == '-o':
            command.extend(['-o', str(destination)])
            index += 1
        elif value in ('-MF', '-MJ'):
            index += 1
        elif value not in ('-MD', '-MP') and not value.startswith(('-DMOCKFS=', '-UMOCKFS')):
            command.append(value)
        index += 1
    # iOS 27: rewrite every --target ios version to the profile's deployment
    # target (UNIXNU_IOS_VERSION, else -miphoneos-version-min from the
    # record). The record's ios17 --target would otherwise override the
    # -miphoneos-version-min=27.0 and check_object would refuse the object.
    # Same fix as chenfeng/scripts/build-arm-driver.py (component-ArmDTPlatform,
    # build-16).
    _target_minimum = os.environ.get('UNIXNU_IOS_VERSION') or next(
        (argument.split('=', 1)[1] for argument in command
         if argument.startswith('-miphoneos-version-min=')), '17.0')
    command = [re.sub(r'^(--target=[^-]+-apple-ios)[0-9.]+$', r'\g<1>' + _target_minimum, arg)
               for arg in command]
    command += ['-DMOCKFS=1']
    result = subprocess.run(command, cwd=record['directory'], capture_output=True, text=True)
    (out / (name + '.log')).write_text(result.stdout + result.stderr)
    if result.returncode:
        raise SystemExit(result.stderr[-4500:])
    check_object(destination.read_bytes(), destination.name)
    objects.append(destination)
archive = out / 'libmockfs_fixture.a'
archive.unlink(missing_ok=True)
subprocess.run(['xcrun', 'ar', 'rcs', archive, *objects], check=True)
print(f'3 XNU mockfs sources compiled (typed-allocation correction retained); ordinary {ARCH} / iOS {IOS_VERSION} audited')
print('Offline minimal-root fixture only; not an APFS driver or iPadOS filesystem')
