#!/usr/bin/env python3
"""Derive the IOStorageFamily bindings and fold them into libShengUfs.a.

Run from the build tree with no arguments; board.toml lists it as an archive step.

Two jobs:

1. Audit. Locate IOBlockStorageDevice's dispatch table in the prelinked kernel.
   The upstream audit matches vtable slots against kext symbol *names*, which
   peridot cannot do: the original kernelcache strips them and our prelinked
   kernel exports none of them. Instead the table is found structurally - 162
   slots equal to __ZTV9IOService's entries at the same index, 14 overrides
   inside IOStorageFamily's __TEXT_EXEC extent, and 14 pure-virtual slots sharing
   one trap outside it - which is the same 190-slot shape the upstream audit
   reports. Exactly one candidate is accepted.

2. Bind. NativeUfsBlock imports IOBlockStorageDevice's vtable, constructor,
   destructor, metaclass and seven virtual methods. Each address is recovered
   from the audited table or from the kext text with a pattern check: the
   constructor must store the table and forward to IOService::IOService, the
   destructor must forward to the real IOService D2, the metaclass getter must
   have the adrp/add form. A wrong address here is written to during start().

peridot has no signed-volume policy and no boot-progress layer, so both are
stubbed: every read through the verified path is refused rather than accepted.
That is the safe direction, and the read-only probes (native-ufs-probe=2 and
=10) are what to run first.

Stub mode (no prelinked kernel yet) .set-stubs the method imports to a `ret`
but compiles a real IOBlockStorageDevice metaclass shim: the native-only
bring-up kernel boots the pass-1 image while prelink is blocked, and
OSMetaClass::postModLoad dereferences gMetaClass as data during early boot
(build2 data abort, BUILD-ATTEMPT.md §6.167).
"""
import hashlib
import json
import re
import struct
import subprocess
import sys
from pathlib import Path

TREE = Path.cwd()
sys.path.insert(0, str(TREE / "kits/XnuPrelink"))
import native_prelink as np  # noqa: E402

PRE_LINKED = TREE.parent / "kernel/kernel.macho"
# The decompressed original kernelcache lives in out/ipsw/<build>/kernelcache.decompressed
# under the UniXNU out root. Peridot's dev machine had that at /root/work/UniXNU/out/ipsw;
# on this VM the out root is derived from the build tree (TREE = <out>/<device>/<os>/<device>/tree),
# or from $UNIXNU_OUT. The legacy /root/work path is kept last as a fallback.
import os as _os
_candidates = []
if _os.environ.get("UNIXNU_OUT"):
    _candidates.append(Path(_os.environ["UNIXNU_OUT"]) / "ipsw")
if len(TREE.parents) >= 4:
    _candidates.append(TREE.parents[3] / "ipsw")
_candidates.append(Path("/root/work/UniXNU/out/ipsw"))
ORIGINAL = None
# Prefer the kernelcache for this tree's OS profile build (the tree path
# carries it: .../chenfeng/ios-27.0.1-24A446/chenfeng/tree). A workspace
# that also holds the legacy iPadOS extraction would otherwise sort
# 21H461 first and plan against the wrong original.
_profile_build = None
for _part in TREE.parts:
    _match = re.fullmatch(r"ios-[0-9.]+-([0-9A-Z]+)", _part)
    if _match:
        _profile_build = _match.group(1)
for _root in _candidates:
    if _profile_build and (_root / _profile_build / "kernelcache.decompressed").is_file():
        ORIGINAL = _root / _profile_build / "kernelcache.decompressed"
        break
    _hits = sorted(_root.glob("*/kernelcache.decompressed")) if _root.is_dir() else []
    if _hits:
        ORIGINAL = _hits[0]
        break
if ORIGINAL is None:
    raise SystemExit("no kernelcache.decompressed under out/ipsw")

ROOTS = """com.apple.AppleFSCompression.AppleFSCompressionTypeZlib
com.apple.driver.AppleARMPlatform
com.apple.driver.AppleARMWatchdogTimer
com.apple.driver.AppleAudioClockLibs
com.apple.driver.AppleEffaceableStorage
com.apple.driver.AppleIISController
com.apple.driver.AppleM2ScalerCSCDriver
com.apple.driver.AppleMobileFileIntegrity
com.apple.driver.ApplePMGR
com.apple.driver.IODARTFamily
com.apple.filesystems.apfs
com.apple.iokit.CoreAnalyticsFamily
com.apple.iokit.IOAVFamily
com.apple.iokit.IOAudio2Family
com.apple.iokit.IOCECFamily
com.apple.iokit.IOCryptoAcceleratorFamily
com.apple.iokit.IOGPUFamily
com.apple.iokit.IOHDCPFamily
com.apple.iokit.IOMobileGraphicsFamily
com.apple.iokit.IOReportFamily
com.apple.iokit.IOSlowAdaptiveClockingFamily
com.apple.iokit.IOStorageFamily
com.apple.iokit.IOSurface
com.apple.kec.Libm
com.apple.kec.corecrypto
com.apple.kext.AppleMatch
com.apple.kext.CoreTrust
com.apple.security.AppleImage4
com.apple.security.sandbox
com.apple.iokit.IOHIDFamily
com.apple.iokit.IOHIDEventDriver""".split("\n")

