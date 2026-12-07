    .text
    .globl stub
stub:
    stp x29, x30, [sp, #-0x20]!
    str x0, [sp, #0x10]
    str x21, [sp, #0x18]
    movz w0, #0x145
    movk w0, #0x200, lsl #16
    mov w1, #1
    adrp x2, FMTSTR
    add x2, x2, #0x568
    mov x3, x21
    bl DEBUGPRINT
    ldr x21, [sp, #0x18]
    ldr x0, [sp, #0x10]
    cmp x21, #1
    b.ls skip
    ldp x29, x30, [sp], #0x20
    b A514
skip:
    mov w0, #0
    ldp x29, x30, [sp], #0x20
    ret
