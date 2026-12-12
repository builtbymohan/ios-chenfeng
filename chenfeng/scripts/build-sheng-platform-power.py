#!/usr/bin/env python3
"""Build the opt-in, guarded sheng original-PMGR integration instrument."""
import hashlib
import json
import os
import re
from pathlib import Path
import struct
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/sheng-platform-power'
OUT.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, str(ROOT / 'kits/XnuPrelink'))
from native_prelink import macho, backed_offset, exports


def run(command, **kwargs):
    return subprocess.check_output([str(v) for v in command], timeout=90, **kwargs)


def require(value, message):
    if not value:
        raise SystemExit(message)


# Pass-1 stub: the real PMGR bindings need a prelinked-kernel candidate to
# audit against, and there is none on a first build (no prelink has ever
# run for this OS profile). The audit below and the binding derivation
# both fail with 'No reference candidate available'. Emit a safe no-op
# archive so the kernel links and prelinks; pass 2 re-derives the real
# bindings once a candidate exists. This mirrors the ufs-bindings stub
# (archive-11): the pass-1 kernel is never booted with real PMGR.
# _sheng_pmgr_run is a plain ret (the real function returns immediately
# without the sheng-pmgr boot-arg and whenever its checks fail). The nub
# stubs fail closed: create returns NULL so the caller aborts, read
# returns 0, write is a no-op. _arm64_platform_sleep_hook is the zeroed
# pointer ArmCpu sets at start. NOTE: the hardcoded iOS 17 addresses and
# hashes in the real path below are NOT iOS 27 values; pass 2 must
# re-derive them from the iOS 27 kernelcache before real bindings work.
_candidate = ROOT / 'build/xnu-prelink/native-owner-ufs-rootauth3-candidate.macho'
if not _candidate.exists():
    _later = sorted((ROOT / 'build/xnu-prelink').glob('native-owner-ufs-cpu-desktop-*-candidate.macho'), key=lambda f: f.stat().st_mtime)
    if _later:
        _candidate = _later[-1]
# A candidate file existing is not enough: the audit + real bindings below
# are the legacy iPadOS 17 contract (hardcoded addresses/hashes, plan with
# 'extents'/'original_executable_sha256'). setup.sh section 10d stages the
# current iOS 27 fileset kernel.macho + kernel.json as the candidate, whose
# plan has neither key -- the audit then dies KeyError: 'extents' (6.177),
# and even with extents the iOS 17 bindings must never bind on iOS 27.
# Only a legacy-shaped plan may take the real path; anything else stays
# pass-1 stub until the iOS 27 PMGR/AMFI contract is re-derived.
_stub_reason = None
if not _candidate.exists():
    _stub_reason = 'no prelinked-kernel candidate yet'
else:
    try:
        _plan = json.loads(_candidate.with_suffix('.json').read_text())
    except Exception:
        _plan = {}
    if 'extents' not in _plan or 'original_executable_sha256' not in _plan:
        _stub_reason = ('candidate plan is not the legacy AMFI/PMGR audit '
                        'shape (no extents/original_executable_sha256); '
                        'iOS 27 PMGR/AMFI contract not yet re-derived')
if _stub_reason:
    _stub_asm = OUT / 'stub-bindings.S'
    _stub_asm.write_text(
        '.globl _sheng_pmgr_run\n.section __TEXT,__text\n.p2align 2\n_sheng_pmgr_run:\n    ret\n'
        '.globl _sheng_original_pmgr_nub_create\n_sheng_original_pmgr_nub_create:\n    mov x0, #0\n    ret\n'
        '.globl _sheng_original_pmgr_nub_read\n_sheng_original_pmgr_nub_read:\n    mov w0, #0\n    ret\n'
        '.globl _sheng_original_pmgr_nub_write\n_sheng_original_pmgr_nub_write:\n    ret\n'
        '.globl _arm64_platform_sleep_hook\n.section __DATA,__data\n.p2align 3\n_arm64_platform_sleep_hook:\n    .quad 0\n')
    _sdk = run(['xcrun', '--sdk', 'iphoneos', '--show-sdk-path'], text=True).strip()
    _asm_target = f"{os.environ.get('UNIXNU_XNU_ARCH', 'arm64e')}-apple-ios{os.environ.get('UNIXNU_IOS_VERSION', '27.0')}"
    run(['xcrun', 'clang', '-target', _asm_target, '-isysroot', _sdk, '-c', _stub_asm, '-o', OUT / 'stub-bindings.o'])
    _archive = OUT / 'libShengPlatformPower.a'
    _archive.unlink(missing_ok=True)
    run(['xcrun', 'ar', 'rcs', _archive, OUT / 'stub-bindings.o'])
    (OUT / 'build-report.json').write_text(json.dumps({
        'stub': True,
        'stub_note': 'Pass-1 stub: ' + _stub_reason + ', so no AMFI/PMGR audit and no real iOS 27 bindings. _sheng_pmgr_run is a ret, nub create returns NULL, nub read returns 0, nub write is a no-op, _arm64_platform_sleep_hook is zeroed. The pass-1 kernel links and prelinks; re-run the build once kernel.macho exists to derive real bindings (which also need the iOS 17 addresses/hashes in this script re-derived for iOS 27).',
        'archive_sha256': hashlib.sha256(_archive.read_bytes()).hexdigest(),
        'mode': 'pass-1 stub; not a functional power backend',
        'runtime_qualified': False}, indent=2) + '\n')
    print('STUB: ' + _stub_reason + '; libShengPlatformPower.a is a pass-1 no-op stub (_sheng_pmgr_run ret, nub create NULL); real bindings need the iOS 27 PMGR/AMFI contract re-derived')
    raise SystemExit(0)


