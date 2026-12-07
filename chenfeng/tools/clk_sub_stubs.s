// Build 24 ClockDxe sub-instrumentation stubs.
// stubA: print "   clk sub %d %x" (index w22, name-string ptr x1) then call 0x4688.
// stubB: print "   clk sub %d ok %x" (index w22, resolved clock id x1) then call 0x3edc.
// Both preserve the callee's args (x0,x1,x2) and x30 across the DebugPrint call.
// Linked at 0x1e94c in the trailing zero run (verified free: all zeros in
// stock, no .data pointer into [0x1e900,0x1f000), max code adrp+add target
// into the 0x1E000 page is 0x1e237).
// DebugPrint convention (as in the existing 0x1e900 stub): w0=0x2000145,
// w1=1, x2=format, x3..=varargs. Callee-saved x19-x22/x29 survive DebugPrint.
    .text
    .globl _start
_start:
    // ---- stubA (0x1e94c): before 0x4688 ----
    stp x0, x1, [sp, #-0x30]!
    str x2, [sp, #0x10]
    str x30, [sp, #0x18]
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
    // ---- stubB (0x1e98c): after 0x4688, before 0x3edc ----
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
    .set dbgprint, 0x3820
    .set fn4688, 0x4688
    .set fn3edc, 0x3edc
