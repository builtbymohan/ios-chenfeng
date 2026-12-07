// Build 25 ClockDxe sub-skip stubs.
// stubA: if w22 == 2, print "   clk sub %d skip" and jump to the 0xa514
//   loop-continue (0xa578) with w0=0, skipping BOTH the 0x4688 resolve and
//   the 0x3edc action for sub[2] (cam_cc_drv_ahb_clk, the sub-entry that
//   hangs inside 0x4688). Otherwise print "   clk sub %d %x" then call
//   0x4688. stubB: print "   clk sub %d ok %x" then call 0x3edc.
// Why the jump target works: 0xa578 is `sub w22, w22, #1` followed by
// `cbz w0, 0xa54c` (loop back). With w0=0 the loop continues at sub[1].
// x30 is never modified by the stubs (only stored), x2 is reloaded at the
// loop top (0xa554), w22 survives DebugPrint (callee-saved).
// Linked at 0x1e94c in the verified-free trailing zero run (all zeros in
// stock, no .data pointer into [0x1e900,0x1f000), max code adrp+add target
// into the 0x1E000 page is 0x1e237).
    .text
    .globl _start
_start:
    // ---- stubA (0x1e94c): before 0x4688 ----
    stp x0, x1, [sp, #-0x30]!
    str x2, [sp, #0x10]
    str x30, [sp, #0x18]
    cmp w22, #2
    b.eq skip2
    mov w0, #0x145
    movk w0, #0x200, lsl #16
    mov w1, #1
    adrp x2, fmtA
    add x2, x2, :lo12:fmtA
    mov w3, w22
    ldr x4, [sp, #0x8]
    bl dbgprint
    ldr x2, [sp, #0x10]
    ldr x30, [sp, #0x18]
    ldp x0, x1, [sp], #0x30
    bl fn4688
    ret
skip2:
    mov w0, #0x145
    movk w0, #0x200, lsl #16
    mov w1, #1
    adrp x2, fmtSkip
    add x2, x2, :lo12:fmtSkip
    mov w3, w22
    bl dbgprint
    ldp x0, x1, [sp], #0x30
    mov w0, #0
    b loopcont
    // ---- stubB: after 0x4688, before 0x3edc ----
    stp x0, x1, [sp, #-0x30]!
    str x2, [sp, #0x10]
    str x30, [sp, #0x18]
    mov w0, #0x145
    movk w0, #0x200, lsl #16
    mov w1, #1
    adrp x2, fmtB
    add x2, x2, :lo12:fmtB
    mov w3, w22
    ldr x4, [sp, #0x8]
    bl dbgprint
    ldr x2, [sp, #0x10]
    ldr x30, [sp, #0x18]
    ldp x0, x1, [sp], #0x30
    bl fn3edc
    ret
fmtA:
    .asciz "   clk sub %d %x"
fmtB:
    .asciz "   clk sub %d ok %x"
fmtSkip:
    .asciz "   clk sub %d skip"
    .set dbgprint, 0x3820
    .set fn4688, 0x4688
    .set fn3edc, 0x3edc
    .set loopcont, 0xa578