print(run(['python3', ROOT / 'scripts/audit-amfi-pmgr-contract.py'], text=True), end='')
header = '''// Generated exact storage/slot ABI; private fields stay opaque.
#pragma once
#include <IOKit/IOPMGR.h>
class ApplePMGR : public IOPMGR {
 OSDeclareAbstractStructors(ApplePMGR)
 unsigned char originalPrivate[0x4b8a8-sizeof(IOPMGR)];
public:
'''
guards = ''
for i in range(177, 340):
    if i == 320:
        header += ' virtual uint32_t readAon();\n'
    elif i == 321:
        header += ' virtual void writeAon(uint64_t);\n'
    else:
        header += f' virtual void opaque{i}() = 0;\n'
        guards += f' void opaque{i}() override {{ unavailable({i}); }}\n'
header += '};\nstatic_assert(sizeof(ApplePMGR)==0x4b8a8,"Original provider storage");\n'
(OUT / 'OriginalPMGRABI.h').write_text(header)
(OUT / 'GuardedPMGRSlots.inc').write_text(guards)
source = ROOT / 'kits/chenfeng/ShengPlatformPower.cpp'
# (chenfeng adaptation 2026-12-05: peridot's script hardcodes kits/peridot/;
# this device's kit is named "chenfeng", so the package appears as
# kits/chenfeng/ in the build tree. Same file, same contents.)
obj = OUT / 'ShengPlatformPower.o'
record = json.loads((ROOT / 'build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/iokit/DEVELOPMENT/IOPlatformExpert.cpo.json').read_text().strip().rstrip(','))
command, i = [], 0
arguments = record['arguments']
while i < len(arguments):
    arg = arguments[i]
    if arg == record['file']:
        command.append(source)
    elif arg == '-o':
        command += ['-o', obj]
        i += 1
    elif arg == '-Xclang' and arguments[i + 1].startswith('-W'):
        i += 1
    elif not arg.startswith('-W'):
        command.append(arg)
    i += 1
# iOS 27: the kernel's IOPlatformExpert.cpo.json record pins --target to
# ios17 (the xnu build's base triple), but the OS profile passes
# -miphoneos-version-min=27.0. The -Werror below would make clang reject the
# override ("overriding '-mios-version-min=27.0' with
# '--target=arm64e-apple-ios17.0.0'"). Rewrite every --target ios version to
# the profile's deployment target (the OS profile is authoritative).
# Same fix as chenfeng/scripts/build-arm-driver.py (build-16).
_target_minimum = os.environ.get('UNIXNU_IOS_VERSION') or next(
    (argument.split('=', 1)[1] for argument in command
     if argument.startswith('-miphoneos-version-min=')), '17.0')
command = [re.sub(r'^(--target=[^-]+-apple-ios)[0-9.]+$', r'\g<1>' + _target_minimum, arg)
           for arg in command]
command += ['-Wall', '-Wextra', '-Werror', '-Wno-unused-parameter', '-Wno-c99-designator',
            '-Wno-reorder-init-list', '-Wno-deprecated-enum-enum-conversion',
            '-Wno-unnecessary-virtual-specifier', '-I', OUT, '-I', ROOT / '.cache/xnu-work/osfmk']