CFLAGS_EXTRA = ["-I", str(TREE / "build/storage-abi/include"),
                "-I", str(TREE / ".cache/xnu-work/osfmk"),
                "-Wall", "-Wextra", "-Werror", "-Wno-unused-parameter",
                "-Wno-deprecated-declarations", "-Wno-c99-designator",
                "-Wno-reorder-init-list", "-Wno-unnecessary-virtual-specifier",
                "-Wno-deprecated-enum-enum-conversion",
                "-Wno-missing-designated-field-initializers"]

OUT_DIR = TREE / "build/storage-abi"
OUT_DIR.mkdir(parents=True, exist_ok=True)


def compile_kernel_tu(source, obj_path, log_path):
    """Compile one TU with the kernel's own flags (from a compile record)."""
    record = json.loads((TREE / "build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/iokit/DEVELOPMENT/"
                                "IOPlatformExpert.cpo.json").read_text().strip().rstrip(","))
    command, index, arguments = [], 0, record["arguments"]
    while index < len(arguments):
        value = arguments[index]
        if value == record["file"]:
            command.append(str(source))
        elif value == "-o":
            command += ["-o", str(obj_path)]
            index += 1
        elif value in ("-MF", "-MJ"):
            index += 1
        elif value == "-Xclang" and arguments[index + 1].startswith("-W"):
            index += 1
        elif not value.startswith("-W") and value not in ("-MD", "-MP"):
            command.append(value)
        index += 1
    # iOS 27: the kernel's IOPlatformExpert.cpo.json record pins --target to
    # ios17 (the xnu build's base triple), but the OS profile passes
    # -miphoneos-version-min=27.0. CFLAGS_EXTRA below adds -Werror, so clang
    # would reject the override ("overriding '-mios-version-min=27.0' with
    # '--target=arm64e-apple-ios17.0.0'"). Rewrite every --target ios version
    # to the profile's deployment target (the OS profile is authoritative).
    # Same fix as chenfeng/scripts/build-arm-driver.py (build-16).
    _target_minimum = _os.environ.get('UNIXNU_IOS_VERSION') or next(
        (argument.split('=', 1)[1] for argument in command
         if argument.startswith('-miphoneos-version-min=')), '17.0')
    command = [re.sub(r'^(--target=[^-]+-apple-ios)[0-9.]+$', r'\g<1>' + _target_minimum, arg)
               for arg in command]
    command += CFLAGS_EXTRA
    result = subprocess.run(command, cwd=record["directory"], capture_output=True, text=True)
    log_path.write_text(result.stdout + result.stderr)
    if result.returncode:
        raise SystemExit((result.stdout + result.stderr)[-3000:])
    return obj_path.read_bytes()


def reference_methods():
    """Compile the public class and read its dispatch order from the object."""
    source = TREE / "refer/IOStorageFamily/IOBlockStorageDevice.cpp"
    obj_path = OUT_DIR / "IOBlockStorageDevice-reference.o"
    obj = compile_kernel_tu(source, obj_path, OUT_DIR / "reference-compile.log")
    image = np.macho(obj)
    offset = next(at for cmd, at, size in image["commands"] if cmd == 2)
    symoff, count, stroff, _ = struct.unpack_from("<4I", obj, offset + 8)
    symbols = []
    for i in range(count):
        ix, kind, _, _, value = struct.unpack_from("<IBBHQ", obj, symoff + i * 16)
        symbols.append((obj[stroff + ix:obj.index(b"\0", stroff + ix)].decode(), value, kind))
    vtable = next(v for name, v, kind in symbols if name == "__ZTV20IOBlockStorageDevice")
    end = min(v for name, v, kind in symbols if not kind & 0xE0 and kind & 0xE == 0xE and v > vtable)
    relocations = {}
    for segment in image["segments"]:
        for section in segment["sections"]:
            if section["va"] <= vtable < section["va"] + section["size"]:
                ro, rc = struct.unpack_from("<II", obj, section["command_offset"] + 56)
                for i in range(rc):
                    address, word = struct.unpack_from("<II", obj, ro + i * 8)
                    # arm64e signs vtable pointers with PAC, so the entries are
                    # ARM64_RELOC_AUTHENTICATED_POINTER (type 11), not UNSIGNED
                    # (type 0) as on plain arm64. Both carry the target method
                    # symbol in the low 24 bits; accept either. (build-22: the
                    # reference object compiled for arm64e emits type-11
                    # relocations; the type-0-only filter found 0 methods and
                    # archive-11 failed with "reference dispatch shape
                    # changed: 0 slots".)
                    if word >> 27 & 1 and (word >> 28) in (0, 11) and word >> 25 & 3 == 3:
                        relocations[section["va"] + address] = symbols[word & 0xFFFFFF][0]
    methods = []
    for at in range(vtable + 16, end, 8):
        if at not in relocations:
            break
        methods.append(relocations[at])
    return obj, methods


def undefined_ioblock_names():
    """Undefined IOBlockStorageDevice imports of the ShengUfs object (linker input)."""
    object_path = TREE / "build/sheng-ufs/NativeUfs.o"
    if not object_path.is_file():
        # UniXNU names the object after the catalog id, which became ShengUfs.
        object_path = TREE / "build/sheng-ufs/ShengUfs.o"
    obj_bytes = object_path.read_bytes()
    image = np.macho(obj_bytes)
    symtab = next(at for cmd, at, size in image["commands"] if cmd == 2)
    symoff, count, stroff, _ = struct.unpack_from("<4I", obj_bytes, symtab + 8)
    undefined = []
    for i in range(count):
        ix, kind, _, _, value = struct.unpack_from("<IBBHQ", obj_bytes, symoff + i * 16)
        name = obj_bytes[stroff + ix:obj_bytes.index(b"\0", stroff + ix)].decode()
        if kind == 1 and "IOBlockStorageDevice" in name:
            undefined.append(name)
    return object_path, undefined


