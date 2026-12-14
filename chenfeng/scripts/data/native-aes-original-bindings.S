# chenfeng iOS 27.0.1 (24A446) closure bindings for NativeAES
# (BUILD-ATTEMPT.md 6.216, 6.219). Measured from build47 kernel.macho /
# original 24A446 kernelcache: IOCryptoAcceleratorFamily sits at its
# original VAs, __TEXT/__TEXT_EXEC byte-identical in both images.
# Vtable address point 0xfffffff007fcd190; slot 0=D1, 1=D0, 7=getMetaClass.
#
# 6.219: C2/D2 are the only bindings NativeAES.o references with
# BRANCH26 relocations (5 + 3 sites; every other function binding is
# an authenticated vtable pointer and gMetaClass is GOT data, both of
# which keep their collection values). A plain .set absolute symbol
# makes ld emit a raw relative branch from the native link address;
# XnuPrelink then moves native text (+0x2ea8000 in build50) without
# fixing that displacement, so MetaClass::alloc branched to the
# unmapped 0xfffffff00c753174 instead of the original C2 at
# 0xfffffff0098ab174 (build50 instruction-fetch abort). Direct-branch
# originals must therefore be reached through a native BTI c; B stub
# plus an N_ABS <stub>.original symbol at the collection target --
# the contract XnuPrelink's relocate_original_stubs retargets after
# native placement (see chenfeng/kits/XnuPrelink/README.md).
.globl __ZN16IOAESAccelerator10gMetaClassE
.set __ZN16IOAESAccelerator10gMetaClassE, 0xfffffff00af00b78
.globl __ZN16IOAESAccelerator10performAESEP18IOMemoryDescriptorS1_yP7IOAESIV14IOAESOperationP12IOAESKeyDatayyPFvPviES7_
.set __ZN16IOAESAccelerator10performAESEP18IOMemoryDescriptorS1_yP7IOAESIV14IOAESOperationP12IOAESKeyDatayyPFvPviES7_, 0xfffffff0098ae3e4
.globl __ZN16IOAESAccelerator10performAESEPvS0_P4taskyP7IOAESIV14IOAESOperationP12IOAESKeyDataPFvS0_iES0_
.set __ZN16IOAESAccelerator10performAESEPvS0_P4taskyP7IOAESIV14IOAESOperationP12IOAESKeyDataPFvS0_iES0_, 0xfffffff0098abf90
.globl __ZN16IOAESAccelerator12_completeAESEP23IOAESAcceleratorCommand
.set __ZN16IOAESAccelerator12_completeAESEP23IOAESAcceleratorCommand, 0xfffffff0098ac750
.globl __ZN16IOAESAccelerator12_queueLockedEP23IOAESAcceleratorCommand
.set __ZN16IOAESAccelerator12_queueLockedEP23IOAESAcceleratorCommand, 0xfffffff0098ac4bc
.globl __ZN16IOAESAccelerator13_startCommandEv
.set __ZN16IOAESAccelerator13_startCommandEv, 0xfffffff0098ac674
.globl __ZN16IOAESAccelerator14isKeySupportedEj
.set __ZN16IOAESAccelerator14isKeySupportedEj, 0xfffffff0098ac498
.globl __ZN16IOAESAccelerator16getAlgorithmNameEv
.set __ZN16IOAESAccelerator16getAlgorithmNameEv, 0xfffffff0098ab6b0
.globl __ZN16IOAESAccelerator17createSpecialKeysEv
.set __ZN16IOAESAccelerator17createSpecialKeysEv, 0xfffffff0098ac95c
.globl __ZN16IOAESAccelerator17performAESQuantumEP23IOAESAcceleratorCommand
.set __ZN16IOAESAccelerator17performAESQuantumEP23IOAESAcceleratorCommand, 0xfffffff0098ac454
.globl __ZN16IOAESAccelerator18completeAESQuantumEP23IOAESAcceleratorCommand
.set __ZN16IOAESAccelerator18completeAESQuantumEP23IOAESAcceleratorCommand, 0xfffffff0098ac358
.globl __ZN16IOAESAccelerator18disableHardwareKeyEj
.set __ZN16IOAESAccelerator18disableHardwareKeyEj, 0xfffffff0098ac490
.globl __ZN16IOAESAccelerator19getSupportedOptionsEv
.set __ZN16IOAESAccelerator19getSupportedOptionsEv, 0xfffffff0098ac4a4
.globl __ZN16IOAESAccelerator19performImmediateAESEP23IOAESAcceleratorCommand
.set __ZN16IOAESAccelerator19performImmediateAESEP23IOAESAcceleratorCommand, 0xfffffff0098ac480
.globl __ZN16IOAESAccelerator20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_
.set __ZN16IOAESAccelerator20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_, 0xfffffff0098abe38
.globl __ZN16IOAESAccelerator5startEP9IOService
.set __ZN16IOAESAccelerator5startEP9IOService, 0xfffffff0098ab6c0
.globl __ZN16IOAESAcceleratorC2EPK11OSMetaClass.original
.set __ZN16IOAESAcceleratorC2EPK11OSMetaClass.original, 0xfffffff0098ab174
.globl __ZN16IOAESAcceleratorD0Ev
.set __ZN16IOAESAcceleratorD0Ev, 0xfffffff0098ab1f4
.globl __ZN16IOAESAcceleratorD1Ev
.set __ZN16IOAESAcceleratorD1Ev, 0xfffffff0098ab1ec
.globl __ZN16IOAESAcceleratorD2Ev.original
.set __ZN16IOAESAcceleratorD2Ev.original, 0xfffffff0098ab1e4
.globl __ZNK16IOAESAccelerator11getWorkLoopEv
.set __ZNK16IOAESAccelerator11getWorkLoopEv, 0xfffffff0098abf58
.globl __ZNK16IOAESAccelerator12getMetaClassEv
.set __ZNK16IOAESAccelerator12getMetaClassEv, 0xfffffff0098ab254