run(command, cwd=record['directory'])
raw = obj.read_bytes()
info = macho(raw)
require(info['kind'] == 1, 'Require actual ARM64 subtype-0 Mach-O object')
build_version = [struct.unpack_from('<2I', raw, at + 8) for cmd, at, _ in info['commands'] if cmd == 0x32]
_major, _, _minor = _target_minimum.partition('.')
_expected_deployment = (2, (int(_major) << 16) | (int(_minor or 0) << 8))
require(build_version == [_expected_deployment], f'Require iOS{_target_minimum} build target')
sym_at = next(at for cmd, at, _ in info['commands'] if cmd == 2)
at, count, strings, _ = struct.unpack_from('<4I', raw, sym_at + 8)
symbols = []
for i in range(count):
    ix, kind, _, _, address = struct.unpack_from('<IBBHQ', raw, at + i * 16)
    symbols.append((raw[strings + ix:raw.index(b'\0', strings + ix)].decode(), address, kind))
vtable = next(va for name, va, _ in symbols if name == '__ZTV18ShengPlatformPower')
relocations = {}
for segment in info['segments']:
    for section in segment['sections']:
        if section['va'] <= vtable < section['va'] + section['size']:
            at, count = struct.unpack_from('<2I', raw, section['command_offset'] + 56)
            for i in range(count):
                offset, bits = struct.unpack_from('<2I', raw, at + i * 8)
                if bits >> 27 & 1 and bits >> 28 == 0 and bits >> 25 & 3 == 3:
                    relocations[section['va'] + offset] = symbols[bits & 0xffffff][0]
entries = [relocations.get(vtable + 16 + i * 8) for i in range(340)]
require(all(entries) and vtable + 16 + 340 * 8 not in relocations, 'Exact 340-entry provider table')
reference = ROOT / 'build/xnu-prelink/native-owner-ufs-rootauth3-candidate.macho'
if not reference.exists():
    # Build products are pruned: a later candidate built from the same original kernelcache has the identical original
    # ApplePMGR class and inherited native IOPMGR slots; every slot/pointer check below still runs against it.
    later = sorted((ROOT / 'build/xnu-prelink').glob('native-owner-ufs-cpu-desktop-*-candidate.macho'), key=lambda f: f.stat().st_mtime)
    require(later, 'No reference candidate available')
    reference = later[-1]
candidate = reference.read_bytes()
meta = macho(candidate)
native_names = {n: va for va, names in exports(candidate, meta).items() for n in names}


def ptr(va):
    return struct.unpack_from('<Q', candidate, backed_offset(meta['segments'], va, 8, len(candidate)))[0]


bindings = {'__ZN9ApplePMGRC2EPK11OSMetaClass': 0xfffffff0049f003c,
            '__ZN9ApplePMGRD2Ev': 0xfffffff0049f019c,
            '__ZN9ApplePMGR10gMetaClassE': 0xfffffff006adf490}
for slot, name in enumerate(entries):
    if slot in (0, 1, 7) or 168 <= slot < 340 and slot not in (320, 321):
        require('18ShengPlatformPower' in name, f'Own guard/lifecycle required at slot {slot}')
    elif slot in (320, 321):
        require('9ApplePMGR' in name, 'Only actual original AON implementations inherited')
        bindings[name] = ptr(0xfffffff005ce26d8 + slot * 8)
    else:
        require(native_names.get(name) == ptr(native_names['__ZTV6IOPMGR'] + 16 + slot * 8),
                f'Native IOPMGR/IOService entry differs at {slot}')
undefined = {n for n, _, k in symbols if k == 1 and 'ApplePMGR' in n}
require(undefined == set(bindings), 'All and only audited original base imports')
bindings.update({'_sheng_original_pmgr_nub_create': 0xfffffff004a22568,
                 '_sheng_original_pmgr_nub_read': 0xfffffff004a24adc,
                 '_sheng_original_pmgr_nub_write': 0xfffffff004a230ec})
asm = OUT / 'original-bindings.S'
asm.write_text(''.join(f'.globl {name}\n.set {name}, {va:#x}\n' for name, va in bindings.items()))
# chenfeng adaptation 2026-12-05: define the platform sleep-hook pointer
# variable. ArmCpu.cpp declares it weak_import and assigns it at start
# (arm64_platform_sleep_hook = &armcpuPlatformSleep); in Apple XNU it is
# defined by the platform code, and here nothing defines it - this Linux
# ld64 port does not resolve the weak import to 0, so the link fails with
# only this symbol undefined (build 19). A zeroed pointer in __DATA is
# exactly the pre-assignment state; ArmCpu sets it before use. Defined
# here (platform-power archive) rather than in the UFS bindings, which is
# where the pass-1 stub lived - pass 2 must not emit it twice.
with asm.open('a') as f:
    f.write('.globl _arm64_platform_sleep_hook\n.section __DATA,__data\n.p2align 3\n'
            '_arm64_platform_sleep_hook:\n    .quad 0\n')