def object_symbols(obj_bytes):
    """(defined, undefined) external symbol names of a Mach-O object."""
    image = np.macho(obj_bytes)
    symtab = next(at for cmd, at, size in image["commands"] if cmd == 2)
    symoff, count, stroff, _ = struct.unpack_from("<4I", obj_bytes, symtab + 8)
    defined, undefined = set(), set()
    for i in range(count):
        ix, kind, _, _, _ = struct.unpack_from("<IBBHQ", obj_bytes, symoff + i * 16)
        name = obj_bytes[stroff + ix:obj_bytes.index(b"\0", stroff + ix)].decode()
        if kind == 1:
            undefined.add(name)
        elif kind & 0xE == 0xE:
            defined.add(name)
    return defined, undefined


def prelinked_kernel_present():
    """True only when kernel.macho is a prelinked collection.

    The native-only bring-up kernel is also staged at kernel.macho (the
    --skip-prelink flow), but it carries empty __PRELINK_* segments and no
    original IOStorageFamily to audit bindings against. Treating its mere
    presence as "prelinked" would send the next build down the audit path
    against a kernel with no dispatch table to find.
    """
    if not PRE_LINKED.is_file():
        return False
    image = np.macho(PRE_LINKED.read_bytes())
    return any(segment["name"] in ("__PRELINK_TEXT", "__PRELINK_INFO")
               and segment["filesize"] > 0
               for segment in image["segments"])


# Stub-mode metaclass shim. The .set stubs below satisfy the linker, but
# IOBlockStorageDevice::gMetaClass is a data object the kernel dereferences
# during early boot: NativeUfsBlock's metaclass constructor records it as
# superClassLink, and OSMetaClass::postModLoad walks that chain
# (ldr x24, [x24, #0x10]) before root mount. Pointing gMetaClass at
# _boot_progress_poll (a `ret` in __text) makes the walk read instruction
# bytes as the next link and fault (build2, 2026-12-11: kernel data abort
# in postModLoad, far = the pacibsp/ret bytes after the stub). The pass-1
# kernel was designed never to boot; the iPhone 13 native-only bring-up
# boots it because prelink is blocked, so stub mode must be boot-safe.
# Compiling the standard metaclass definition gives a real, registered
# IOBlockStorageDevice metaclass with the correct name and IOService
# superclass; the class itself stays non-functional (ctor/dtor/methods
# remain ret stubs, alloc() returns NULL), exactly as stub mode intends.
# Real-bindings mode never emits this shim: there the original class in
# the prelinked collection provides the metaclass.
METACLASS_SHIM_SOURCE = """\
// Generated by build-ufs-bindings.py (stub bindings only). See the
// METACLASS_SHIM_SOURCE comment there: a real IOBlockStorageDevice
// metaclass so OSMetaClass::postModLoad can walk NativeUfsBlock's
// superclass chain in the native-only bring-up kernel. The class itself
// remains stubbed; do not add method definitions here.
#include <IOKit/storage/IOBlockStorageDevice.h>
OSDefineMetaClassAndAbstractStructors(IOBlockStorageDevice, IOService)
"""


def compile_metaclass_shim():
    """Compile the stub-mode IOBlockStorageDevice metaclass shim.

    Returns (object_path, defined, undefined) symbol name sets.
    """
    source = OUT_DIR / "ioblock-metaclass-shim.cpp"
    source.write_text(METACLASS_SHIM_SOURCE)
    obj_path = OUT_DIR / "ioblock-metaclass-shim.o"
    obj = compile_kernel_tu(source, obj_path, OUT_DIR / "metaclass-shim-compile.log")
    defined, undefined = object_symbols(obj)
    if "__ZN20IOBlockStorageDevice10gMetaClassE" not in defined:
        raise SystemExit("metaclass shim did not define IOBlockStorageDevice::gMetaClass")
    return obj_path, defined, undefined


