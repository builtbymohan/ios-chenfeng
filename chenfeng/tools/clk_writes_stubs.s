// Build 30 ClockDxe direct-write stub.
// Called via bl from 0xa6bc (Loop 4) in place of bl 0xa514.
// Prints "   clk writes", then sets BIT(0) at the three CBCRs the kernel
// force-enables in its probe (camcc-cliffs.c ~3499, gcc-cliffs.c ~3151):
//   cam_cc_drv_ahb_clk  -> 0xADF3318 (CAMCC 0xADE0000 + 0x13318)
//   cam_cc_drv_xo_clk   -> 0xADF3314 (CAMCC 0xADE0000 + 0x13314)
//   gcc_camera_ahb_clk  -> 0x126004  (GCC   0x100000  + 0x26004)
// Each is a 32-bit read-modify-write setting BIT(0), exactly the kernel's
// regmap_update_bits(regmap, off, BIT(0), BIT(0)). A dsb follows the
// writes; the stub returns w0=0 (success) so Loop 4's cbnz continues.
// Preserves x19-x21/x29 (uses only x9/x10 temporaries + the DebugPrint
// arg regs, saved/restored around the print like the build-24 stubs).
// Linked at 0x1e900 in the verified-free trailing zero run (all zeros in
// stock, no .data pointer into [0x1e900,0x1f000)).
// DebugPrint convention (as in the 0x1e900/0x1e94c stubs): w0=0x2000145,
// w1=1, x2=format. The assembler's `bl` is a placeholder, patched in
// Python with enc_bl (proven in builds 24/25).
    .text
    .globl _start
_start:
    stp x0, x1, [sp, #-0x30]!
    str x2, [sp, #0x10]
    str x30, [sp, #0x18]
    mov w0, #0x145
    movk w0, #0x200, lsl #16
    mov w1, #1
    adrp x2, fmtW
    add x2, x2, :lo12:fmtW
    bl dbgprint
    ldr x2, [sp, #0x10]
    ldr x30, [sp, #0x18]
    ldp x0, x1, [sp], #0x30
    // cam_cc_drv_ahb_clk: BIT(0) at 0xADF3318
    movz x9, #0x3318
    movk x9, #0xADF, lsl #16
    ldr w10, [x9]
    orr w10, w10, #1
    str w10, [x9]
    // cam_cc_drv_xo_clk: BIT(0) at 0xADF3314
    movz x9, #0x3314
    movk x9, #0xADF, lsl #16
    ldr w10, [x9]
    orr w10, w10, #1
    str w10, [x9]
    // gcc_camera_ahb_clk: BIT(0) at 0x126004
    movz x9, #0x6004
    movk x9, #0x12, lsl #16
    ldr w10, [x9]
    orr w10, w10, #1
    str w10, [x9]
    dsb sy
    mov w0, #0
    ret
fmtW:
    .asciz "   clk writes"
    .set dbgprint, 0x3820