sdk = run(['xcrun', '--sdk', 'iphoneos', '--show-sdk-path'], text=True).strip()
# iOS 27 / arm64e: the assembly is arch-neutral (.set bindings + a zeroed
# pointer), but the object header's CPU subtype and deployment must match the
# arm64e archive it joins. The old hardcoded arm64-apple-ios17.0 was correct
# for the arm64 iPadOS build only. Derive from the kernel target env.
_asm_target = f"{os.environ.get('UNIXNU_XNU_ARCH', 'arm64e')}-apple-ios{os.environ.get('UNIXNU_IOS_VERSION', '27.0')}"
run(['xcrun', 'clang', '-target', _asm_target, '-isysroot', sdk, '-c', asm, '-o', OUT / 'original-bindings.o'])
late = OUT / 'ShengPlatformPower.late.o'


# llvm-objcopy on Linux refuses Mach-O, so the same transform runs here: drop
# the __mod_init_func entry (the patch calls the initializer explicitly) and
# make the initializer symbol external.
def late_registration(blob):
    data = bytearray(blob)
    magic, _, _, _, ncmds, _, _, _ = struct.unpack_from('<IiiIIIII', data, 0)
    require(magic == 0xfeedfacf, 'Require a 64-bit Mach-O object')
    offset = 32
    section = None
    symtab = None
    for _ in range(ncmds):
        cmd, size = struct.unpack_from('<II', data, offset)
        if cmd == 0x19:
            nsects = struct.unpack_from('<I', data, offset + 64)[0]
            sect = offset + 72
            for _ in range(nsects):
                sectname = bytes(data[sect:sect + 16]).split(b'\0')[0].decode()
                segname = bytes(data[sect + 16:sect + 32]).split(b'\0')[0].decode()
                if segname == '__DATA' and sectname == '__mod_init_func':
                    section = sect
                sect += 80
        elif cmd == 0x2:
            symtab = struct.unpack_from('<4I', data, offset + 8)
        offset += size
    require(section is not None, 'Require the __DATA,__mod_init_func section')
    struct.pack_into('<Q', data, section + 40, 0)   # size
    struct.pack_into('<I', data, section + 48, 0)   # offset
    struct.pack_into('<I', data, section + 52, 0)   # align
    struct.pack_into('<I', data, section + 56, 0)   # reloff
    struct.pack_into('<I', data, section + 60, 0)   # nreloc
    struct.pack_into('<I', data, section + 64, 0)   # flags
    if symtab:
        symoff, nsyms, stroff, _ = symtab
        for index in range(nsyms):
            at = symoff + index * 16
            name_at = stroff + struct.unpack_from('<I', data, at)[0]
            name = bytes(data[name_at:data.index(b'\0', name_at)]).decode(errors='replace')
            if name.startswith('__GLOBAL__sub_I_ShengPlatformPower'):
                struct.pack_into('<B', data, at + 4, (data[at + 4] | 0x01) & ~0x10)
    return bytes(data)


late.write_bytes(late_registration(raw))


def text_section(blob):
    section = next(s for seg in macho(blob)['segments'] for s in seg['sections'] if s['name'] == '__text')
    return blob[section['fileoff']:section['fileoff'] + section['size']]


require(text_section(raw) == text_section(late.read_bytes()), 'Late registration cannot change instructions')
archive = OUT / 'libShengPlatformPower.a'
archive.unlink(missing_ok=True)
run(['xcrun', 'ar', 'rcs', archive, late, OUT / 'original-bindings.o'])
report = {'source_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
          'archive_sha256': hashlib.sha256(archive.read_bytes()).hexdigest(),
          'bindings': {name: hex(va) for name, va in bindings.items()}, 'virtual_entries': 340,
          'mode': 'opt-in lifecycle/publication/refusal instrument; not a functional power backend',
          'runtime_qualified': False, 'original_executable_modified': False}
(OUT / 'build-report.json').write_text(json.dumps(report, indent=2) + '\n')
print(f'PASS: ordinary {os.environ.get("UNIXNU_XNU_ARCH", "arm64e")}/iOS{os.environ.get("UNIXNU_IOS_VERSION", "27.0")} build; exact native and original bindings; unimplemented power slots stop')