def assemble_and_archive(bindings, extra_lines="", extra_objects=()):
    """Write libShengUfs.S from .set bindings + the static tail, assemble, re-archive."""
    assembly = TREE / "build/sheng-ufs/libShengUfs.S"
    # Bindings values are absolute addresses (int) in the audited path, or a
    # symbol name (str) in the stub path — .set to a symbol resolves at link
    # time to that symbol's address in the linked kernel.
    lines = []
    # BUILD-ATTEMPT.md 6.219: ShengUfs.o references the
    # IOBlockStorageDevice C2/D2 with BRANCH26 relocations (5 + 3
    # sites; every other binding is an authenticated vtable pointer
    # or GOT data, which keeps its collection value). A plain .set
    # absolute symbol makes ld emit a raw relative branch from the
    # native link address, and XnuPrelink moves native text without
    # fixing that displacement -- the identical defect that made
    # NativeAES::MetaClass::alloc branch to unmapped space in
    # build50. Direct-branch originals must be reached through a
    # native BTI c; B stub plus an N_ABS <stub>.original symbol at
    # the collection target, which XnuPrelink's
    # relocate_original_stubs retargets after native placement.
    # Stub mode (str values) is native-only and keeps the .set form.
    direct_branch_originals = {
        "__ZN20IOBlockStorageDeviceC2EPK11OSMetaClass",
        "__ZN20IOBlockStorageDeviceD2Ev",
    }
    # The stubs go in a separate object from the .original .set
    # targets: in one file the assembler resolves the branch itself
    # and rejects the out-of-range PC-relative absolute fixup; the
    # linker must resolve it so XnuPrelink can retarget it.
    stub_lines = [".section __TEXT,__text\n.p2align 2\n"]
    for name, value in sorted(bindings.items()):
        if name in direct_branch_originals and isinstance(value, int):
            stub_lines.append(
                f".globl {name}\n{name}:\n    bti c\n    b {name}.original\n"
            )
            lines.append(f".globl {name}.original\n.set {name}.original, {value:#x}\n")
            continue
        if name in direct_branch_originals and isinstance(value, str):
            # Native-symbol target (the unresolved D2 binds
            # _unixnu_fileset_unmapped): stub-branch to it. A .set
            # alias to a symbol defined in another object does not
            # resolve as an alias in Mach-O -- ld allocated the D2
            # name in native text padding instead (build51 first
            # attempt, branch to zero words).
            stub_lines.append(
                f".globl {name}\n{name}:\n    bti c\n    b {value}\n"
            )
            continue
        target = value if isinstance(value, str) else f"{value:#x}"
        lines.append(f".globl {name}\n.set {name}, {target}\n")
    # VerifiedRoot is a signed-volume policy kit and peridot has no signed
    # volume, so every entry point refuses: vr_open and vr_verify_block return
    # -1, the crypto table is zeroed and no policy is published. The verified
    # read path therefore fails closed; the plain transport is unaffected, and
    # the read-only probes are what to run first.
    lines.append(
        ".globl _boot_progress_poll\n.section __TEXT,__text\n.p2align 2\n_boot_progress_poll:\n    ret\n"
    )
    # Refusals for the verified read path: this board publishes no signed volume, so
    # vr_open/vr_verify_block fail and the crypto table stays zero. They were linked
    # from kits/VerifiedRoot before; the board no longer selects that kit.
    lines.append(
        ".globl _vr_open\n_vr_open:\n    mov w0, #-1\n    ret\n"
        ".globl _vr_verify_block\n_vr_verify_block:\n    mov w0, #-1\n    ret\n"
        ".globl _vr_xnu_crypto\n.section __DATA,__data\n.p2align 3\n_vr_xnu_crypto:\n    .space 512\n"
    )
    if extra_lines:
        lines.append(extra_lines)
    owner = TREE / "drivers/ShengUfs/OwnerRootPolicies.s"
    if owner.exists():
        lines.append(owner.read_text())
    assembly.write_text("".join(lines))
    object_path, _ = undefined_ioblock_names()
    bindings_object = TREE / "build/sheng-ufs/original-bindings.o"
    # iOS 27 / arm64e: the assembly is arch-neutral (.set bindings + ret
    # stubs), but the object header's CPU subtype and deployment must match
    # the arm64e archive it joins. The old hardcoded arm64-apple-ios17.0 was
    # correct for the arm64 iPadOS build only. Derive from the kernel target
    # env (UNIXNU_XNU_ARCH / UNIXNU_IOS_VERSION), defaulting to arm64e/27.0.
    _asm_target = f"{_os.environ.get('UNIXNU_XNU_ARCH', 'arm64e')}-apple-ios{_os.environ.get('UNIXNU_IOS_VERSION', '27.0')}"
    subprocess.run(["clang", "-target", _asm_target, "-c", str(assembly), "-o", str(bindings_object)], check=True)
    stubs_object = TREE / "build/sheng-ufs/original-stubs.o"
    stub_objects = []
    if len(stub_lines) > 1:
        stubs_assembly = TREE / "build/sheng-ufs/libShengUfs-stubs.S"
        stubs_assembly.write_text("".join(stub_lines))
        subprocess.run(["clang", "-target", _asm_target, "-c", str(stubs_assembly),
                        "-o", str(stubs_object)], check=True)
        stub_objects = [str(stubs_object)]
    else:
        stubs_object.unlink(missing_ok=True)
    archive = TREE / "build/sheng-ufs/libShengUfs.a"
    archive.unlink(missing_ok=True)
    extras = [str(other) for other in archive.parent.glob("*.o")
           if other.name not in (object_path.name, bindings_object.name, stubs_object.name)]
    subprocess.run(["llvm-ar", "rcs", str(archive), str(object_path), str(bindings_object)]
                   + stub_objects + extras + [str(obj) for obj in extra_objects], check=True)
    print(f"bound {len(bindings)} imports into {archive}")


