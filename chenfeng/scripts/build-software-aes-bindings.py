#!/usr/bin/env python3
"""chenfeng override: bind NativeAES to the iOS 27 closure addresses.

The framework script binds with recorded addresses from a different
kernelcache layout (native-defaults candidate, gMetaClass
0xfffffff006ae52d0, MD performAES 0xfffffff004a80c98); force-loading
that archive in the chenfeng iOS 27.0.1 (24A446) closure would bind
the subclass vtable to wrong addresses. The device-recorded bindings
in scripts/data/native-aes-original-bindings.S are measured from the
build47 kernel.macho / original 24A446 kernelcache (IOCryptoAccelerator
Family at its original VAs, byte-identical bodies; BUILD-ATTEMPT.md
6.216) and replace the framework copy via the device scripts overlay.
"""
import argparse
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(Path(__file__).resolve().parent))
from kernel_target import TRIPLE

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--objects-dir', type=Path, default=ROOT / 'build/software-aes')
args = parser.parse_args()

recorded = ROOT / 'scripts/data/native-aes-original-bindings.S'
# 6.219: C2/D2 are direct-branch (BRANCH26) references, reached
# through native BTI c; B stubs in a separate object from the
# .original .set targets (same-file assembly rejects the
# out-of-range PC-relative absolute fixup; the linker must resolve
# it so XnuPrelink can retarget after native placement).
stubs = ROOT / 'scripts/data/native-aes-original-stubs.S'
out = args.objects_dir
out.mkdir(parents=True, exist_ok=True)
subprocess.run(['xcrun', 'clang', '-target', TRIPLE, '-Werror', '-Wno-incompatible-sysroot', '-c', recorded,
                '-o', out / 'original-bindings.o'], check=True)
subprocess.run(['xcrun', 'clang', '-target', TRIPLE, '-Werror', '-Wno-incompatible-sysroot', '-c', stubs,
                '-o', out / 'original-stubs.o'], check=True)
archive = out / 'libSoftwareAES.a'
archive.unlink(missing_ok=True)
subprocess.run(['xcrun', 'ar', 'rcs', archive, out / 'NativeAES.o', out / 'original-bindings.o',
                out / 'original-stubs.o'], check=True)
print('PASS: native AES bound with chenfeng iOS 27 closure addresses')
