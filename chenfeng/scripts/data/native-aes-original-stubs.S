# chenfeng iOS 27.0.1 (24A446): NativeAES direct-branch stubs
# (BUILD-ATTEMPT.md 6.219). IOAESAccelerator C2/D2 are referenced
# from NativeAES.o with BRANCH26 relocations, so they must be
# reached through native BTI c; B stubs whose <stub>.original N_ABS
# targets (native-aes-original-bindings.S) XnuPrelink retargets
# after moving native text. Separate object from the .set targets:
# in one file the assembler resolves the branch itself and rejects
# the out-of-range PC-relative absolute fixup.
.section __TEXT,__text
.p2align 2
.globl __ZN16IOAESAcceleratorC2EPK11OSMetaClass
__ZN16IOAESAcceleratorC2EPK11OSMetaClass:
	bti c
	b __ZN16IOAESAcceleratorC2EPK11OSMetaClass.original
.globl __ZN16IOAESAcceleratorD2Ev
__ZN16IOAESAcceleratorD2Ev:
	bti c
	b __ZN16IOAESAcceleratorD2Ev.original