def main():
    # STUB MODE (pass-1 bootstrap only): on a fresh tree there is no prelinked
    # kernel yet — kernel.macho is produced by the prelink step, which runs
    # AFTER this archive in the same build, and the link that feeds prelink
    # needs this archive's symbols. So when PRE_LINKED is absent, emit
    # .set stubs for the IOBlockStorageDevice imports (linker satisfaction
    # only) plus the real static tail, and let the link+prelink run. The
    # stubs point at _boot_progress_poll (a `ret` in the same assembly):
    # they must NOT be 0 — the native code calls the ctor/dtor/methods with
    # a direct BL, which only reaches +/-128 MiB, and 0x0 is ~68 GiB away
    # (build 17 failed exactly on that: BL out of range to 0x00000000).
    # The audit below never reads these stub values: it reads the
    # IOStorageFamily kext extent and the IOService vtable out of the
    # prelinked kernel, both of which come from the original kernelcache /
    # native XNU, not from these stubs. The next build (pass 2) finds the
    # prelinked kernel.macho and re-derives the real bindings. The pass-1
    # kernel was designed never to be booted — it is an intermediate whose
    # only job is to produce a prelinked kernel for the audit — but the
    # iPhone 13 native-only bring-up boots it while prelink is blocked, so
    # stub mode must be boot-safe: IOBlockStorageDevice::gMetaClass is a
    # data object OSMetaClass::postModLoad dereferences during early boot,
    # and the _boot_progress_poll stub faulted there (build2 data abort).
    # Stub mode therefore compiles a real metaclass shim
    # (compile_metaclass_shim) and .set-stubs only the remaining imports.
    # _arm64_platform_sleep_hook is likewise stubbed here (a zeroed pointer
    # ArmCpu sets at start); in pass 2 the real PMGR archive defines it and
    # this stub must NOT be emitted.
    if not prelinked_kernel_present():
        _, undefined = undefined_ioblock_names()
        shim_object, shim_defined, shim_undefined = compile_metaclass_shim()
        # The shim defines gMetaClass/vtable/ctor/dtor for real; every other
        # IOBlockStorageDevice import (NativeUfs's, plus the virtual methods
        # the shim's vtable references) stays a ret stub.
        stub_names = sorted((set(undefined) |
                             {name for name in shim_undefined
                              if "IOBlockStorageDevice" in name}) - shim_defined)
        bindings = {name: "_boot_progress_poll" for name in stub_names}
        print(f"STUB bindings (pass-1 bootstrap): {len(bindings)} IOBlockStorageDevice imports set to "
              "_boot_progress_poll, metaclass shim compiled; no prelinked kernel.macho yet, "
              "real bindings are derived in the next build")
        (OUT_DIR / "interface-bindings.json").write_text(json.dumps({
            "source": "peridot: scripts/build-ufs-bindings.py (STUB pass-1 bootstrap)",
            "stub": True,
            "stub_note": "IOBlockStorageDevice method imports are .set to _boot_progress_poll (a ret) "
                         "for linker satisfaction; gMetaClass/vtable/ctor/dtor come from the compiled "
                         "metaclass shim (OSDefineMetaClassAndAbstractStructors) so the native-only "
                         "bring-up kernel survives OSMetaClass::postModLoad. Re-run the build once a "
                         "prelinked kernel.macho exists to derive the audited bindings.",
            "bindings": {name: "_boot_progress_poll" for name in stub_names},
            "metaclass_shim": str(shim_object),
        }, indent=2) + "\n")
        assemble_and_archive(bindings,
            ".globl _arm64_platform_sleep_hook\n.section __DATA,__data\n.p2align 3\n"
            "_arm64_platform_sleep_hook:\n    .quad 0\n"
            # Fresh-workspace fix (2026-12-10): archive-12 (build-sheng-platform-power.py)
            # runs in the SAME build and defines _arm64_platform_sleep_hook for real
            # whenever CONFIG_XNU_SHENG_PMGR=y. Emitting the stub here too makes the
            # kernel link fail with a duplicate symbol. Only stub it when PMGR is
            # not selected (then nothing else defines it and the pass-1 link needs it).
            if _os.environ.get("XNU_SHENG_PMGR") != "1" else "",
            extra_objects=[shim_object])
        return

    obj, methods = reference_methods()
    if len(methods) != 190 or methods.count("___cxa_pure_virtual") != 14:
        raise SystemExit(f"reference dispatch shape changed: {len(methods)} slots")

    prelinked_bytes = PRE_LINKED.read_bytes()
    prelinked = np.macho(prelinked_bytes)
    exports = np.exports(prelinked_bytes, prelinked)
    by_name = {name: va for va, names in exports.items() for name in names}
    parent_vtable = by_name["__ZTV9IOService"]

    def read(data_image, data, va, length):
        at = np.backed_offset(data_image["segments"], va, length, len(data))
        return data[at:at + length]

    # iOS 27 / MH_FILESET (§6.174, §6.176): vtable slots and GOT entries
    # in the prelinked collection are format-8 chained-fixup words, not
    # raw VAs -- auth bit 63, diversity bits 32..47, target offset in the
    # low 30 bits from the collection __TEXT base (fileset_emit.decode).
    # Decode before comparing or binding; a raw word bound via .set would
    # send NativeUfs to a nonsense address. Plain-arm64 legacy images
    # carry raw VAs (bit 63 set in every kernel VA, but the low 30 bits
    # are not an offset), so only decode for MH_FILESET (kind 12).
    _chain_base = prelinked["segments"][0]["va"]

    def decode_pointer(value):
        if prelinked["kind"] == 12 and value >> 63:
            return _chain_base + (value & 0x3FFFFFFF)
        return value

    parent_slots = [decode_pointer(value) for value in struct.unpack_from(
        "<190Q", read(prelinked, prelinked_bytes, parent_vtable + 16, 190 * 8))]
    original_bytes = ORIGINAL.read_bytes()
    if prelinked["kind"] == 12:
        # Fileset: IOStorageFamily's extents are its LC_FILESET_ENTRY
        # sub-image segments, already at their collection VAs. The legacy
        # np.plan() path below only understands MH_EXECUTE originals
        # (iPadOS) and raises on a fileset kernelcache.
        extents = []
        for command, offset, _length in prelinked["commands"]:
            if command != 0x80000035:  # LC_FILESET_ENTRY
                continue
            _vmaddr, fileoff, entry_id, _reserved = struct.unpack_from(
                "<QQQI", prelinked_bytes, offset + 8)
            name_at = offset + (entry_id & 0xFFFFFFFF)
            name = prelinked_bytes[name_at:prelinked_bytes.index(b"\0", name_at)].decode()
            if name != "com.apple.iokit.IOStorageFamily":
                continue
            module = np.macho(prelinked_bytes, fileoff)
            extents = [{"module": name, "segment": segment["name"],
                        "va": segment["va"], "size": segment["filesize"]}
                       for segment in module["segments"] if segment["filesize"]]
        if not extents:
            raise SystemExit("no IOStorageFamily fileset entry in prelinked kernel")
    else:
        # Native kernel for the prelink plan. Preferred is the link output
        # the prelink step itself uses
        # (mach.development.bcm2837.unstripped.noctf), but a failed link
        # deletes it (build 19) while the archives of the next build still
        # need a native kernel to plan against. Fall back to the final
        # linked kernel of the last successful link
        # (mach.development.bcm2837). The plan extents (the only part this
        # audit uses) come from the original kernelcache + slide and do
        # not depend on the native kernel; the native input only feeds the
        # collision check and the plan kernel bindings, which this audit
        # does not consume. A stale native kernel therefore cannot
        # silently change the audited table -- the table is found in the
        # prelinked kernel and shape-checked below.
        _native_dir = TREE / "build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837"
        _native_hits = sorted(_native_dir.glob("mach.development.bcm2837.unstripped*"))
        if not _native_hits:
            _native_hits = sorted(_native_dir.glob("mach.development.bcm2837"))
        if not _native_hits:
            raise SystemExit("no linked native kernel found under build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837")
        native_path = _native_hits[0]
        plan = np.plan(native_path.read_bytes(), original_bytes, ROOTS, -0x1000000)
        extents = [e for e in plan["extents"] if e["module"] == "com.apple.iokit.IOStorageFamily"]
    const = next(e for e in extents if e["segment"] == "__DATA_CONST")
    text = next(e for e in extents if e["segment"] == "__TEXT_EXEC")
    blob = read(prelinked, prelinked_bytes, const["va"], const["size"])
    text_lo, text_hi = text["va"], text["va"] + text["size"]
    # Shape: iPadOS was 162 parent / 14 overrides / 14 pure-virtual traps.
    # iOS 27 fileset is 161 parent / 14 overrides / 14 traps + 1 stub: slot 86 (IOService::start) no longer
    # matches the parent because the fileset matcher left it unresolved
    # and emit bound it to _unixnu_fileset_unmapped (one of the 808
    # --allow-missing stubs). Accept exactly those two shapes, with the
    # extra non-text override required to be that named stub.
    _unmapped = by_name.get("_unixnu_fileset_unmapped")
    found = []
    for at in range(0, len(blob) - 192 * 8 + 1, 8):
        if blob[at:at + 16] != bytes(16):
            continue
        pointers = [decode_pointer(value) for value in
                    struct.unpack_from("<190Q", blob, at + 16)]
        matched = sum(pointers[i] == parent_slots[i] for i in range(190))
        rest = [p for i, p in enumerate(pointers) if pointers[i] != parent_slots[i]]
        overrides = [p for p in rest if text_lo <= p < text_hi]
        traps = [p for p in rest if not text_lo <= p < text_hi]
        legacy = matched == 162 and len(overrides) == 14 and len(traps) == 14 \
            and len(set(traps)) == 1
        fileset = matched == 161 and len(overrides) == 14 and len(traps) == 15 \
            and len(set(traps) - {_unmapped}) == 1 and _unmapped in traps
        if legacy or fileset:
            found.append((const["va"] + at, pointers, matched, len(overrides)))
    if len(found) != 1:
        raise SystemExit(f"expected one dispatch table, found {len(found)}")
    prefix, pointers, matched, override_count = found[0]
    table = prefix + 16
    print(f"dispatch table {table:#x}: {matched} parent slots, "
          f"{override_count} overrides, 14 traps")

    audit = {
        "source": "peridot: scripts/build-ufs-bindings.py (structural derivation)",
        "method": "parent-slot matching against __ZTV9IOService; the upstream name-matching candidate does not exist on this board",
        "reference_object_sha256": hashlib.sha256(obj).hexdigest(),
        "reference_object_executed_or_linked": False,
        "prelinked_kernel_sha256": hashlib.sha256(prelinked_bytes).hexdigest(),
        "original_cache_sha256": hashlib.sha256(original_bytes).hexdigest(),
        "parent_vtable": hex(parent_vtable),
        "method_slots": 190,
        "pure_virtual_slots": 14,
        "kernel_bindings": matched,
        "vtable": hex(prefix),
        "storage_extents": {e["segment"]: {"va": hex(e["va"]), "size": hex(e["size"])} for e in extents},
        "upstream_qualifications_not_performed": [
            "name-matched vtable discovery against a qualified sheng prelink candidate",
            "live GDB observation of the metaclass and instance sizes",
            "macOS SDK platform header pin",
        ],
        "methods": [dict(slot=i, reference_name=name, candidate_target=hex(pointers[i]))
                    for i, name in enumerate(methods)],
        "disk_read_tested": False,
        "transport_implemented": False,
        "hardware_tested": False,
    }
    (OUT_DIR / "interface-bindings.json").write_text(json.dumps(audit, indent=2) + "\n")

    def readp(va, length):
        return read(prelinked, prelinked_bytes, va, length)

    def relative_branch(address, instruction):
        immediate = instruction & 0x3FFFFFF
        if immediate & 0x2000000:
            immediate -= 0x4000000
        return address + immediate * 4

    def thunk_names(address):
        # Legacy plain-arm64 thunk: adrp x16; ldr x16,[x16,#slot]; br x16.
        # arm64e fileset thunk: adrp x17; add x17,x17,#slot; ldr x16,[x17];
        # braa x16,x17 (0xD71F0A11). The GOT slot holds a chained-fixup
        # word in the fileset, decoded like the vtable slots. A thunk
        # whose target the fileset matcher left unresolved names
        # _unixnu_fileset_unmapped instead of the real symbol.
        words = struct.unpack("<4I", readp(address, 16))
        a = words[0]
        if a & 0x9F00001F not in (0x90000010, 0x90000000, 0x90000011):
            return []
        immediate = ((a >> 5 & 0x7FFFF) << 2) | (a >> 29 & 3)
        if immediate & 0x100000:
            immediate -= 0x200000
        slot = (address & ~4095) + immediate * 4096
        for word in words[1:]:
            if word & 0xFFC003FF in (0x91000210, 0x91000000, 0x91000231):
                slot += word >> 10 & 4095  # add x16/x17, x16/x17, #imm
            elif word & 0xFFC003FF in (0xF9400210, 0xF9400010, 0xF9400230):
                slot += (word >> 10 & 4095) * 8  # ldr x16, [x16/x17, #imm]
                break
            else:
                return []
        return exports.get(decode_pointer(struct.unpack("<Q", readp(slot, 8))[0]), [])

    def forwards_to(address, name):
        """Thunk at address forwards to name, or to the unmapped stub."""
        names = thunk_names(address)
        return name in names, "_unixnu_fileset_unmapped" in names

    # Destructor: legacy layout has D2 as a branch at D1-4. On iOS 27 the
    # D1/D0 vtable slots point at trap stubs at the end of IOStorageFamily
    # __TEXT_EXEC (unresolved in the fileset), and the real D2 is the
    # bti; b <thunk> immediately before the constructor (found below).
    # Resolve the constructor first, then the destructor relative to it.
    constructors = []
    for address in range(text_lo, text_hi - 32, 4):
        words = list(struct.unpack("<13I", readp(address, 52)))
        # Legacy: stp x29,x30; mov x29,sp; bl fwd; adrp x8; add x8; str x8,[x0]; ldp; ret
        if (words[:2] == [0xA9BF7BFD, 0x910003FD] and words[2] & 0xFC000000 == 0x94000000 and
                words[3] & 0x9F00001F == 0x90000008 and words[4] & 0xFFC003FF == 0x91000108 and
                words[5:8] == [0xF9000008, 0xA8C17BFD, 0xD65F03C0]):
            immediate = ((words[3] >> 5 & 0x7FFFF) << 2) | (words[3] >> 29 & 3)
            if immediate & 0x100000:
                immediate -= 0x200000
            stored = ((address + 12) & ~4095) + immediate * 4096 + (words[4] >> 10 & 4095)
            if stored == table:
                constructors.append((address, relative_branch(address + 8, words[2])))
            continue
        # arm64e: pacibsp; stp; mov; bl fwd; adrp x16; add x16,#off;
        # add x16,x16,#16; mov x17,x0; movk x17,#diversity; pacia x16,x17;
        # str x16,[x0]; ldp; retab. The stored value is the signed table
        # pointer (prefix+16), so adrp/add must form the prefix.
        if (words[0] == 0xD503237F and words[1:3] == [0xA9BF7BFD, 0x910003FD] and
                words[3] & 0xFC000000 == 0x94000000 and
                words[4] & 0x9F00001F == 0x90000010 and
                words[5] & 0xFFC003FF == 0x91000210 and
                words[6:] == [0x91004210, 0xAA0003F1, words[8], 0xDAC10A30,
                              0xF9000010, 0xA8C17BFD, 0xD65F0FFF] and
                words[8] & 0xFF80001F == 0xF2800011):
            immediate = ((words[4] >> 5 & 0x7FFFF) << 2) | (words[4] >> 29 & 3)
            if immediate & 0x100000:
                immediate -= 0x200000
            stored = ((address + 16) & ~4095) + immediate * 4096 + (words[5] >> 10 & 4095)
            if stored == prefix:
                constructors.append((address, relative_branch(address + 12, words[3])))
    if len(constructors) != 1:
        raise SystemExit(f"expected one constructor, found {len(constructors)}")
    constructor, forward = constructors[0]
    # iOS 27: IOService::IOService(const OSMetaClass *) is trivial and
    # inlined into the subclass constructor, so the remaining forward is
    # to OSObject::OSObject() directly (verified in the 24A446
    # kernelcache: IOBlockStorageDevice ctor -> 0xfffffff00a908858, which
    # stores the OSObject vtable; section 6.182). Accept either.
    ctor_ok, ctor_unmapped = forwards_to(forward, "__ZN9IOServiceC2EPK11OSMetaClass")
    if not ctor_ok:
        ctor_ok, _ = forwards_to(forward, "__ZN8OSObjectC2Ev")
    if not ctor_ok:
        # Build33: matcher now pairs the thunk with the no-arg
        # IOService::IOService() native symbol; equally valid forward.
        ctor_ok, _ = forwards_to(forward, "__ZN9IOServiceC2Ev")
    if not (ctor_ok or ctor_unmapped):
        raise SystemExit("the protected constructor does not forward to IOService::IOService " f"(thunk {forward:#x} -> {thunk_names(forward)})")
    if ctor_unmapped:
        print("warning: constructor forwards to _unixnu_fileset_unmapped "
              "(IOService C2 unresolved in fileset matching)")
    # Destructor candidates: legacy branch at D1-4, or bti; b <thunk>
    # immediately before the constructor (iOS 27).
    destructor = None
    for candidate in (pointers[0] - 4, constructor - 12):
        words = struct.unpack("<2I", readp(candidate, 8))
        branch_at, word = (candidate, words[0]) if words[0] & 0xFC000000 == 0x14000000 \
            else (candidate + 4, words[1])
        if word & 0xFC000000 != 0x14000000:
            continue
        dtor_ok, dtor_unmapped = forwards_to(
            relative_branch(branch_at, word), "__ZN9IOServiceD2Ev")
        if not dtor_ok:
            # Same inlining as the constructor (section 6.182).
            dtor_ok, _ = forwards_to(
                relative_branch(branch_at, word), "__ZN8OSObjectD2Ev")
        if not dtor_ok and not dtor_unmapped:
            # Section 6.182: the ctor-12 candidate forwards to
            # OSMetaClass::~OSMetaClass -- it is
            # IOBlockStorageDevice::MetaClass::~MetaClass, not the device
            # destructor (whose vtable D1/D0 slots are unresolved traps).
            # Binding it as the device D2 would destroy the metaclass on
            # device teardown. Bind the D2 import to the unmapped stub
            # instead: fail-closed and named if ever called.
            meta_ok, _ = forwards_to(
                relative_branch(branch_at, word), "__ZN11OSMetaClassD2Ev")
            if meta_ok:
                print(f"warning: dtor candidate {candidate:#x} is the "
                      "MetaClass destructor; device D2 unresolved, binding "
                      "_unixnu_fileset_unmapped")
                # 6.219: bind by symbol name, not by the previous
                # build's address of the native stub. The D2 import is
                # reached by direct BRANCH26 from native text, so a
                # stale absolute address lands in unmapped space after
                # XnuPrelink moves native text; assemble_and_archive
                # stub-branches to the native symbol, which moves
                # with native text.
                destructor = "_unixnu_fileset_unmapped"
                break
        if dtor_ok or dtor_unmapped:
            destructor = candidate
            if dtor_unmapped:
                print("warning: destructor forwards to _unixnu_fileset_unmapped "
                      "(IOService D2 unresolved in fileset matching)")
            break
    if destructor is None:
        raise SystemExit("the base destructor does not forward to IOService D2 " f"(ctor {constructor:#x})")
    function = pointers[7]
    words = struct.unpack("<4I", readp(function, 16))
    if words[0] == 0xD503245F:  # bti landing pad before the getter body
        function += 4
        words = words[1:]
    a, add, ret = words[:3]
    if a & 0x9F00001F != 0x90000000 or add & 0xFFC003FF != 0x91000000 or ret != 0xD65F03C0:
        raise SystemExit("the metaclass getter has an unexpected shape")
    immediate = ((a >> 5 & 0x7FFFF) << 2) | (a >> 29 & 3)
    if immediate & 0x100000:
        immediate -= 0x200000
    metaclass = (function & ~4095) + immediate * 4096 + (add >> 10 & 4095)
    dtor_text = f"{destructor:#x}" if isinstance(destructor, int) else destructor
    print(f"ctor {constructor:#x}  dtor {dtor_text}  meta {metaclass:#x}")

    _, undefined = undefined_ioblock_names()
    known = {row["reference_name"]: int(row["candidate_target"], 16) for row in audit["methods"]}
    special = {"__ZTV20IOBlockStorageDevice": table,
               "__ZN20IOBlockStorageDeviceC2EPK11OSMetaClass": constructor,
               "__ZN20IOBlockStorageDeviceD2Ev": destructor,
               "__ZN20IOBlockStorageDevice10gMetaClassE": metaclass}
    bindings = {}
    for name in undefined:
        if name in special:
            bindings[name] = special[name]
        elif name in known:
            bindings[name] = known[name]
        else:
            raise SystemExit(f"no qualified original for {name}")
    # Pass-1 candidate generation (setup.sh §10d) builds the kernel with
    # CONFIG_XNU_SHENG_PMGR=n, so the PMGR archive — the normal definer of
    # _arm64_platform_sleep_hook — is absent, yet a prelinked kernel.macho
    # already exists (a previous build), so this is the REAL path, not the
    # stub path. Without the stub here the pass-1 link fails on the one
    # undefined symbol. Emit it whenever PMGR is not selected, in both
    # paths; when PMGR is selected the PMGR archive defines it and this
    # must stay empty (duplicate symbol, §6.128).
    assemble_and_archive(bindings,
        ".globl _arm64_platform_sleep_hook\n.section __DATA,__data\n.p2align 3\n"
        "_arm64_platform_sleep_hook:\n    .quad 0\n"
        if _os.environ.get("XNU_SHENG_PMGR") != "1" else "")


main()
