// Experiment Q: L1i-Resident (<=64 KiB) Sparse 100% SWAR-4 Pure-Immediate AArch64
// loop_epi=True, stack_frame=28016 B (27.36 KiB)
// ZERO .rodata / .data / .bss, ZERO weight loads, ZERO MUL/MADD, ZERO FP/SIMD
    .arch armv8-a
    .text
    .align 4
    .global cifar10_l1_u1b_predict
    .type cifar10_l1_u1b_predict, %function
cifar10_l1_u1b_predict:
    sub     sp, sp, #24576
    sub     sp, sp, #3440
    stp     x19, x20, [sp, #0]
    stp     x21, x22, [sp, #16]
    stp     x23, x24, [sp, #32]
    stp     x25, x26, [sp, #48]
    stp     x27, x28, [sp, #64]
    stp     x29, x30, [sp, #80]
    str     x1, [sp, #96]
    mov     x19, x0
    add     x21, sp, #112
    mov     w26, #255
    add     x29, x21, #24576
    add     x29, x29, #2176

    add     x0, x21, #16384
    add     x0, x0, #2112
    movz    w1, #217
.Lzero_in:
    stp     xzr, xzr, [x0], #16
    subs    w1, w1, #1
    b.ne    .Lzero_in
    mov     x0, x19
    add     x1, x21, #16384
    add     x1, x1, #2217
    mov     x2, #32
.Lcopy_row:
    mov     x3, #0
.Lcopy_col:
    ldr     x4, [x0, x3]
    str     x4, [x1, x3]
    add     x3, x3, #8
    cmp     x3, #96
    b.ne    .Lcopy_col
    add     x0, x0, #96
    add     x1, x1, #102
    subs    x2, x2, #1
    b.ne    .Lcopy_row

    mov     x0, x21
    movz    w1, #1156
.Lzero_conv1:
    stp     xzr, xzr, [x0], #16
    subs    w1, w1, #1
    b.ne    .Lzero_conv1
    // === conv1: Conv3x3 3->16, s1, 32x32->32x32, shift=4 [16ch SWAR-4] ===
    add     x24, x21, #16384
    add     x24, x24, #2112
    add     x25, x21, #560
    mov     x19, #16
    mov     x22, #32
.Lconv1_y:
    mov     x23, #8
.Lconv1_x:
    movz    x2, #33156
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33498
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #34348
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32728
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #34622
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33491
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #33404
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33344
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #34610
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32746
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33659
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #33022
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32974
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33605
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33686
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33579
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldrb    w1, [x24, #0]
    ldrb    w0, [x24, #3]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #6]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #9]
    orr     x1, x1, x0, lsl #48
    add     x3, x3, x1
    sub     x4, x4, x1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1
    add     x8, x8, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #12]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x13, x13, x1
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #15]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    add     x6, x6, x1
    add     x7, x7, x1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #3
    sub     x12, x12, x1
    sub     x14, x14, x1
    add     x15, x15, x1
    add     x16, x16, x1
    ldrb    w1, [x24, #1]
    ldrb    w0, [x24, #4]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #7]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #10]
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    add     x5, x5, x1
    add     x6, x6, x1
    add     x7, x7, x1
    sub     x10, x10, x1
    add     x11, x11, x1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    sub     x14, x14, x1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldrb    w0, [x24, #13]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1
    sub     x15, x15, x1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1
    ldrb    w0, [x24, #16]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    add     x5, x5, x1
    sub     x6, x6, x1
    add     x7, x7, x1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldrb    w1, [x24, #2]
    ldrb    w0, [x24, #5]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #8]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #11]
    orr     x1, x1, x0, lsl #48
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    add     x5, x5, x1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    sub     x14, x14, x1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldrb    w0, [x24, #14]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #3
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x16, x16, x1, lsl #3
    add     x16, x16, x1
    add     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #17]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #3
    sub     x4, x4, x1
    add     x5, x5, x1
    add     x7, x7, x1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldrb    w1, [x24, #102]
    ldrb    w0, [x24, #105]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #108]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #111]
    orr     x1, x1, x0, lsl #48
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1
    add     x8, x8, x1
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x13, x13, x1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldrb    w0, [x24, #114]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x8, x8, x1
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x15, x15, x1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #117]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    add     x6, x6, x1
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldrb    w1, [x24, #103]
    ldrb    w0, [x24, #106]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #109]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #112]
    orr     x1, x1, x0, lsl #48
    add     x4, x4, x1, lsl #3
    sub     x4, x4, x1
    add     x5, x5, x1, lsl #2
    add     x6, x6, x1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #115]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    add     x2, x2, x1, lsl #3
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1
    sub     x5, x5, x1, lsl #3
    add     x5, x5, x1
    add     x7, x7, x1, lsl #3
    add     x8, x8, x1, lsl #3
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #3
    add     x10, x10, x1
    sub     x11, x11, x1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    add     x13, x13, x1
    sub     x14, x14, x1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1
    add     x17, x17, x1
    ldrb    w0, [x24, #118]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    add     x2, x2, x1, lsl #3
    sub     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    add     x9, x9, x1
    add     x10, x10, x1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldrb    w1, [x24, #104]
    ldrb    w0, [x24, #107]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #110]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #113]
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1
    add     x12, x12, x1
    sub     x13, x13, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #116]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1
    sub     x12, x12, x1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x15, x15, x1
    add     x16, x16, x1
    add     x17, x17, x1
    ldrb    w0, [x24, #119]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldrb    w1, [x24, #204]
    ldrb    w0, [x24, #207]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #210]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #213]
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    add     x3, x3, x1
    sub     x4, x4, x1
    add     x5, x5, x1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x8, x8, x1
    sub     x9, x9, x1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #3
    sub     x11, x11, x1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x15, x15, x1
    ldrb    w0, [x24, #216]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1
    add     x13, x13, x1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #219]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    add     x3, x3, x1, lsl #3
    sub     x3, x3, x1
    sub     x4, x4, x1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldrb    w1, [x24, #205]
    ldrb    w0, [x24, #208]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #211]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #214]
    orr     x1, x1, x0, lsl #48
    add     x2, x2, x1
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1
    sub     x7, x7, x1
    add     x9, x9, x1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x15, x15, x1
    add     x17, x17, x1, lsl #2
    ldrb    w0, [x24, #217]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    add     x2, x2, x1, lsl #3
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x14, x14, x1, lsl #2
    add     x16, x16, x1
    add     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #220]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #3
    sub     x3, x3, x1
    add     x4, x4, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    add     x11, x11, x1
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldrb    w1, [x24, #206]
    ldrb    w0, [x24, #209]
    orr     x1, x1, x0, lsl #16
    ldrb    w0, [x24, #212]
    orr     x1, x1, x0, lsl #32
    ldrb    w0, [x24, #215]
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    sub     x11, x11, x1, lsl #2
    sub     x14, x14, x1
    sub     x15, x15, x1, lsl #2
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldrb    w0, [x24, #218]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldrb    w0, [x24, #221]
    lsr     x1, x1, #16
    orr     x1, x1, x0, lsl #48
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1
    add     x9, x9, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1
    add     x13, x13, x1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #3
    sub     x15, x15, x1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    bl      .Lepi_swar4_s4_r0
    add     x25, x25, #48
    add     x24, x24, #12
    subs    x23, x23, #1
    b.ne    .Lconv1_x
    add     x24, x24, #6
    add     x25, x25, #32
    subs    x22, x22, #1
    b.ne    .Lconv1_y

    // === dw1: DW3x3 16ch, 32x32->s2->16x16, shift=3 [PACKED SWAR-4] ===
    mov     x24, x21
    add     x25, x21, #16384
    add     x25, x25, #2112
    mov     x19, #16
    movz    w20, #544
    mov     x22, #16
.Ldw1_y:
    mov     x23, #4
.Ldw1_x:
    mov     x0, x24
    bl      .Lpack_dw_tile16_s2
    movz    x2, #33362
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32778
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32851
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33783
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32640
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32754
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32969
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33509
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32823
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32768
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32588
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32969
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32765
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #34461
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32820
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32927
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #16]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #32]
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #40]
    sub     x3, x3, x1
    ldr     x1, [x29, #48]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #56]
    add     x4, x4, x1
    ldr     x1, [x29, #64]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #72]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #88]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #104]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #112]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #128]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #144]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #152]
    add     x8, x8, x1, lsl #3
    ldr     x1, [x29, #160]
    add     x8, x8, x1, lsl #3
    sub     x8, x8, x1
    ldr     x1, [x29, #168]
    sub     x9, x9, x1
    ldr     x1, [x29, #176]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #184]
    sub     x9, x9, x1
    ldr     x1, [x29, #200]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #208]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #216]
    add     x11, x11, x1
    ldr     x1, [x29, #224]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x11, x11, x1
    ldr     x1, [x29, #240]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #256]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #264]
    add     x13, x13, x1
    ldr     x1, [x29, #272]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #288]
    add     x14, x14, x1
    ldr     x1, [x29, #296]
    add     x14, x14, x1
    ldr     x1, [x29, #304]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #328]
    sub     x15, x15, x1
    ldr     x1, [x29, #336]
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #344]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #376]
    sub     x17, x17, x1
    ldr     x1, [x29, #384]
    sub     x2, x2, x1, lsl #1
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #392]
    sub     x2, x2, x1, lsl #3
    ldr     x1, [x29, #400]
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #408]
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #416]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #424]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #432]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #440]
    sub     x4, x4, x1, lsl #3
    ldr     x1, [x29, #448]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #456]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #464]
    sub     x5, x5, x1, lsl #3
    add     x5, x5, x1
    ldr     x1, [x29, #472]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #480]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #488]
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #496]
    add     x6, x6, x1, lsl #3
    sub     x6, x6, x1
    ldr     x1, [x29, #504]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #512]
    add     x7, x7, x1, lsl #3
    ldr     x1, [x29, #520]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #536]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #544]
    sub     x8, x8, x1, lsl #3
    add     x8, x8, x1
    ldr     x1, [x29, #552]
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #560]
    sub     x9, x9, x1
    ldr     x1, [x29, #576]
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #584]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #592]
    sub     x10, x10, x1
    ldr     x1, [x29, #608]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #616]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #632]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #648]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #656]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    sub     x13, x13, x1
    ldr     x1, [x29, #680]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #688]
    add     x14, x14, x1
    ldr     x1, [x29, #696]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #704]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #712]
    add     x15, x15, x1
    ldr     x1, [x29, #720]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #728]
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #736]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #744]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #752]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    add     x17, x17, x1
    ldr     x1, [x29, #768]
    sub     x2, x2, x1
    ldr     x1, [x29, #784]
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #792]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #800]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #808]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #816]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #824]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #832]
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #840]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #848]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #856]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #864]
    sub     x6, x6, x1, lsl #2
    ldr     x1, [x29, #872]
    add     x6, x6, x1
    ldr     x1, [x29, #880]
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #888]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #896]
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #904]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #912]
    sub     x8, x8, x1
    ldr     x1, [x29, #928]
    add     x8, x8, x1
    ldr     x1, [x29, #936]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #952]
    sub     x9, x9, x1
    ldr     x1, [x29, #968]
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #976]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #992]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #1000]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #1008]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1016]
    add     x12, x12, x1, lsl #3
    ldr     x1, [x29, #1024]
    add     x12, x12, x1
    ldr     x1, [x29, #1032]
    sub     x13, x13, x1
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1048]
    sub     x13, x13, x1
    ldr     x1, [x29, #1056]
    sub     x14, x14, x1
    ldr     x1, [x29, #1064]
    sub     x14, x14, x1
    ldr     x1, [x29, #1072]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1080]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1104]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1112]
    sub     x16, x16, x1, lsl #3
    add     x16, x16, x1
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1128]
    sub     x17, x17, x1
    ldr     x1, [x29, #1136]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    add     x17, x17, x1
    bl      .Lepi_swar4_s3_r0
    add     x24, x24, #128
    add     x25, x25, #48
    subs    x23, x23, #1
    b.ne    .Ldw1_x
    add     x24, x24, #576
    subs    x22, x22, #1
    b.ne    .Ldw1_y

    mov     x0, x21
    movz    w1, #648
.Lzero_pw1:
    stp     xzr, xzr, [x0], #16
    subs    w1, w1, #1
    b.ne    .Lzero_pw1
    // === pw1: PW1x1 16->32, 16x16, res=False, shift=3 [100% SWAR-4] ===
    add     x24, x21, #16384
    add     x24, x24, #2112
    add     x25, x21, #608
    mov     x19, #32
    mov     x22, #16
.Lpw1_y:
    mov     x23, #4
.Lpw1_x:
    mov     x2, x24
    add     x3, x2, #16
    add     x4, x3, #16
    add     x5, x4, #16
    mov     x8, x29
    mov     x9, #0
.Lpw1_pack:
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    cmp     x9, #16
    b.ne    .Lpw1_pack
    movz    x2, #31926
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33679
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #33617
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #34820
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32799
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33628
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32599
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32234
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32874
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #33900
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33223
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #33351
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #33825
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32614
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33814
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32662
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1
    sub     x3, x3, x1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    add     x7, x7, x1
    add     x10, x10, x1
    sub     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    add     x17, x17, x1, lsl #3
    sub     x17, x17, x1
    ldr     x1, [x29, #8]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #16]
    add     x3, x3, x1
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1
    sub     x6, x6, x1
    add     x8, x8, x1, lsl #3
    sub     x8, x8, x1
    add     x9, x9, x1, lsl #1
    sub     x12, x12, x1
    sub     x14, x14, x1
    sub     x15, x15, x1
    ldr     x1, [x29, #24]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x4, x4, x1
    sub     x5, x5, x1
    add     x8, x8, x1
    sub     x9, x9, x1, lsl #1
    sub     x11, x11, x1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #32]
    sub     x2, x2, x1
    sub     x3, x3, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x14, x14, x1
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1
    ldr     x1, [x29, #40]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x9, x9, x1
    add     x13, x13, x1
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #48]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x17, x17, x1
    ldr     x1, [x29, #56]
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x15, x15, x1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #64]
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x5, x5, x1
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    sub     x12, x12, x1
    add     x13, x13, x1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #72]
    add     x2, x2, x1
    sub     x3, x3, x1, lsl #1
    add     x7, x7, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x17, x17, x1
    ldr     x1, [x29, #80]
    add     x2, x2, x1
    add     x5, x5, x1
    sub     x7, x7, x1, lsl #3
    add     x8, x8, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1
    add     x16, x16, x1, lsl #2
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #88]
    add     x2, x2, x1
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x13, x13, x1, lsl #3
    add     x13, x13, x1
    add     x14, x14, x1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #96]
    sub     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x8, x8, x1
    sub     x9, x9, x1
    sub     x10, x10, x1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    add     x4, x4, x1
    sub     x5, x5, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #112]
    sub     x2, x2, x1
    add     x3, x3, x1
    add     x4, x4, x1
    sub     x8, x8, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #120]
    sub     x2, x2, x1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x9, x9, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x11, x11, x1
    add     x12, x12, x1
    sub     x14, x14, x1
    sub     x15, x15, x1
    add     x16, x16, x1, lsl #1
    bl      .Lepi_swar4_s3_r0
    movz    x2, #32607
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32967
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #33121
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32813
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32945
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32998
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #33300
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32455
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #34301
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #33453
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33150
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32848
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32417
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32145
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33339
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32197
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1
    sub     x6, x6, x1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #8]
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #3
    add     x16, x16, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #16]
    add     x2, x2, x1, lsl #3
    add     x5, x5, x1
    add     x8, x8, x1
    add     x10, x10, x1
    add     x11, x11, x1
    add     x12, x12, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #24]
    add     x2, x2, x1
    sub     x3, x3, x1
    sub     x6, x6, x1
    add     x7, x7, x1
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #32]
    add     x4, x4, x1, lsl #3
    sub     x4, x4, x1
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #3
    add     x6, x6, x1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    sub     x11, x11, x1
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #40]
    sub     x2, x2, x1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x9, x9, x1
    sub     x12, x12, x1
    sub     x15, x15, x1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #48]
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1
    add     x8, x8, x1
    add     x9, x9, x1
    sub     x10, x10, x1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #56]
    sub     x3, x3, x1
    sub     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #64]
    add     x2, x2, x1, lsl #3
    sub     x2, x2, x1
    sub     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x8, x8, x1, lsl #1
    add     x11, x11, x1
    sub     x13, x13, x1
    sub     x14, x14, x1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #72]
    add     x3, x3, x1
    add     x5, x5, x1, lsl #3
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #3
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #80]
    sub     x4, x4, x1, lsl #2
    add     x7, x7, x1, lsl #3
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    add     x11, x11, x1
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x14, x14, x1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #88]
    sub     x2, x2, x1
    add     x8, x8, x1
    add     x9, x9, x1, lsl #3
    sub     x9, x9, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x14, x14, x1
    sub     x15, x15, x1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #96]
    add     x3, x3, x1
    add     x5, x5, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    add     x8, x8, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x12, x12, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x2, x2, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x11, x11, x1
    sub     x12, x12, x1
    sub     x13, x13, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1
    sub     x17, x17, x1
    ldr     x1, [x29, #112]
    add     x2, x2, x1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1
    sub     x11, x11, x1
    add     x13, x13, x1, lsl #3
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #120]
    sub     x2, x2, x1
    add     x3, x3, x1
    add     x4, x4, x1
    sub     x5, x5, x1
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1, lsl #3
    add     x11, x11, x1
    add     x14, x14, x1, lsl #1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #1
    bl      .Lepi_swar4_s3_r0
    add     x24, x24, #64
    add     x25, x25, #96
    subs    x23, x23, #1
    b.ne    .Lpw1_x
    add     x25, x25, #64
    subs    x22, x22, #1
    b.ne    .Lpw1_y

    // === dw2: DW3x3 32ch, 16x16->s1->16x16, shift=2 [PACKED SWAR-4] ===
    mov     x24, x21
    add     x25, x21, #16384
    add     x25, x25, #2112
    mov     x19, #32
    movz    w20, #576
    mov     x22, #16
.Ldw2_y:
    mov     x23, #4
.Ldw2_x:
    mov     x0, x24
    bl      .Lpack_dw_tile16_s1
    movz    x2, #32791
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33080
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32833
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33487
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32767
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32717
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32736
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33001
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32788
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32718
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32755
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32671
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32599
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32761
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32752
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32524
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1
    ldr     x1, [x29, #24]
    add     x3, x3, x1
    ldr     x1, [x29, #32]
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #40]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #56]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #64]
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #72]
    add     x5, x5, x1
    ldr     x1, [x29, #80]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #88]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #96]
    sub     x6, x6, x1
    ldr     x1, [x29, #104]
    add     x6, x6, x1
    ldr     x1, [x29, #120]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #128]
    sub     x7, x7, x1
    ldr     x1, [x29, #136]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #160]
    sub     x8, x8, x1
    ldr     x1, [x29, #176]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x9, x9, x1
    ldr     x1, [x29, #216]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #224]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #240]
    add     x12, x12, x1
    ldr     x1, [x29, #248]
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #256]
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #272]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #280]
    add     x13, x13, x1
    ldr     x1, [x29, #288]
    add     x14, x14, x1
    ldr     x1, [x29, #296]
    sub     x14, x14, x1
    ldr     x1, [x29, #304]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #312]
    sub     x15, x15, x1
    ldr     x1, [x29, #320]
    sub     x15, x15, x1
    ldr     x1, [x29, #328]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #344]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #352]
    sub     x16, x16, x1
    ldr     x1, [x29, #360]
    sub     x17, x17, x1
    ldr     x1, [x29, #368]
    sub     x17, x17, x1
    ldr     x1, [x29, #376]
    add     x17, x17, x1
    ldr     x1, [x29, #392]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #400]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #408]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #416]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #424]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #432]
    add     x4, x4, x1
    ldr     x1, [x29, #440]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #456]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #464]
    sub     x5, x5, x1, lsl #3
    add     x5, x5, x1
    ldr     x1, [x29, #472]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #480]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #488]
    add     x6, x6, x1, lsl #3
    ldr     x1, [x29, #496]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #512]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #520]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #528]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #536]
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #544]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #552]
    add     x9, x9, x1
    ldr     x1, [x29, #560]
    sub     x9, x9, x1
    ldr     x1, [x29, #568]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #584]
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #592]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #600]
    sub     x11, x11, x1
    ldr     x1, [x29, #608]
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #3
    sub     x11, x11, x1
    ldr     x1, [x29, #624]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #632]
    sub     x12, x12, x1
    ldr     x1, [x29, #640]
    sub     x12, x12, x1
    ldr     x1, [x29, #648]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #656]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #664]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #680]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #688]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #696]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #704]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #720]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #728]
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #736]
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #744]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #752]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #776]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #784]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #792]
    sub     x3, x3, x1
    ldr     x1, [x29, #800]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #808]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #816]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #824]
    add     x4, x4, x1
    ldr     x1, [x29, #832]
    add     x4, x4, x1
    ldr     x1, [x29, #864]
    sub     x6, x6, x1
    ldr     x1, [x29, #872]
    add     x6, x6, x1
    ldr     x1, [x29, #888]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #896]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #904]
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #912]
    add     x8, x8, x1
    ldr     x1, [x29, #920]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #928]
    add     x8, x8, x1
    ldr     x1, [x29, #936]
    add     x9, x9, x1
    ldr     x1, [x29, #944]
    sub     x9, x9, x1
    ldr     x1, [x29, #952]
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #968]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #976]
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #984]
    sub     x11, x11, x1
    ldr     x1, [x29, #992]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1000]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    sub     x12, x12, x1
    ldr     x1, [x29, #1016]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1024]
    sub     x12, x12, x1
    ldr     x1, [x29, #1032]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1040]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1048]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1064]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1072]
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1080]
    add     x15, x15, x1
    ldr     x1, [x29, #1088]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #1096]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1104]
    sub     x16, x16, x1
    ldr     x1, [x29, #1112]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1120]
    sub     x16, x16, x1
    ldr     x1, [x29, #1136]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    sub     x17, x17, x1, lsl #1
    bl      .Lepi_swar4_s2_r0
    add     x0, x24, #16
    bl      .Lpack_dw_tile16_s1
    movz    x2, #33205
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32801
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32788
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33101
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32767
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32885
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32909
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33387
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #33019
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32491
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32861
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32977
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32722
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32770
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32606
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32782
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #16]
    sub     x2, x2, x1
    ldr     x1, [x29, #48]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #56]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #64]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #88]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #96]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #104]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #112]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #120]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #128]
    sub     x7, x7, x1
    ldr     x1, [x29, #136]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #144]
    sub     x8, x8, x1
    ldr     x1, [x29, #160]
    sub     x8, x8, x1
    ldr     x1, [x29, #168]
    sub     x9, x9, x1
    ldr     x1, [x29, #176]
    sub     x9, x9, x1
    ldr     x1, [x29, #184]
    sub     x9, x9, x1
    ldr     x1, [x29, #192]
    sub     x10, x10, x1
    ldr     x1, [x29, #200]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #208]
    sub     x10, x10, x1
    ldr     x1, [x29, #224]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x11, x11, x1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #256]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #264]
    sub     x13, x13, x1
    ldr     x1, [x29, #272]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #344]
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #360]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #368]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #376]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #384]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #392]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #400]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #408]
    add     x3, x3, x1
    ldr     x1, [x29, #416]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #424]
    add     x3, x3, x1
    ldr     x1, [x29, #432]
    sub     x4, x4, x1
    ldr     x1, [x29, #440]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #448]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #456]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #464]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #480]
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #488]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #496]
    add     x6, x6, x1
    ldr     x1, [x29, #504]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #512]
    sub     x7, x7, x1, lsl #3
    add     x7, x7, x1
    ldr     x1, [x29, #520]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #528]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #536]
    add     x8, x8, x1, lsl #3
    ldr     x1, [x29, #552]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #560]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #568]
    add     x9, x9, x1
    ldr     x1, [x29, #576]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #584]
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #592]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #600]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #608]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #3
    ldr     x1, [x29, #624]
    sub     x12, x12, x1
    ldr     x1, [x29, #632]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #640]
    sub     x12, x12, x1
    ldr     x1, [x29, #648]
    sub     x13, x13, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #656]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #672]
    add     x14, x14, x1
    ldr     x1, [x29, #680]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #688]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #696]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #704]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #720]
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #728]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #736]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #744]
    add     x17, x17, x1
    ldr     x1, [x29, #752]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #760]
    add     x17, x17, x1
    ldr     x1, [x29, #768]
    sub     x2, x2, x1
    ldr     x1, [x29, #776]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #784]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #800]
    add     x3, x3, x1
    ldr     x1, [x29, #816]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #824]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #832]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #848]
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #856]
    sub     x5, x5, x1
    ldr     x1, [x29, #864]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #872]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #888]
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #896]
    sub     x7, x7, x1
    ldr     x1, [x29, #904]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #912]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #920]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #928]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #936]
    sub     x9, x9, x1
    ldr     x1, [x29, #944]
    sub     x9, x9, x1
    ldr     x1, [x29, #952]
    add     x9, x9, x1
    ldr     x1, [x29, #976]
    sub     x10, x10, x1
    ldr     x1, [x29, #984]
    add     x11, x11, x1
    ldr     x1, [x29, #992]
    sub     x11, x11, x1
    ldr     x1, [x29, #1008]
    add     x12, x12, x1
    ldr     x1, [x29, #1016]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1024]
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1032]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1080]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1096]
    add     x15, x15, x1
    ldr     x1, [x29, #1104]
    sub     x16, x16, x1
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1128]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1136]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    sub     x17, x17, x1, lsl #1
    bl      .Lepi_swar4_s2_r0
    add     x24, x24, #128
    add     x25, x25, #96
    subs    x23, x23, #1
    b.ne    .Ldw2_x
    add     x24, x24, #64
    subs    x22, x22, #1
    b.ne    .Ldw2_y

    // === pw2: PW1x1 32->32, 16x16, res=True, shift=3 [100% SWAR-4] ===
    add     x24, x21, #16384
    add     x24, x24, #2112
    add     x25, x21, #608
    mov     x19, #32
    mov     x22, #16
.Lpw2_y:
    mov     x23, #4
.Lpw2_x:
    mov     x2, x24
    add     x3, x2, #32
    add     x4, x3, #32
    add     x5, x4, #32
    mov     x8, x29
    mov     x9, #0
.Lpw2_pack:
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    cmp     x9, #32
    b.ne    .Lpw2_pack
    movz    x2, #34716
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32586
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32979
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32640
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33292
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #31416
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #33398
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33095
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #31959
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #33642
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #31616
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #31300
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32197
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32619
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33989
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33225
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #8]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #16]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #24]
    sub     x2, x2, x1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #3
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #32]
    sub     x3, x3, x1
    sub     x5, x5, x1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #40]
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #48]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x5, x5, x1
    sub     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    sub     x15, x15, x1, lsl #3
    add     x15, x15, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #56]
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x8, x8, x1
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #64]
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1
    sub     x14, x14, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #72]
    add     x2, x2, x1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x12, x12, x1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x3, x3, x1, lsl #3
    add     x3, x3, x1
    sub     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x10, x10, x1
    add     x11, x11, x1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #88]
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #96]
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    add     x5, x5, x1
    sub     x6, x6, x1, lsl #2
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #112]
    sub     x2, x2, x1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #120]
    sub     x2, x2, x1
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x8, x8, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x10, x10, x1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #128]
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    sub     x5, x5, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #3
    sub     x13, x13, x1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #3
    add     x17, x17, x1
    ldr     x1, [x29, #136]
    sub     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #144]
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #3
    sub     x15, x15, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #152]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1
    sub     x14, x14, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #160]
    add     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #2
    add     x11, x11, x1
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x16, x16, x1, lsl #3
    sub     x16, x16, x1
    sub     x17, x17, x1
    ldr     x1, [x29, #168]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #3
    sub     x9, x9, x1
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #184]
    add     x5, x5, x1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #192]
    sub     x2, x2, x1, lsl #3
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #200]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #208]
    add     x6, x6, x1
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #216]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #3
    sub     x12, x12, x1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #224]
    sub     x2, x2, x1, lsl #3
    add     x3, x3, x1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x9, x9, x1, lsl #2
    add     x10, x10, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x2, x2, x1, lsl #3
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #240]
    sub     x3, x3, x1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #248]
    sub     x3, x3, x1, lsl #3
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x12, x12, x1
    add     x13, x13, x1
    add     x14, x14, x1, lsl #1
    bl      .Lepi_swar4_s3_r1
    movz    x2, #34438
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #34834
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32003
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32690
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33412
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33114
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32219
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32953
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #31828
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32755
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33597
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #33174
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32568
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33309
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33329
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #34049
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    sub     x4, x4, x1
    sub     x7, x7, x1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #8]
    sub     x3, x3, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1
    sub     x12, x12, x1
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #16]
    sub     x2, x2, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x10, x10, x1
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    ldr     x1, [x29, #24]
    add     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #3
    sub     x14, x14, x1
    ldr     x1, [x29, #32]
    sub     x3, x3, x1
    add     x4, x4, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1
    add     x7, x7, x1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #3
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #40]
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #3
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x15, x15, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #48]
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x8, x8, x1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #3
    sub     x11, x11, x1
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #56]
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1
    sub     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    add     x15, x15, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #64]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #72]
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x2, x2, x1, lsl #3
    add     x2, x2, x1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #88]
    add     x3, x3, x1
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x14, x14, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #96]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x2, x2, x1, lsl #1
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #112]
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x8, x8, x1
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #120]
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x8, x8, x1, lsl #3
    add     x8, x8, x1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #128]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    sub     x7, x7, x1
    sub     x8, x8, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #136]
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x10, x10, x1
    sub     x11, x11, x1
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #144]
    add     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x6, x6, x1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #152]
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    sub     x8, x8, x1
    add     x10, x10, x1
    sub     x12, x12, x1
    sub     x14, x14, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #160]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x11, x11, x1
    sub     x13, x13, x1, lsl #2
    add     x14, x14, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #168]
    sub     x2, x2, x1, lsl #2
    add     x3, x3, x1
    sub     x4, x4, x1
    sub     x5, x5, x1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #3
    add     x8, x8, x1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x14, x14, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #176]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x13, x13, x1
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #192]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    add     x4, x4, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    add     x14, x14, x1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #200]
    sub     x2, x2, x1, lsl #2
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #208]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x11, x11, x1
    sub     x12, x12, x1, lsl #3
    add     x12, x12, x1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #216]
    sub     x2, x2, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1
    sub     x7, x7, x1, lsl #2
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #224]
    sub     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    sub     x5, x5, x1
    sub     x6, x6, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1
    add     x14, x14, x1, lsl #3
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1
    add     x9, x9, x1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #240]
    sub     x2, x2, x1
    sub     x4, x4, x1
    sub     x7, x7, x1, lsl #3
    add     x7, x7, x1
    sub     x8, x8, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x14, x14, x1, lsl #1
    add     x17, x17, x1
    ldr     x1, [x29, #248]
    sub     x2, x2, x1
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1
    sub     x17, x17, x1
    bl      .Lepi_swar4_s3_r1
    add     x24, x24, #128
    add     x25, x25, #96
    subs    x23, x23, #1
    b.ne    .Lpw2_x
    add     x25, x25, #64
    subs    x22, x22, #1
    b.ne    .Lpw2_y

    // === dw3: DW3x3 32ch, 16x16->s2->8x8, shift=4 [PACKED SWAR-4] ===
    mov     x24, x21
    add     x25, x21, #16384
    add     x25, x25, #2112
    mov     x19, #32
    movz    w20, #576
    mov     x22, #8
.Ldw3_y:
    mov     x23, #2
.Ldw3_x:
    mov     x0, x24
    bl      .Lpack_dw_tile16_s2
    movz    x2, #32963
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32751
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32996
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33477
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #31106
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32760
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32806
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32501
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32784
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32695
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #34609
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32927
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #33168
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #35423
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #36203
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33066
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #8]
    add     x2, x2, x1
    ldr     x1, [x29, #16]
    add     x2, x2, x1
    ldr     x1, [x29, #24]
    add     x3, x3, x1
    ldr     x1, [x29, #32]
    add     x3, x3, x1
    ldr     x1, [x29, #40]
    add     x3, x3, x1
    ldr     x1, [x29, #48]
    add     x4, x4, x1
    ldr     x1, [x29, #56]
    add     x4, x4, x1
    ldr     x1, [x29, #72]
    add     x5, x5, x1
    ldr     x1, [x29, #80]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #96]
    add     x6, x6, x1
    ldr     x1, [x29, #104]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #112]
    add     x6, x6, x1
    ldr     x1, [x29, #120]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #128]
    add     x7, x7, x1
    ldr     x1, [x29, #136]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #144]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #152]
    add     x8, x8, x1
    ldr     x1, [x29, #160]
    sub     x8, x8, x1
    ldr     x1, [x29, #168]
    add     x9, x9, x1
    ldr     x1, [x29, #176]
    add     x9, x9, x1
    ldr     x1, [x29, #184]
    add     x9, x9, x1
    ldr     x1, [x29, #192]
    sub     x10, x10, x1
    ldr     x1, [x29, #200]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #208]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #216]
    add     x11, x11, x1
    ldr     x1, [x29, #224]
    add     x11, x11, x1
    ldr     x1, [x29, #232]
    add     x11, x11, x1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1
    ldr     x1, [x29, #256]
    sub     x12, x12, x1
    ldr     x1, [x29, #264]
    add     x13, x13, x1
    ldr     x1, [x29, #272]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #280]
    add     x13, x13, x1
    ldr     x1, [x29, #296]
    add     x14, x14, x1
    ldr     x1, [x29, #304]
    add     x14, x14, x1
    ldr     x1, [x29, #312]
    sub     x15, x15, x1
    ldr     x1, [x29, #320]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #328]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #336]
    sub     x16, x16, x1
    ldr     x1, [x29, #344]
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #352]
    sub     x16, x16, x1
    ldr     x1, [x29, #360]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #368]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #376]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #384]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #392]
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #400]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #408]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #416]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #424]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #432]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #440]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #448]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #456]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #464]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #472]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #480]
    add     x6, x6, x1
    ldr     x1, [x29, #488]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #496]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #504]
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #512]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #520]
    sub     x7, x7, x1
    ldr     x1, [x29, #528]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #536]
    add     x8, x8, x1
    ldr     x1, [x29, #544]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #552]
    add     x9, x9, x1
    ldr     x1, [x29, #560]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #568]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #576]
    add     x10, x10, x1
    ldr     x1, [x29, #584]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #592]
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #600]
    add     x11, x11, x1
    ldr     x1, [x29, #608]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #624]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #632]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #640]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #648]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #656]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #672]
    add     x14, x14, x1
    ldr     x1, [x29, #680]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #688]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #696]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #704]
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #720]
    sub     x16, x16, x1
    ldr     x1, [x29, #728]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #736]
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #744]
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #776]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #784]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #792]
    add     x3, x3, x1
    ldr     x1, [x29, #800]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #808]
    add     x3, x3, x1
    ldr     x1, [x29, #816]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #824]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #832]
    add     x4, x4, x1
    ldr     x1, [x29, #840]
    add     x5, x5, x1
    ldr     x1, [x29, #848]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #856]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #864]
    add     x6, x6, x1
    ldr     x1, [x29, #872]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #880]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #888]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #896]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #904]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #912]
    add     x8, x8, x1
    ldr     x1, [x29, #920]
    sub     x8, x8, x1
    ldr     x1, [x29, #928]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #936]
    add     x9, x9, x1
    ldr     x1, [x29, #944]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #952]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #960]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #968]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #976]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #992]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1000]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1016]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1024]
    sub     x12, x12, x1
    ldr     x1, [x29, #1032]
    add     x13, x13, x1
    ldr     x1, [x29, #1040]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1048]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1056]
    add     x14, x14, x1
    ldr     x1, [x29, #1064]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1072]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1080]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1088]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1096]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1104]
    sub     x16, x16, x1
    ldr     x1, [x29, #1112]
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1120]
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1128]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1136]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    add     x17, x17, x1
    bl      .Lepi_swar4_s4_r0
    add     x0, x24, #16
    bl      .Lpack_dw_tile16_s2
    movz    x2, #35448
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #35464
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32395
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32812
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32043
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32420
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32843
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33137
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #33155
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32832
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #35189
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #35024
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #34925
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #35232
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33073
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #34674
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #16]
    sub     x2, x2, x1
    ldr     x1, [x29, #32]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #40]
    sub     x3, x3, x1
    ldr     x1, [x29, #48]
    add     x4, x4, x1
    ldr     x1, [x29, #56]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #64]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #72]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #88]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x6, x6, x1
    ldr     x1, [x29, #112]
    add     x6, x6, x1
    ldr     x1, [x29, #120]
    add     x7, x7, x1
    ldr     x1, [x29, #128]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #136]
    add     x7, x7, x1
    ldr     x1, [x29, #144]
    add     x8, x8, x1
    ldr     x1, [x29, #152]
    add     x8, x8, x1
    ldr     x1, [x29, #168]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #176]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x9, x9, x1
    ldr     x1, [x29, #192]
    add     x10, x10, x1
    ldr     x1, [x29, #200]
    add     x10, x10, x1
    ldr     x1, [x29, #208]
    add     x10, x10, x1
    ldr     x1, [x29, #216]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #224]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x11, x11, x1
    ldr     x1, [x29, #240]
    sub     x12, x12, x1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #256]
    sub     x12, x12, x1
    ldr     x1, [x29, #264]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #272]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #288]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #296]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #312]
    sub     x15, x15, x1
    ldr     x1, [x29, #320]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #328]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #336]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #344]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #352]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #360]
    add     x17, x17, x1
    ldr     x1, [x29, #384]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #392]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #400]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #408]
    sub     x3, x3, x1
    ldr     x1, [x29, #416]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #424]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #432]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #440]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #448]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #456]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #464]
    add     x5, x5, x1
    ldr     x1, [x29, #472]
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #480]
    add     x6, x6, x1
    ldr     x1, [x29, #488]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #496]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #504]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #512]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #520]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #528]
    add     x8, x8, x1
    ldr     x1, [x29, #536]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #544]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #552]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #560]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #568]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #576]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #584]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #592]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #600]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #608]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #624]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #632]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #640]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #648]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #656]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #664]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #672]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #680]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #696]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #704]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #712]
    sub     x15, x15, x1
    ldr     x1, [x29, #720]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #728]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #736]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #744]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #752]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #760]
    sub     x17, x17, x1
    ldr     x1, [x29, #768]
    sub     x2, x2, x1
    ldr     x1, [x29, #776]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #784]
    sub     x2, x2, x1
    ldr     x1, [x29, #792]
    sub     x3, x3, x1
    ldr     x1, [x29, #800]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #808]
    sub     x3, x3, x1
    ldr     x1, [x29, #816]
    add     x4, x4, x1
    ldr     x1, [x29, #824]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #840]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #848]
    add     x5, x5, x1
    ldr     x1, [x29, #856]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #864]
    add     x6, x6, x1
    ldr     x1, [x29, #872]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #880]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #888]
    add     x7, x7, x1
    ldr     x1, [x29, #896]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #904]
    add     x7, x7, x1
    ldr     x1, [x29, #912]
    add     x8, x8, x1
    ldr     x1, [x29, #920]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #928]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #936]
    add     x9, x9, x1
    ldr     x1, [x29, #944]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #952]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #960]
    add     x10, x10, x1
    ldr     x1, [x29, #968]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #976]
    add     x10, x10, x1
    ldr     x1, [x29, #992]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1000]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    sub     x12, x12, x1
    ldr     x1, [x29, #1016]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1024]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1
    ldr     x1, [x29, #1048]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1056]
    sub     x14, x14, x1
    ldr     x1, [x29, #1064]
    sub     x14, x14, x1
    ldr     x1, [x29, #1096]
    add     x15, x15, x1
    ldr     x1, [x29, #1104]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1112]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1128]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1136]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    sub     x17, x17, x1, lsl #1
    bl      .Lepi_swar4_s4_r0
    add     x24, x24, #256
    add     x25, x25, #96
    subs    x23, x23, #1
    b.ne    .Ldw3_x
    add     x24, x24, #640
    subs    x22, x22, #1
    b.ne    .Ldw3_y

    mov     x0, x21
    movz    w1, #300
.Lzero_pw3:
    stp     xzr, xzr, [x0], #16
    subs    w1, w1, #1
    b.ne    .Lzero_pw3
    // === pw3: PW1x1 32->48, 8x8, res=False, shift=4 [100% SWAR-4] ===
    add     x24, x21, #16384
    add     x24, x24, #2112
    add     x25, x21, #528
    mov     x19, #48
    mov     x22, #8
.Lpw3_y:
    mov     x23, #2
.Lpw3_x:
    mov     x2, x24
    add     x3, x2, #32
    add     x4, x3, #32
    add     x5, x4, #32
    mov     x8, x29
    mov     x9, #0
.Lpw3_pack:
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    cmp     x9, #32
    b.ne    .Lpw3_pack
    movz    x2, #33694
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33573
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32948
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33804
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33337
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33071
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #33041
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #34910
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32371
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #31622
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33244
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32530
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #31360
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33119
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33489
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33417
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    sub     x13, x13, x1
    sub     x14, x14, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x14, x14, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #16]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #24]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    add     x4, x4, x1, lsl #3
    sub     x4, x4, x1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #32]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #40]
    add     x2, x2, x1, lsl #3
    sub     x2, x2, x1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #48]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x10, x10, x1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #56]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #64]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1
    ldr     x1, [x29, #72]
    add     x4, x4, x1
    add     x7, x7, x1, lsl #2
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x3, x3, x1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #88]
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #96]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #112]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #120]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #3
    sub     x17, x17, x1
    ldr     x1, [x29, #128]
    add     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1
    add     x9, x9, x1
    sub     x11, x11, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #136]
    add     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #144]
    add     x2, x2, x1
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #152]
    sub     x3, x3, x1
    sub     x9, x9, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    ldr     x1, [x29, #160]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x8, x8, x1
    add     x11, x11, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #168]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    add     x6, x6, x1, lsl #2
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #176]
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    add     x16, x16, x1
    ldr     x1, [x29, #184]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #192]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #200]
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #3
    sub     x13, x13, x1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #208]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #216]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    sub     x11, x11, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    sub     x16, x16, x1
    ldr     x1, [x29, #224]
    add     x2, x2, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #232]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x6, x6, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x15, x15, x1, lsl #2
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #240]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x15, x15, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #248]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    bl      .Lepi_swar4_s4_r0
    movz    x2, #33319
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33446
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #34180
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33358
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33328
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32599
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32710
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #34235
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32361
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #34676
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33482
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32090
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #35199
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33511
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33330
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33377
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    ldr     x1, [x29, #8]
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #16]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x14, x14, x1
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #24]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #32]
    add     x3, x3, x1
    add     x6, x6, x1, lsl #1
    add     x15, x15, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #40]
    add     x5, x5, x1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #48]
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    ldr     x1, [x29, #56]
    sub     x2, x2, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #64]
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x10, x10, x1
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #72]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x8, x8, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #80]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #88]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #96]
    add     x2, x2, x1, lsl #2
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #104]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    add     x6, x6, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #112]
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #120]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    sub     x14, x14, x1
    ldr     x1, [x29, #128]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    add     x7, x7, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1
    ldr     x1, [x29, #136]
    add     x3, x3, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #144]
    add     x8, x8, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #152]
    add     x2, x2, x1, lsl #1
    sub     x5, x5, x1
    sub     x6, x6, x1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #160]
    add     x5, x5, x1
    add     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #168]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1
    ldr     x1, [x29, #192]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #3
    add     x4, x4, x1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #200]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    add     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x15, x15, x1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #208]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #216]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    add     x13, x13, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #224]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #232]
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    add     x5, x5, x1
    add     x6, x6, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #240]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #2
    sub     x14, x14, x1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #248]
    sub     x2, x2, x1, lsl #1
    sub     x2, x2, x1, lsl #2
    sub     x6, x6, x1
    sub     x8, x8, x1, lsl #2
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    bl      .Lepi_swar4_s4_r0
    movz    x2, #33745
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33346
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32709
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32617
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33109
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33277
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #33650
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33102
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #33564
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32751
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #34121
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32690
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32421
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32764
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33363
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33098
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #3
    add     x3, x3, x1
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #8]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x10, x10, x1
    sub     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #16]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #3
    sub     x3, x3, x1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    sub     x12, x12, x1
    sub     x15, x15, x1
    ldr     x1, [x29, #24]
    add     x4, x4, x1, lsl #2
    sub     x7, x7, x1
    add     x11, x11, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #32]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #40]
    add     x2, x2, x1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #48]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x9, x9, x1
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #56]
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #64]
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #72]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x7, x7, x1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #80]
    add     x2, x2, x1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #3
    add     x12, x12, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #88]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #96]
    add     x2, x2, x1, lsl #3
    add     x4, x4, x1, lsl #3
    sub     x4, x4, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #104]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #112]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    add     x16, x16, x1
    ldr     x1, [x29, #120]
    add     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #128]
    add     x2, x2, x1
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #3
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #136]
    add     x2, x2, x1, lsl #2
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #144]
    sub     x3, x3, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x10, x10, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #152]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    sub     x4, x4, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x17, x17, x1
    ldr     x1, [x29, #160]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x14, x14, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #168]
    add     x4, x4, x1
    sub     x5, x5, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x2, x2, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    add     x6, x6, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #184]
    add     x2, x2, x1
    sub     x3, x3, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #3
    add     x9, x9, x1
    sub     x15, x15, x1
    ldr     x1, [x29, #192]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1
    add     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #200]
    sub     x2, x2, x1, lsl #2
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1
    sub     x10, x10, x1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    sub     x13, x13, x1, lsl #2
    add     x16, x16, x1
    sub     x17, x17, x1
    ldr     x1, [x29, #208]
    sub     x2, x2, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #216]
    sub     x4, x4, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #224]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x5, x5, x1
    sub     x7, x7, x1, lsl #2
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #232]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x10, x10, x1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #240]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #248]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1
    bl      .Lepi_swar4_s4_r0
    add     x24, x24, #128
    add     x25, x25, #144
    subs    x23, x23, #1
    b.ne    .Lpw3_x
    add     x25, x25, #96
    subs    x22, x22, #1
    b.ne    .Lpw3_y

    // === dw4: DW3x3 48ch, 8x8->s1->8x8, shift=2 [PACKED SWAR-4] ===
    mov     x24, x21
    add     x25, x21, #16384
    add     x25, x25, #2112
    mov     x19, #48
    movz    w20, #480
    mov     x22, #8
.Ldw4_y:
    mov     x23, #2
.Ldw4_x:
    mov     x0, x24
    bl      .Lpack_dw_tile16_s1
    movz    x2, #32800
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32768
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32845
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32787
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32881
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32727
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #33055
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32745
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32828
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32900
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32801
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32840
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32773
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32733
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32800
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32721
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #8]
    add     x2, x2, x1
    ldr     x1, [x29, #16]
    sub     x2, x2, x1
    ldr     x1, [x29, #24]
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #32]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #40]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #48]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #64]
    sub     x4, x4, x1
    ldr     x1, [x29, #72]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x5, x5, x1
    ldr     x1, [x29, #88]
    sub     x5, x5, x1
    ldr     x1, [x29, #104]
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #112]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #120]
    sub     x7, x7, x1
    ldr     x1, [x29, #136]
    add     x7, x7, x1
    ldr     x1, [x29, #144]
    sub     x8, x8, x1
    ldr     x1, [x29, #152]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #168]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #184]
    sub     x9, x9, x1
    ldr     x1, [x29, #192]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #200]
    sub     x10, x10, x1
    ldr     x1, [x29, #208]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #216]
    sub     x11, x11, x1
    ldr     x1, [x29, #224]
    sub     x11, x11, x1
    ldr     x1, [x29, #232]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #256]
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #264]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #272]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #280]
    add     x13, x13, x1
    ldr     x1, [x29, #296]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #304]
    add     x14, x14, x1
    ldr     x1, [x29, #320]
    add     x15, x15, x1
    ldr     x1, [x29, #328]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #344]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #368]
    sub     x17, x17, x1
    ldr     x1, [x29, #384]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #392]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #400]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #408]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #416]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #424]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #432]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #440]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #456]
    add     x5, x5, x1, lsl #1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #464]
    sub     x5, x5, x1
    ldr     x1, [x29, #472]
    sub     x5, x5, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #480]
    sub     x6, x6, x1
    ldr     x1, [x29, #488]
    add     x6, x6, x1
    ldr     x1, [x29, #496]
    sub     x6, x6, x1
    ldr     x1, [x29, #504]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #512]
    sub     x7, x7, x1, lsl #3
    add     x7, x7, x1
    ldr     x1, [x29, #520]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #536]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #544]
    sub     x8, x8, x1
    ldr     x1, [x29, #552]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #568]
    sub     x9, x9, x1, lsl #3
    add     x9, x9, x1
    ldr     x1, [x29, #576]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #584]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #592]
    add     x10, x10, x1, lsl #3
    sub     x10, x10, x1
    ldr     x1, [x29, #600]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #608]
    sub     x11, x11, x1, lsl #2
    ldr     x1, [x29, #616]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #624]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #632]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #640]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #656]
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    add     x13, x13, x1
    ldr     x1, [x29, #672]
    add     x14, x14, x1
    ldr     x1, [x29, #680]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #688]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #696]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #704]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    sub     x15, x15, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #720]
    add     x16, x16, x1
    ldr     x1, [x29, #728]
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #736]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #744]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    add     x2, x2, x1
    ldr     x1, [x29, #776]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #784]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #792]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #800]
    sub     x3, x3, x1
    ldr     x1, [x29, #808]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #824]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #832]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #840]
    add     x5, x5, x1
    ldr     x1, [x29, #848]
    add     x5, x5, x1
    ldr     x1, [x29, #856]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #864]
    sub     x6, x6, x1
    ldr     x1, [x29, #872]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #880]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #896]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #904]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #920]
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #928]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #936]
    add     x9, x9, x1
    ldr     x1, [x29, #944]
    add     x9, x9, x1
    ldr     x1, [x29, #952]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #960]
    sub     x10, x10, x1
    ldr     x1, [x29, #968]
    add     x10, x10, x1
    ldr     x1, [x29, #976]
    add     x10, x10, x1
    ldr     x1, [x29, #984]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #1000]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1024]
    add     x12, x12, x1
    ldr     x1, [x29, #1032]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1048]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1064]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1072]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1080]
    add     x15, x15, x1
    ldr     x1, [x29, #1096]
    sub     x15, x15, x1
    ldr     x1, [x29, #1112]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1128]
    add     x17, x17, x1
    ldr     x1, [x29, #1136]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    sub     x17, x17, x1
    bl      .Lepi_swar4_s2_r0
    add     x0, x24, #16
    bl      .Lpack_dw_tile16_s1
    movz    x2, #33149
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32744
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32837
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33413
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32589
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32984
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32705
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32879
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32957
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #33786
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32770
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32718
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32726
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32837
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32780
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33061
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #16]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #24]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #32]
    sub     x3, x3, x1
    ldr     x1, [x29, #40]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #48]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #56]
    sub     x4, x4, x1
    ldr     x1, [x29, #64]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #88]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #96]
    add     x6, x6, x1
    ldr     x1, [x29, #104]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #112]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #120]
    sub     x7, x7, x1
    ldr     x1, [x29, #136]
    add     x7, x7, x1
    ldr     x1, [x29, #144]
    add     x8, x8, x1
    ldr     x1, [x29, #152]
    add     x8, x8, x1
    ldr     x1, [x29, #160]
    add     x8, x8, x1
    ldr     x1, [x29, #168]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #184]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #200]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #208]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #216]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #224]
    sub     x11, x11, x1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #256]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #264]
    add     x13, x13, x1
    ldr     x1, [x29, #272]
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #280]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #288]
    sub     x14, x14, x1
    ldr     x1, [x29, #296]
    sub     x14, x14, x1
    ldr     x1, [x29, #304]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #312]
    sub     x15, x15, x1
    ldr     x1, [x29, #320]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #328]
    sub     x15, x15, x1
    ldr     x1, [x29, #336]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #344]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #352]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #360]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #368]
    sub     x17, x17, x1
    ldr     x1, [x29, #376]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #384]
    add     x2, x2, x1
    ldr     x1, [x29, #392]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #400]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #408]
    sub     x3, x3, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #416]
    add     x3, x3, x1
    ldr     x1, [x29, #424]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #432]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #440]
    add     x4, x4, x1
    ldr     x1, [x29, #448]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #456]
    sub     x5, x5, x1
    ldr     x1, [x29, #464]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #472]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #480]
    sub     x6, x6, x1
    ldr     x1, [x29, #512]
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #528]
    add     x8, x8, x1
    ldr     x1, [x29, #536]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #544]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #552]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #560]
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #568]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #576]
    add     x10, x10, x1
    ldr     x1, [x29, #584]
    add     x10, x10, x1
    ldr     x1, [x29, #592]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #600]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #608]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #616]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #640]
    sub     x12, x12, x1
    ldr     x1, [x29, #648]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #656]
    sub     x13, x13, x1
    ldr     x1, [x29, #664]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #672]
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #680]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #688]
    add     x14, x14, x1, lsl #1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #704]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #712]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #720]
    sub     x16, x16, x1
    ldr     x1, [x29, #728]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #736]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #744]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #752]
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    sub     x2, x2, x1
    ldr     x1, [x29, #776]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #784]
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #792]
    sub     x3, x3, x1
    ldr     x1, [x29, #816]
    add     x4, x4, x1
    ldr     x1, [x29, #824]
    sub     x4, x4, x1
    ldr     x1, [x29, #832]
    add     x4, x4, x1
    ldr     x1, [x29, #840]
    add     x5, x5, x1
    ldr     x1, [x29, #848]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #856]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #864]
    add     x6, x6, x1
    ldr     x1, [x29, #872]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #888]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #896]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #904]
    sub     x7, x7, x1
    ldr     x1, [x29, #912]
    add     x8, x8, x1
    ldr     x1, [x29, #920]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #928]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #936]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #944]
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #952]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #960]
    add     x10, x10, x1
    ldr     x1, [x29, #968]
    add     x10, x10, x1
    ldr     x1, [x29, #976]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #984]
    sub     x11, x11, x1
    ldr     x1, [x29, #992]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1000]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    add     x12, x12, x1
    ldr     x1, [x29, #1016]
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1024]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1032]
    sub     x13, x13, x1
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1048]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1056]
    sub     x14, x14, x1
    ldr     x1, [x29, #1072]
    add     x14, x14, x1
    ldr     x1, [x29, #1088]
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #1096]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1104]
    sub     x16, x16, x1
    ldr     x1, [x29, #1112]
    add     x16, x16, x1
    ldr     x1, [x29, #1120]
    add     x16, x16, x1
    ldr     x1, [x29, #1128]
    add     x17, x17, x1
    ldr     x1, [x29, #1136]
    sub     x17, x17, x1
    ldr     x1, [x29, #1144]
    add     x17, x17, x1
    bl      .Lepi_swar4_s2_r0
    add     x0, x24, #32
    bl      .Lpack_dw_tile16_s1
    movz    x2, #32679
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32771
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #33181
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32746
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33097
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33677
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32768
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33071
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32731
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32786
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32683
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32819
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32653
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32627
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32721
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32665
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #8]
    add     x2, x2, x1
    ldr     x1, [x29, #16]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #40]
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #48]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #56]
    sub     x4, x4, x1
    ldr     x1, [x29, #64]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #72]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #80]
    add     x5, x5, x1, lsl #1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #88]
    add     x5, x5, x1
    ldr     x1, [x29, #96]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #112]
    sub     x6, x6, x1
    ldr     x1, [x29, #120]
    sub     x7, x7, x1
    ldr     x1, [x29, #128]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #136]
    sub     x7, x7, x1
    ldr     x1, [x29, #144]
    sub     x8, x8, x1
    ldr     x1, [x29, #152]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #160]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #168]
    sub     x9, x9, x1
    ldr     x1, [x29, #176]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #184]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #192]
    add     x10, x10, x1
    ldr     x1, [x29, #200]
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #208]
    add     x10, x10, x1
    ldr     x1, [x29, #216]
    add     x11, x11, x1
    ldr     x1, [x29, #224]
    add     x11, x11, x1
    ldr     x1, [x29, #232]
    add     x11, x11, x1
    ldr     x1, [x29, #240]
    sub     x12, x12, x1
    ldr     x1, [x29, #256]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #264]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #272]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #280]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #288]
    sub     x14, x14, x1
    ldr     x1, [x29, #296]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #304]
    sub     x14, x14, x1
    ldr     x1, [x29, #312]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #320]
    sub     x15, x15, x1
    ldr     x1, [x29, #328]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #336]
    add     x16, x16, x1
    ldr     x1, [x29, #344]
    add     x16, x16, x1
    ldr     x1, [x29, #368]
    add     x17, x17, x1
    ldr     x1, [x29, #376]
    add     x17, x17, x1
    ldr     x1, [x29, #384]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #392]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #400]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #408]
    add     x3, x3, x1
    ldr     x1, [x29, #416]
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #424]
    add     x3, x3, x1
    ldr     x1, [x29, #432]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #440]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #448]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #456]
    add     x5, x5, x1
    ldr     x1, [x29, #464]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #480]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #488]
    sub     x6, x6, x1
    ldr     x1, [x29, #496]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #504]
    sub     x7, x7, x1
    ldr     x1, [x29, #512]
    sub     x7, x7, x1
    ldr     x1, [x29, #520]
    sub     x7, x7, x1
    ldr     x1, [x29, #528]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #536]
    add     x8, x8, x1
    ldr     x1, [x29, #544]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #552]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #560]
    sub     x9, x9, x1
    ldr     x1, [x29, #568]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #576]
    sub     x10, x10, x1
    ldr     x1, [x29, #584]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #592]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #600]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #608]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #632]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #656]
    sub     x13, x13, x1
    ldr     x1, [x29, #664]
    add     x13, x13, x1
    ldr     x1, [x29, #672]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #680]
    sub     x14, x14, x1
    ldr     x1, [x29, #688]
    sub     x14, x14, x1
    ldr     x1, [x29, #696]
    add     x15, x15, x1, lsl #3
    sub     x15, x15, x1
    ldr     x1, [x29, #720]
    add     x16, x16, x1
    ldr     x1, [x29, #728]
    add     x16, x16, x1
    ldr     x1, [x29, #736]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #744]
    add     x17, x17, x1
    ldr     x1, [x29, #752]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #760]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    sub     x2, x2, x1
    ldr     x1, [x29, #776]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #784]
    add     x2, x2, x1
    ldr     x1, [x29, #792]
    add     x3, x3, x1
    ldr     x1, [x29, #800]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #816]
    sub     x4, x4, x1
    ldr     x1, [x29, #832]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #840]
    add     x5, x5, x1
    ldr     x1, [x29, #848]
    add     x5, x5, x1
    ldr     x1, [x29, #856]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #864]
    sub     x6, x6, x1
    ldr     x1, [x29, #872]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #880]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #888]
    sub     x7, x7, x1
    ldr     x1, [x29, #896]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #904]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #912]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #920]
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #928]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #944]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #960]
    sub     x10, x10, x1
    ldr     x1, [x29, #968]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #976]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #984]
    add     x11, x11, x1
    ldr     x1, [x29, #992]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1016]
    add     x12, x12, x1
    ldr     x1, [x29, #1024]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1032]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1048]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1056]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1064]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1072]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1080]
    add     x15, x15, x1
    ldr     x1, [x29, #1088]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1096]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1104]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1112]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1128]
    add     x17, x17, x1
    ldr     x1, [x29, #1136]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    add     x17, x17, x1, lsl #1
    bl      .Lepi_swar4_s2_r0
    add     x24, x24, #192
    add     x25, x25, #144
    subs    x23, x23, #1
    b.ne    .Ldw4_x
    add     x24, x24, #96
    subs    x22, x22, #1
    b.ne    .Ldw4_y

    // === pw4: PW1x1 48->48, 8x8, res=True, shift=3 [100% SWAR-4] ===
    add     x24, x21, #16384
    add     x24, x24, #2112
    add     x25, x21, #528
    mov     x19, #48
    mov     x22, #8
.Lpw4_y:
    mov     x23, #2
.Lpw4_x:
    mov     x2, x24
    add     x3, x2, #48
    add     x4, x3, #48
    add     x5, x4, #48
    mov     x8, x29
    mov     x9, #0
.Lpw4_pack:
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    cmp     x9, #48
    b.ne    .Lpw4_pack
    movz    x2, #32209
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33940
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #31404
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33688
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32824
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33208
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32724
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33265
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32384
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #31659
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33519
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #31864
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #31552
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32727
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #31092
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32867
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x2, x2, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x10, x10, x1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #8]
    sub     x2, x2, x1
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #16]
    sub     x3, x3, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x15, x15, x1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #24]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1
    ldr     x1, [x29, #32]
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #40]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1
    ldr     x1, [x29, #48]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #56]
    add     x4, x4, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #64]
    add     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1
    sub     x7, x7, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #72]
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1
    ldr     x1, [x29, #80]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #88]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    sub     x13, x13, x1
    sub     x16, x16, x1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #96]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x2, x2, x1, lsl #1
    add     x7, x7, x1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1
    ldr     x1, [x29, #112]
    add     x4, x4, x1, lsl #2
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x9, x9, x1
    sub     x10, x10, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #120]
    add     x3, x3, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #128]
    sub     x2, x2, x1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #136]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x16, x16, x1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #144]
    sub     x2, x2, x1
    sub     x6, x6, x1, lsl #2
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    sub     x14, x14, x1
    sub     x16, x16, x1
    ldr     x1, [x29, #152]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x17, x17, x1
    ldr     x1, [x29, #160]
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1
    ldr     x1, [x29, #168]
    add     x7, x7, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x3, x3, x1, lsl #1
    sub     x7, x7, x1
    add     x9, x9, x1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    sub     x14, x14, x1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x2, x2, x1, lsl #3
    sub     x2, x2, x1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #192]
    add     x2, x2, x1, lsl #2
    sub     x5, x5, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #200]
    add     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #208]
    sub     x7, x7, x1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #216]
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x14, x14, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1
    ldr     x1, [x29, #224]
    add     x6, x6, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #232]
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #240]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #248]
    add     x2, x2, x1, lsl #2
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x17, x17, x1
    ldr     x1, [x29, #256]
    add     x6, x6, x1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #264]
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1
    ldr     x1, [x29, #272]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x12, x12, x1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #280]
    sub     x2, x2, x1, lsl #2
    add     x4, x4, x1, lsl #1
    sub     x7, x7, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #288]
    sub     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #296]
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1
    sub     x12, x12, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #304]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #312]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #320]
    add     x2, x2, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #328]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #336]
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #344]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #352]
    add     x3, x3, x1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1
    add     x9, x9, x1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #360]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    add     x9, x9, x1
    add     x10, x10, x1, lsl #2
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #368]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    add     x14, x14, x1
    sub     x15, x15, x1
    ldr     x1, [x29, #376]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x8, x8, x1
    sub     x10, x10, x1
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1
    sub     x16, x16, x1, lsl #1
    bl      .Lepi_swar4_s3_r1
    movz    x2, #33281
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33325
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #33343
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33021
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33382
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #31863
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32727
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33091
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #31851
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32558
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #31787
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #33175
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #33624
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32599
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33563
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #31566
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x2, x2, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #8]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    add     x8, x8, x1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    sub     x15, x15, x1
    ldr     x1, [x29, #16]
    add     x2, x2, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #24]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #32]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1
    ldr     x1, [x29, #40]
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #3
    add     x16, x16, x1
    ldr     x1, [x29, #48]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x13, x13, x1
    sub     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #56]
    sub     x4, x4, x1, lsl #1
    add     x7, x7, x1
    sub     x8, x8, x1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #64]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #72]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #1
    sub     x6, x6, x1
    add     x8, x8, x1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1
    ldr     x1, [x29, #80]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #88]
    sub     x2, x2, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #96]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    add     x7, x7, x1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x14, x14, x1
    ldr     x1, [x29, #112]
    add     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    add     x11, x11, x1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #120]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #128]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #136]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #144]
    add     x2, x2, x1, lsl #2
    sub     x8, x8, x1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #152]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x9, x9, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #160]
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #168]
    add     x2, x2, x1, lsl #2
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x14, x14, x1
    sub     x15, x15, x1, lsl #3
    add     x15, x15, x1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #176]
    add     x2, x2, x1
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x3, x3, x1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #192]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x8, x8, x1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #200]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #208]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #216]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #224]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x7, x7, x1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1
    ldr     x1, [x29, #240]
    sub     x2, x2, x1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1
    ldr     x1, [x29, #248]
    add     x3, x3, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    sub     x8, x8, x1, lsl #1
    add     x10, x10, x1
    add     x12, x12, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #256]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x10, x10, x1
    sub     x13, x13, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #264]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1
    ldr     x1, [x29, #272]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #280]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #288]
    sub     x2, x2, x1, lsl #1
    sub     x2, x2, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x13, x13, x1
    add     x14, x14, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #296]
    sub     x3, x3, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1
    add     x17, x17, x1
    ldr     x1, [x29, #304]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #312]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x17, x17, x1
    ldr     x1, [x29, #320]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1
    sub     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #328]
    sub     x2, x2, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    ldr     x1, [x29, #336]
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x15, x15, x1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #344]
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #352]
    sub     x2, x2, x1, lsl #1
    sub     x6, x6, x1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #360]
    add     x3, x3, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #3
    add     x11, x11, x1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #368]
    sub     x3, x3, x1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x13, x13, x1
    ldr     x1, [x29, #376]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    bl      .Lepi_swar4_s3_r1
    movz    x2, #33247
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33129
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #34165
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32782
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #34071
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33399
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #31858
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32454
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #33385
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #33556
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32591
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32243
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32516
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33058
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32408
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32941
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #8]
    add     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #3
    sub     x4, x4, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #16]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1
    sub     x7, x7, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x13, x13, x1
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #24]
    sub     x2, x2, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #32]
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x16, x16, x1
    ldr     x1, [x29, #40]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #48]
    add     x6, x6, x1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #56]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x8, x8, x1
    add     x10, x10, x1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #64]
    add     x2, x2, x1, lsl #1
    add     x5, x5, x1
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #72]
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    sub     x10, x10, x1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #88]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #96]
    add     x2, x2, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x13, x13, x1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #104]
    sub     x2, x2, x1
    sub     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x17, x17, x1
    ldr     x1, [x29, #112]
    sub     x2, x2, x1, lsl #1
    sub     x2, x2, x1, lsl #2
    add     x5, x5, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #120]
    add     x9, x9, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #128]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #136]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1
    sub     x13, x13, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #144]
    add     x6, x6, x1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #152]
    add     x2, x2, x1
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x5, x5, x1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x11, x11, x1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #160]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #168]
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #176]
    add     x2, x2, x1, lsl #1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #184]
    sub     x2, x2, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #192]
    sub     x3, x3, x1
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #200]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x14, x14, x1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #208]
    sub     x2, x2, x1, lsl #2
    add     x3, x3, x1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #216]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #224]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x15, x15, x1
    sub     x16, x16, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #232]
    add     x3, x3, x1, lsl #2
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x8, x8, x1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #240]
    sub     x3, x3, x1
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #248]
    add     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #256]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #264]
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    add     x9, x9, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #272]
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #280]
    sub     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #288]
    sub     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x13, x13, x1
    add     x14, x14, x1, lsl #1
    sub     x16, x16, x1
    ldr     x1, [x29, #296]
    add     x5, x5, x1, lsl #2
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #304]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x10, x10, x1, lsl #1
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #312]
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1
    sub     x13, x13, x1, lsl #1
    sub     x16, x16, x1
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #320]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #328]
    add     x3, x3, x1
    sub     x5, x5, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #336]
    sub     x4, x4, x1, lsl #1
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #344]
    add     x5, x5, x1
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    add     x13, x13, x1
    sub     x15, x15, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #352]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #360]
    sub     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x9, x9, x1
    add     x11, x11, x1
    add     x13, x13, x1
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #368]
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1
    sub     x11, x11, x1, lsl #1
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #376]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    bl      .Lepi_swar4_s3_r1
    add     x24, x24, #192
    add     x25, x25, #144
    subs    x23, x23, #1
    b.ne    .Lpw4_x
    add     x25, x25, #96
    subs    x22, x22, #1
    b.ne    .Lpw4_y

    // === dw5: DW3x3 48ch, 8x8->s2->4x4, shift=4 [PACKED SWAR-4] ===
    mov     x24, x21
    add     x25, x21, #16384
    add     x25, x25, #2112
    mov     x19, #48
    movz    w20, #480
    mov     x22, #4
.Ldw5_y:
    mov     x23, #1
.Ldw5_x:
    mov     x0, x24
    bl      .Lpack_dw_tile16_s2
    movz    x2, #32997
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #34249
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32790
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32431
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32518
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #35696
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32645
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #35693
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #33005
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32817
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #34677
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32641
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32841
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #35415
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32783
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32929
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #8]
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #16]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #24]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #40]
    sub     x3, x3, x1
    ldr     x1, [x29, #48]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #56]
    add     x4, x4, x1, lsl #1
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #64]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #72]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #88]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #104]
    add     x6, x6, x1
    ldr     x1, [x29, #112]
    add     x6, x6, x1
    ldr     x1, [x29, #128]
    add     x7, x7, x1
    ldr     x1, [x29, #136]
    add     x7, x7, x1
    ldr     x1, [x29, #144]
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #152]
    add     x8, x8, x1
    ldr     x1, [x29, #160]
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #168]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #192]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #200]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #208]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #216]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #224]
    add     x11, x11, x1, lsl #3
    sub     x11, x11, x1
    ldr     x1, [x29, #232]
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #240]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #256]
    sub     x12, x12, x1
    ldr     x1, [x29, #264]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #272]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #280]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #296]
    add     x14, x14, x1
    ldr     x1, [x29, #304]
    add     x14, x14, x1
    ldr     x1, [x29, #312]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #320]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #328]
    sub     x15, x15, x1
    ldr     x1, [x29, #336]
    sub     x16, x16, x1
    ldr     x1, [x29, #344]
    add     x16, x16, x1
    ldr     x1, [x29, #352]
    add     x16, x16, x1
    ldr     x1, [x29, #360]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #368]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #384]
    add     x2, x2, x1
    ldr     x1, [x29, #392]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #408]
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #416]
    sub     x3, x3, x1
    ldr     x1, [x29, #424]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #432]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #440]
    add     x4, x4, x1, lsl #3
    ldr     x1, [x29, #448]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #456]
    sub     x5, x5, x1, lsl #3
    add     x5, x5, x1
    ldr     x1, [x29, #464]
    add     x5, x5, x1
    ldr     x1, [x29, #472]
    add     x5, x5, x1, lsl #3
    ldr     x1, [x29, #480]
    add     x6, x6, x1
    ldr     x1, [x29, #488]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #496]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #504]
    sub     x7, x7, x1
    ldr     x1, [x29, #512]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #520]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #528]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #536]
    add     x8, x8, x1
    ldr     x1, [x29, #544]
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #552]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #560]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #568]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #576]
    add     x10, x10, x1
    ldr     x1, [x29, #584]
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #592]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #600]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #608]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #624]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #632]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #640]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #648]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #656]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #672]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #680]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #688]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #696]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #704]
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #720]
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #728]
    add     x16, x16, x1, lsl #3
    sub     x16, x16, x1
    ldr     x1, [x29, #736]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #744]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #752]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #760]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #768]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #776]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #784]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #792]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #808]
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #816]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #824]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #832]
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #840]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #856]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #864]
    add     x6, x6, x1
    ldr     x1, [x29, #872]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #880]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #896]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #904]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #912]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #928]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #936]
    sub     x9, x9, x1
    ldr     x1, [x29, #944]
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #952]
    sub     x9, x9, x1
    ldr     x1, [x29, #960]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #968]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #976]
    sub     x10, x10, x1
    ldr     x1, [x29, #992]
    add     x11, x11, x1
    ldr     x1, [x29, #1000]
    add     x11, x11, x1
    ldr     x1, [x29, #1016]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1024]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1032]
    add     x13, x13, x1
    ldr     x1, [x29, #1040]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1048]
    add     x13, x13, x1
    ldr     x1, [x29, #1056]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1064]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1072]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1080]
    sub     x15, x15, x1
    ldr     x1, [x29, #1088]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1096]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1104]
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1112]
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1128]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1136]
    sub     x17, x17, x1
    ldr     x1, [x29, #1144]
    sub     x17, x17, x1, lsl #2
    bl      .Lepi_swar4_s4_r0
    add     x0, x24, #16
    bl      .Lpack_dw_tile16_s2
    movz    x2, #32046
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32908
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #35581
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32797
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33525
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32808
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #33145
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32744
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32806
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32521
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33628
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32730
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #35328
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32866
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32101
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33122
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1, lsl #1
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #16]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #24]
    add     x3, x3, x1
    ldr     x1, [x29, #32]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #40]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #48]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #56]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #64]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #72]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #80]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #88]
    add     x5, x5, x1
    ldr     x1, [x29, #104]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #112]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #120]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #128]
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #136]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #144]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #152]
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #160]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #176]
    add     x9, x9, x1
    ldr     x1, [x29, #216]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #224]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #232]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #240]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #256]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #264]
    add     x13, x13, x1
    ldr     x1, [x29, #272]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #288]
    add     x14, x14, x1
    ldr     x1, [x29, #296]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #304]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #312]
    add     x15, x15, x1
    ldr     x1, [x29, #320]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #328]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #336]
    add     x16, x16, x1
    ldr     x1, [x29, #344]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #352]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #360]
    add     x17, x17, x1
    ldr     x1, [x29, #368]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #376]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #384]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #392]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #400]
    add     x2, x2, x1, lsl #3
    sub     x2, x2, x1
    ldr     x1, [x29, #408]
    add     x3, x3, x1
    ldr     x1, [x29, #416]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #424]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #432]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #440]
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #448]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #456]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #464]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #472]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #480]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #488]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #496]
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #504]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #512]
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #520]
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #528]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #536]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #544]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #552]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #560]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #568]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #576]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #584]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #592]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #600]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #608]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #624]
    sub     x12, x12, x1
    ldr     x1, [x29, #632]
    sub     x12, x12, x1
    ldr     x1, [x29, #648]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #656]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #672]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #680]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #696]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #704]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #720]
    add     x16, x16, x1
    ldr     x1, [x29, #728]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #736]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #744]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #752]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    sub     x2, x2, x1
    ldr     x1, [x29, #776]
    sub     x2, x2, x1
    ldr     x1, [x29, #784]
    sub     x2, x2, x1
    ldr     x1, [x29, #792]
    add     x3, x3, x1
    ldr     x1, [x29, #800]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #808]
    add     x3, x3, x1
    ldr     x1, [x29, #816]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #824]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #832]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #840]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #848]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #856]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #864]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #872]
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #880]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #888]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #896]
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #904]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #936]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #944]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #952]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #960]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #968]
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #976]
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #984]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #992]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1000]
    add     x11, x11, x1
    ldr     x1, [x29, #1008]
    add     x12, x12, x1
    ldr     x1, [x29, #1016]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1024]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1032]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1040]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1048]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1056]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1064]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1072]
    sub     x14, x14, x1
    ldr     x1, [x29, #1080]
    add     x15, x15, x1
    ldr     x1, [x29, #1088]
    add     x15, x15, x1
    ldr     x1, [x29, #1096]
    add     x15, x15, x1
    ldr     x1, [x29, #1104]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1112]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1128]
    add     x17, x17, x1
    ldr     x1, [x29, #1136]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    add     x17, x17, x1, lsl #1
    bl      .Lepi_swar4_s4_r0
    add     x0, x24, #32
    bl      .Lpack_dw_tile16_s2
    movz    x2, #36037
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #35238
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #36234
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32637
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #36201
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #34748
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #36048
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32861
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #34935
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32385
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32911
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32922
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #33469
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33229
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32828
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32431
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1
    ldr     x1, [x29, #16]
    sub     x2, x2, x1
    ldr     x1, [x29, #24]
    add     x3, x3, x1
    ldr     x1, [x29, #40]
    sub     x3, x3, x1
    ldr     x1, [x29, #56]
    sub     x4, x4, x1
    ldr     x1, [x29, #72]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #80]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #88]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #96]
    add     x6, x6, x1
    ldr     x1, [x29, #104]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #112]
    sub     x6, x6, x1
    ldr     x1, [x29, #136]
    sub     x7, x7, x1
    ldr     x1, [x29, #144]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #152]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #160]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #168]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #176]
    add     x9, x9, x1, lsl #1
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #184]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #192]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #200]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #208]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #216]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #224]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #232]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #240]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #256]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #264]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #272]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #280]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #288]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #296]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #304]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #328]
    sub     x15, x15, x1
    ldr     x1, [x29, #336]
    add     x16, x16, x1
    ldr     x1, [x29, #344]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #352]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #360]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #368]
    add     x17, x17, x1
    ldr     x1, [x29, #384]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #392]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #400]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #408]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #416]
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #424]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #432]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #440]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #448]
    sub     x4, x4, x1
    ldr     x1, [x29, #464]
    add     x5, x5, x1
    ldr     x1, [x29, #472]
    add     x5, x5, x1
    ldr     x1, [x29, #480]
    sub     x6, x6, x1
    ldr     x1, [x29, #488]
    sub     x6, x6, x1, lsl #2
    ldr     x1, [x29, #496]
    sub     x6, x6, x1, lsl #2
    ldr     x1, [x29, #504]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #512]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #520]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #528]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #536]
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #544]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #552]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #560]
    add     x9, x9, x1, lsl #3
    sub     x9, x9, x1
    ldr     x1, [x29, #568]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #576]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #584]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #592]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #600]
    add     x11, x11, x1
    ldr     x1, [x29, #608]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #616]
    add     x11, x11, x1
    ldr     x1, [x29, #624]
    sub     x12, x12, x1
    ldr     x1, [x29, #632]
    add     x12, x12, x1
    ldr     x1, [x29, #640]
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #648]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #656]
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #680]
    sub     x14, x14, x1
    ldr     x1, [x29, #688]
    sub     x14, x14, x1
    ldr     x1, [x29, #696]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #704]
    add     x15, x15, x1
    ldr     x1, [x29, #712]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #720]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #728]
    add     x16, x16, x1, lsl #3
    sub     x16, x16, x1
    ldr     x1, [x29, #736]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #744]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #752]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #760]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    sub     x2, x2, x1
    ldr     x1, [x29, #776]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #784]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #792]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #800]
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #808]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #816]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #824]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #832]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #840]
    sub     x5, x5, x1
    ldr     x1, [x29, #848]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #856]
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #872]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #880]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #888]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #896]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #904]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #912]
    sub     x8, x8, x1
    ldr     x1, [x29, #920]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #928]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #944]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #952]
    add     x9, x9, x1
    ldr     x1, [x29, #976]
    add     x10, x10, x1
    ldr     x1, [x29, #984]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #992]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1000]
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1016]
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1024]
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1032]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1040]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1048]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1056]
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1064]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1072]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1080]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #1088]
    add     x15, x15, x1
    ldr     x1, [x29, #1096]
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #1104]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1112]
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1128]
    sub     x17, x17, x1
    ldr     x1, [x29, #1136]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #1144]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    bl      .Lepi_swar4_s4_r0
    add     x24, x24, #384
    add     x25, x25, #144
    subs    x23, x23, #1
    b.ne    .Ldw5_x
    add     x24, x24, #576
    subs    x22, x22, #1
    b.ne    .Ldw5_y

    mov     x0, x21
    movz    w1, #144
.Lzero_pw5:
    stp     xzr, xzr, [x0], #16
    subs    w1, w1, #1
    b.ne    .Lzero_pw5
    // === pw5: PW1x1 48->64, 4x4, res=False, shift=4 [100% SWAR-4] ===
    add     x24, x21, #16384
    add     x24, x24, #2112
    add     x25, x21, #448
    mov     x19, #64
    mov     x22, #4
.Lpw5_y:
    mov     x23, #1
.Lpw5_x:
    mov     x2, x24
    add     x3, x2, #48
    add     x4, x3, #48
    add     x5, x4, #48
    mov     x8, x29
    mov     x9, #0
.Lpw5_pack:
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    cmp     x9, #48
    b.ne    .Lpw5_pack
    movz    x2, #32751
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33968
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #31281
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32686
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33716
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33526
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32055
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32405
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #34073
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #33064
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32584
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32207
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #33727
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33344
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32853
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33853
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #8]
    add     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #2
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #2
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #16]
    sub     x3, x3, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #24]
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #32]
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x9, x9, x1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #40]
    sub     x3, x3, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #48]
    add     x2, x2, x1
    sub     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #56]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #64]
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #1
    sub     x11, x11, x1
    add     x14, x14, x1, lsl #2
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #72]
    add     x3, x3, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x3, x3, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #88]
    add     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    sub     x11, x11, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #96]
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #104]
    sub     x6, x6, x1, lsl #1
    sub     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #3
    sub     x16, x16, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #112]
    sub     x3, x3, x1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #2
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #120]
    add     x2, x2, x1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #128]
    sub     x3, x3, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #136]
    sub     x3, x3, x1, lsl #2
    add     x10, x10, x1, lsl #2
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #144]
    sub     x3, x3, x1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x10, x10, x1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #152]
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #160]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #168]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #2
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #184]
    sub     x2, x2, x1, lsl #1
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x12, x12, x1
    add     x13, x13, x1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #192]
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #200]
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #208]
    add     x4, x4, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1
    add     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #216]
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x16, x16, x1
    ldr     x1, [x29, #224]
    add     x4, x4, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #232]
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #240]
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #248]
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #2
    sub     x6, x6, x1
    sub     x8, x8, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #256]
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1
    ldr     x1, [x29, #264]
    add     x5, x5, x1, lsl #1
    add     x9, x9, x1, lsl #3
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1
    ldr     x1, [x29, #272]
    add     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #280]
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    add     x9, x9, x1, lsl #3
    add     x12, x12, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #288]
    sub     x2, x2, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #296]
    sub     x8, x8, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1
    ldr     x1, [x29, #304]
    sub     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #1
    sub     x14, x14, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #312]
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #320]
    add     x2, x2, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1
    sub     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #328]
    add     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1
    ldr     x1, [x29, #336]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #344]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x14, x14, x1, lsl #1
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #352]
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #360]
    sub     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #368]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #376]
    sub     x4, x4, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    add     x11, x11, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    bl      .Lepi_swar4_s4_r0
    movz    x2, #33074
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32720
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32242
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33244
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33077
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33623
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32935
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32931
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32698
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32177
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32359
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #31763
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32565
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33746
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33240
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33535
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #8]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #3
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1
    ldr     x1, [x29, #16]
    add     x3, x3, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #24]
    add     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #32]
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1
    sub     x7, x7, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #40]
    add     x2, x2, x1, lsl #2
    add     x13, x13, x1, lsl #2
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #48]
    sub     x3, x3, x1, lsl #2
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #56]
    add     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #64]
    sub     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #1
    sub     x14, x14, x1
    ldr     x1, [x29, #72]
    sub     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #80]
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x14, x14, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #88]
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #2
    add     x9, x9, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #96]
    add     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #2
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #104]
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #112]
    add     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #120]
    add     x2, x2, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    add     x10, x10, x1
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #128]
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #136]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #144]
    add     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #152]
    sub     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #160]
    sub     x3, x3, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #168]
    sub     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #3
    add     x13, x13, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x2, x2, x1, lsl #3
    sub     x4, x4, x1, lsl #2
    add     x6, x6, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #192]
    add     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #200]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #208]
    sub     x2, x2, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #216]
    sub     x3, x3, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #224]
    sub     x2, x2, x1, lsl #3
    add     x5, x5, x1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    add     x14, x14, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #240]
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #248]
    sub     x6, x6, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #256]
    sub     x2, x2, x1, lsl #2
    sub     x9, x9, x1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #264]
    add     x3, x3, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #272]
    add     x2, x2, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #280]
    add     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #288]
    add     x2, x2, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #296]
    sub     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #304]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #312]
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #320]
    sub     x3, x3, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #328]
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1
    add     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #336]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1
    add     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #344]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #352]
    sub     x3, x3, x1
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #360]
    add     x3, x3, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #368]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #2
    add     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #2
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #376]
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #3
    add     x17, x17, x1, lsl #1
    bl      .Lepi_swar4_s4_r0
    movz    x2, #33430
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32904
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32205
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32384
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32831
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32062
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32969
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33760
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #34409
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32907
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33504
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #30523
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32755
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #31807
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32792
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33519
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    add     x16, x16, x1, lsl #2
    add     x17, x17, x1
    ldr     x1, [x29, #8]
    sub     x3, x3, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #16]
    add     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    add     x11, x11, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #24]
    sub     x2, x2, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #3
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #32]
    add     x3, x3, x1, lsl #2
    add     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x12, x12, x1
    add     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #40]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1
    sub     x8, x8, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #48]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #56]
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #64]
    sub     x4, x4, x1, lsl #2
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #72]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #80]
    add     x2, x2, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #88]
    sub     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x11, x11, x1
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #96]
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #3
    add     x13, x13, x1
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #104]
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #112]
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #120]
    sub     x2, x2, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x14, x14, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #128]
    sub     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #136]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1
    add     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #144]
    sub     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    add     x17, x17, x1
    ldr     x1, [x29, #152]
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #160]
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1
    ldr     x1, [x29, #168]
    sub     x5, x5, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #176]
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x6, x6, x1, lsl #1
    add     x9, x9, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #184]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #192]
    add     x6, x6, x1
    add     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    sub     x17, x17, x1
    ldr     x1, [x29, #200]
    add     x2, x2, x1, lsl #1
    add     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #208]
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #216]
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    sub     x11, x11, x1
    add     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #224]
    add     x2, x2, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    add     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #232]
    add     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #240]
    sub     x2, x2, x1, lsl #2
    add     x4, x4, x1
    add     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #248]
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x7, x7, x1
    sub     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #256]
    add     x4, x4, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #264]
    sub     x2, x2, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #272]
    add     x2, x2, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #280]
    add     x3, x3, x1, lsl #1
    sub     x8, x8, x1
    sub     x9, x9, x1, lsl #1
    sub     x12, x12, x1
    add     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #288]
    add     x2, x2, x1
    sub     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x13, x13, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #296]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #2
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #304]
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #3
    sub     x14, x14, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #312]
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #320]
    sub     x3, x3, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x13, x13, x1, lsl #3
    ldr     x1, [x29, #328]
    sub     x11, x11, x1, lsl #2
    add     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #336]
    sub     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    ldr     x1, [x29, #344]
    add     x6, x6, x1, lsl #1
    add     x10, x10, x1
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #1
    ldr     x1, [x29, #352]
    add     x2, x2, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #360]
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #368]
    sub     x3, x3, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #376]
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    bl      .Lepi_swar4_s4_r0
    movz    x2, #33388
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33766
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #33900
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #31617
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #34171
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #34087
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32368
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33212
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32265
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32221
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #31722
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32910
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #34340
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32543
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #31817
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #33005
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #8]
    add     x2, x2, x1, lsl #1
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #16]
    add     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x9, x9, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #24]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x14, x14, x1
    add     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #32]
    sub     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #40]
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #48]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #56]
    sub     x6, x6, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x13, x13, x1, lsl #1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #64]
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #72]
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x6, x6, x1, lsl #2
    add     x7, x7, x1
    add     x8, x8, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #80]
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #88]
    add     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #96]
    sub     x6, x6, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1
    sub     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #104]
    sub     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    sub     x6, x6, x1
    sub     x9, x9, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #112]
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #120]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x15, x15, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #128]
    add     x6, x6, x1, lsl #1
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #136]
    sub     x4, x4, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #144]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #152]
    sub     x3, x3, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #160]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #1
    add     x12, x12, x1, lsl #2
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #168]
    sub     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #176]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1
    sub     x7, x7, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #184]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #192]
    sub     x5, x5, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x16, x16, x1
    ldr     x1, [x29, #200]
    sub     x2, x2, x1
    sub     x4, x4, x1, lsl #1
    add     x8, x8, x1
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x12, x12, x1, lsl #1
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #208]
    sub     x3, x3, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    sub     x10, x10, x1
    sub     x11, x11, x1, lsl #2
    add     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #1
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #216]
    sub     x2, x2, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    sub     x5, x5, x1
    sub     x6, x6, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #224]
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #1
    add     x9, x9, x1, lsl #2
    add     x11, x11, x1, lsl #1
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #232]
    sub     x5, x5, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x13, x13, x1, lsl #2
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #240]
    add     x2, x2, x1, lsl #2
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #1
    add     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #2
    add     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #248]
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #256]
    add     x2, x2, x1, lsl #2
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x9, x9, x1, lsl #2
    add     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #264]
    add     x2, x2, x1, lsl #1
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #2
    add     x10, x10, x1
    sub     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    add     x17, x17, x1
    ldr     x1, [x29, #272]
    sub     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #280]
    add     x4, x4, x1, lsl #1
    sub     x5, x5, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    add     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #288]
    add     x3, x3, x1, lsl #2
    sub     x4, x4, x1
    add     x7, x7, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x13, x13, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #296]
    sub     x3, x3, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x7, x7, x1
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1
    sub     x11, x11, x1, lsl #1
    sub     x15, x15, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #304]
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    add     x10, x10, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #312]
    add     x2, x2, x1, lsl #2
    add     x4, x4, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #320]
    add     x3, x3, x1
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    add     x12, x12, x1
    add     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #328]
    sub     x2, x2, x1, lsl #1
    add     x6, x6, x1, lsl #3
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #336]
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1
    sub     x9, x9, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #344]
    add     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #1
    sub     x9, x9, x1, lsl #1
    add     x13, x13, x1, lsl #1
    sub     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #352]
    add     x5, x5, x1, lsl #1
    sub     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #360]
    sub     x2, x2, x1, lsl #1
    add     x6, x6, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #368]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #1
    add     x7, x7, x1, lsl #1
    sub     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #1
    add     x9, x9, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #376]
    sub     x2, x2, x1, lsl #2
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #1
    add     x10, x10, x1, lsl #3
    add     x13, x13, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    bl      .Lepi_swar4_s4_r0
    add     x24, x24, #192
    add     x25, x25, #192
    subs    x23, x23, #1
    b.ne    .Lpw5_x
    add     x25, x25, #128
    subs    x22, x22, #1
    b.ne    .Lpw5_y

    // === dw6: DW3x3 64ch, 4x4->s1->4x4, shift=3 [PACKED SWAR-4] ===
    mov     x24, x21
    add     x25, x21, #16384
    add     x25, x25, #2112
    mov     x19, #64
    movz    w20, #384
    mov     x22, #4
.Ldw6_y:
    mov     x23, #1
.Ldw6_x:
    mov     x0, x24
    bl      .Lpack_dw_tile16_s1
    movz    x2, #33680
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32765
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #33530
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32737
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32677
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33621
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32902
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32587
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32839
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32309
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32774
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #33807
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32434
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32511
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32713
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32644
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1
    ldr     x1, [x29, #16]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #24]
    add     x3, x3, x1, lsl #3
    ldr     x1, [x29, #32]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #40]
    add     x3, x3, x1, lsl #3
    ldr     x1, [x29, #48]
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #56]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #64]
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #72]
    add     x5, x5, x1, lsl #3
    sub     x5, x5, x1
    ldr     x1, [x29, #80]
    add     x5, x5, x1, lsl #1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #88]
    add     x5, x5, x1, lsl #3
    ldr     x1, [x29, #96]
    sub     x6, x6, x1, lsl #2
    ldr     x1, [x29, #104]
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #112]
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    ldr     x1, [x29, #120]
    add     x7, x7, x1
    ldr     x1, [x29, #128]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #136]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #144]
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #152]
    sub     x8, x8, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #160]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #168]
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #176]
    sub     x9, x9, x1
    ldr     x1, [x29, #184]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #200]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #208]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #216]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #224]
    sub     x11, x11, x1, lsl #3
    add     x11, x11, x1
    ldr     x1, [x29, #232]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #240]
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #248]
    add     x12, x12, x1, lsl #3
    sub     x12, x12, x1
    ldr     x1, [x29, #256]
    add     x12, x12, x1, lsl #3
    sub     x12, x12, x1
    ldr     x1, [x29, #264]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #272]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #280]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #288]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #296]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #304]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #312]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #320]
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #328]
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #336]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #344]
    add     x16, x16, x1, lsl #3
    sub     x16, x16, x1
    ldr     x1, [x29, #352]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #360]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #368]
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #376]
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #384]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #392]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #400]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #408]
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #416]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #424]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #432]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #440]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #448]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #456]
    add     x5, x5, x1, lsl #3
    ldr     x1, [x29, #464]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #472]
    add     x5, x5, x1, lsl #3
    ldr     x1, [x29, #480]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #488]
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #496]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #504]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #512]
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #520]
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #528]
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #536]
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #544]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #552]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #568]
    add     x9, x9, x1, lsl #1
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #576]
    add     x10, x10, x1, lsl #3
    ldr     x1, [x29, #584]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #592]
    sub     x10, x10, x1, lsl #3
    ldr     x1, [x29, #600]
    sub     x11, x11, x1, lsl #2
    ldr     x1, [x29, #608]
    add     x11, x11, x1, lsl #3
    ldr     x1, [x29, #616]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #1
    ldr     x1, [x29, #624]
    add     x12, x12, x1, lsl #3
    sub     x12, x12, x1
    ldr     x1, [x29, #632]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #640]
    add     x12, x12, x1, lsl #3
    sub     x12, x12, x1
    ldr     x1, [x29, #648]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #656]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #664]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #672]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #680]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #688]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #696]
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #704]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #720]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #728]
    add     x16, x16, x1, lsl #3
    sub     x16, x16, x1
    ldr     x1, [x29, #736]
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #744]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #752]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    add     x17, x17, x1, lsl #3
    sub     x17, x17, x1
    ldr     x1, [x29, #768]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #776]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #784]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #792]
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #800]
    sub     x3, x3, x1
    ldr     x1, [x29, #808]
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #816]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #824]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #832]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #840]
    sub     x5, x5, x1, lsl #3
    ldr     x1, [x29, #848]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #856]
    sub     x5, x5, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #864]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #872]
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #880]
    add     x6, x6, x1, lsl #3
    sub     x6, x6, x1
    ldr     x1, [x29, #896]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #904]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #912]
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #920]
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #928]
    add     x8, x8, x1, lsl #3
    sub     x8, x8, x1
    ldr     x1, [x29, #936]
    sub     x9, x9, x1, lsl #3
    add     x9, x9, x1
    ldr     x1, [x29, #944]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #952]
    add     x9, x9, x1, lsl #3
    ldr     x1, [x29, #960]
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #968]
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #976]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #984]
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    ldr     x1, [x29, #1000]
    sub     x11, x11, x1, lsl #3
    ldr     x1, [x29, #1008]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1016]
    sub     x12, x12, x1, lsl #3
    ldr     x1, [x29, #1024]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1032]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1
    ldr     x1, [x29, #1048]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1056]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1064]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #1072]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1080]
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1088]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #1096]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #1112]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1120]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1128]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1136]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1144]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    bl      .Lepi_swar4_s3_r0
    add     x0, x24, #16
    bl      .Lpack_dw_tile16_s1
    movz    x2, #32745
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32605
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32371
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32489
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32351
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32784
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #33091
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32646
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32724
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32770
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32511
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #34042
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #33751
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32933
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33688
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32575
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #8]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #16]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #24]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #32]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #40]
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #48]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #56]
    add     x4, x4, x1, lsl #1
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #64]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #72]
    add     x5, x5, x1, lsl #3
    sub     x5, x5, x1
    ldr     x1, [x29, #80]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #88]
    add     x5, x5, x1, lsl #3
    sub     x5, x5, x1
    ldr     x1, [x29, #96]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #104]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #112]
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #120]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #128]
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #136]
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #144]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #152]
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #160]
    add     x8, x8, x1, lsl #3
    sub     x8, x8, x1
    ldr     x1, [x29, #168]
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #176]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x9, x9, x1
    ldr     x1, [x29, #192]
    add     x10, x10, x1
    ldr     x1, [x29, #200]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #208]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #224]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #232]
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #240]
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #248]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #256]
    add     x12, x12, x1
    ldr     x1, [x29, #264]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #272]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #280]
    sub     x13, x13, x1, lsl #1
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #296]
    sub     x14, x14, x1
    ldr     x1, [x29, #304]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #312]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #320]
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #328]
    add     x15, x15, x1, lsl #3
    sub     x15, x15, x1
    ldr     x1, [x29, #336]
    sub     x16, x16, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #344]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #352]
    sub     x16, x16, x1, lsl #3
    add     x16, x16, x1
    ldr     x1, [x29, #360]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #368]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #376]
    add     x17, x17, x1, lsl #3
    sub     x17, x17, x1
    ldr     x1, [x29, #392]
    add     x2, x2, x1
    ldr     x1, [x29, #400]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #408]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #416]
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #424]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #432]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #440]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #1
    ldr     x1, [x29, #448]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #456]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #464]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #472]
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #480]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #488]
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #496]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #504]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #512]
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #520]
    add     x7, x7, x1, lsl #3
    sub     x7, x7, x1
    ldr     x1, [x29, #528]
    sub     x8, x8, x1
    ldr     x1, [x29, #536]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #544]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #1
    ldr     x1, [x29, #552]
    sub     x9, x9, x1, lsl #3
    add     x9, x9, x1
    ldr     x1, [x29, #560]
    add     x9, x9, x1, lsl #1
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #568]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #576]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #584]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #592]
    add     x10, x10, x1, lsl #3
    sub     x10, x10, x1
    ldr     x1, [x29, #600]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #608]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #3
    ldr     x1, [x29, #624]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #632]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #640]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #648]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #656]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #672]
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #680]
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #688]
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #696]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #704]
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #720]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #728]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #736]
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #744]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #752]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    add     x2, x2, x1, lsl #1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #776]
    add     x2, x2, x1, lsl #3
    sub     x2, x2, x1
    ldr     x1, [x29, #784]
    add     x2, x2, x1, lsl #3
    ldr     x1, [x29, #792]
    sub     x3, x3, x1, lsl #3
    add     x3, x3, x1
    ldr     x1, [x29, #800]
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #808]
    add     x3, x3, x1, lsl #3
    sub     x3, x3, x1
    ldr     x1, [x29, #816]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #824]
    add     x4, x4, x1
    ldr     x1, [x29, #832]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #848]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #864]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #872]
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #880]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #888]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #896]
    sub     x7, x7, x1
    ldr     x1, [x29, #904]
    add     x7, x7, x1, lsl #1
    ldr     x1, [x29, #912]
    sub     x8, x8, x1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #920]
    sub     x8, x8, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #928]
    sub     x8, x8, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #936]
    sub     x9, x9, x1, lsl #3
    ldr     x1, [x29, #944]
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #952]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #960]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #968]
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #976]
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #984]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #992]
    add     x11, x11, x1
    ldr     x1, [x29, #1000]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1016]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1024]
    add     x12, x12, x1
    add     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1032]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1048]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1056]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1064]
    sub     x14, x14, x1, lsl #3
    add     x14, x14, x1
    ldr     x1, [x29, #1072]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1080]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1096]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #1104]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1112]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1120]
    sub     x16, x16, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1128]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #1136]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #1144]
    add     x17, x17, x1, lsl #3
    sub     x17, x17, x1
    bl      .Lepi_swar4_s3_r0
    add     x0, x24, #32
    bl      .Lpack_dw_tile16_s1
    movz    x2, #32332
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32523
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #33436
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32768
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33365
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32633
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32547
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #33489
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #33387
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32419
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32892
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32715
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32631
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32864
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32379
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32848
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1, lsl #3
    add     x2, x2, x1
    ldr     x1, [x29, #16]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #24]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #32]
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #40]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #48]
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #56]
    add     x4, x4, x1, lsl #3
    sub     x4, x4, x1
    ldr     x1, [x29, #64]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #72]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #80]
    add     x5, x5, x1, lsl #3
    sub     x5, x5, x1
    ldr     x1, [x29, #88]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #104]
    add     x6, x6, x1, lsl #3
    ldr     x1, [x29, #112]
    add     x6, x6, x1
    add     x6, x6, x1, lsl #1
    ldr     x1, [x29, #120]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #128]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #136]
    sub     x7, x7, x1, lsl #3
    add     x7, x7, x1
    ldr     x1, [x29, #144]
    sub     x8, x8, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    ldr     x1, [x29, #152]
    add     x8, x8, x1
    ldr     x1, [x29, #168]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #176]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #184]
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #192]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #200]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #208]
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #216]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    ldr     x1, [x29, #224]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #232]
    sub     x11, x11, x1
    sub     x11, x11, x1, lsl #2
    ldr     x1, [x29, #240]
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #248]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #272]
    add     x13, x13, x1, lsl #1
    ldr     x1, [x29, #288]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #296]
    add     x14, x14, x1, lsl #1
    ldr     x1, [x29, #304]
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #312]
    add     x15, x15, x1, lsl #1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #320]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #328]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #336]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #344]
    sub     x16, x16, x1
    ldr     x1, [x29, #352]
    sub     x16, x16, x1
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #360]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #368]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #376]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #384]
    add     x2, x2, x1
    ldr     x1, [x29, #392]
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #400]
    add     x2, x2, x1
    ldr     x1, [x29, #408]
    add     x3, x3, x1
    ldr     x1, [x29, #416]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #424]
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #432]
    add     x4, x4, x1
    ldr     x1, [x29, #440]
    add     x4, x4, x1, lsl #3
    sub     x4, x4, x1
    ldr     x1, [x29, #448]
    add     x4, x4, x1
    add     x4, x4, x1, lsl #2
    ldr     x1, [x29, #456]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #464]
    add     x5, x5, x1, lsl #1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #472]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #480]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #496]
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #504]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #512]
    add     x7, x7, x1
    add     x7, x7, x1, lsl #2
    ldr     x1, [x29, #520]
    add     x7, x7, x1, lsl #3
    sub     x7, x7, x1
    ldr     x1, [x29, #528]
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #536]
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #544]
    add     x8, x8, x1, lsl #3
    sub     x8, x8, x1
    ldr     x1, [x29, #552]
    sub     x9, x9, x1
    ldr     x1, [x29, #560]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #1
    ldr     x1, [x29, #568]
    sub     x9, x9, x1
    sub     x9, x9, x1, lsl #2
    ldr     x1, [x29, #576]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #592]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #600]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #608]
    add     x11, x11, x1, lsl #3
    ldr     x1, [x29, #616]
    add     x11, x11, x1
    ldr     x1, [x29, #624]
    add     x12, x12, x1, lsl #3
    sub     x12, x12, x1
    ldr     x1, [x29, #632]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #640]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #648]
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #656]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #664]
    add     x13, x13, x1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #672]
    add     x14, x14, x1, lsl #1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #680]
    add     x14, x14, x1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #688]
    add     x14, x14, x1, lsl #3
    sub     x14, x14, x1
    ldr     x1, [x29, #696]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #1
    ldr     x1, [x29, #704]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #712]
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #720]
    add     x16, x16, x1
    ldr     x1, [x29, #736]
    add     x16, x16, x1
    ldr     x1, [x29, #744]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #752]
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #760]
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #776]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #784]
    add     x2, x2, x1, lsl #1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #792]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #800]
    add     x3, x3, x1, lsl #3
    ldr     x1, [x29, #808]
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #816]
    sub     x4, x4, x1, lsl #3
    add     x4, x4, x1
    ldr     x1, [x29, #824]
    sub     x4, x4, x1
    ldr     x1, [x29, #832]
    sub     x4, x4, x1, lsl #3
    ldr     x1, [x29, #840]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #848]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #856]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #1
    ldr     x1, [x29, #864]
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    ldr     x1, [x29, #872]
    sub     x6, x6, x1
    ldr     x1, [x29, #880]
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    ldr     x1, [x29, #904]
    sub     x7, x7, x1
    ldr     x1, [x29, #912]
    add     x8, x8, x1, lsl #3
    ldr     x1, [x29, #920]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #928]
    add     x8, x8, x1, lsl #3
    ldr     x1, [x29, #944]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #952]
    sub     x9, x9, x1
    ldr     x1, [x29, #968]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #1
    ldr     x1, [x29, #976]
    add     x10, x10, x1
    ldr     x1, [x29, #984]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #992]
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #1000]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #1008]
    add     x12, x12, x1, lsl #3
    sub     x12, x12, x1
    ldr     x1, [x29, #1016]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1024]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #1032]
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1048]
    add     x13, x13, x1, lsl #1
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1056]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1064]
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1072]
    add     x14, x14, x1, lsl #3
    ldr     x1, [x29, #1080]
    sub     x15, x15, x1
    ldr     x1, [x29, #1088]
    sub     x15, x15, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #1096]
    add     x15, x15, x1
    ldr     x1, [x29, #1104]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1112]
    add     x16, x16, x1, lsl #3
    sub     x16, x16, x1
    ldr     x1, [x29, #1120]
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #1128]
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #1136]
    sub     x17, x17, x1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #1144]
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    bl      .Lepi_swar4_s3_r0
    add     x0, x24, #48
    bl      .Lpack_dw_tile16_s1
    movz    x2, #32762
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32761
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #34099
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #32471
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #32482
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #33386
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #32431
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32269
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32888
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #33151
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #33550
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #33668
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32761
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #32491
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32776
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #32601
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1, lsl #3
    add     x2, x2, x1
    ldr     x1, [x29, #8]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #16]
    add     x2, x2, x1, lsl #1
    ldr     x1, [x29, #24]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #32]
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #40]
    sub     x3, x3, x1, lsl #2
    ldr     x1, [x29, #48]
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #56]
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #64]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #72]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #1
    ldr     x1, [x29, #80]
    sub     x5, x5, x1
    sub     x5, x5, x1, lsl #2
    ldr     x1, [x29, #88]
    sub     x5, x5, x1, lsl #3
    ldr     x1, [x29, #96]
    sub     x6, x6, x1
    ldr     x1, [x29, #104]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #112]
    sub     x6, x6, x1
    sub     x6, x6, x1, lsl #1
    ldr     x1, [x29, #120]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #128]
    sub     x7, x7, x1
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #144]
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #152]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #160]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #168]
    add     x9, x9, x1
    ldr     x1, [x29, #176]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #184]
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #192]
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #200]
    add     x10, x10, x1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #208]
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    ldr     x1, [x29, #216]
    add     x11, x11, x1
    ldr     x1, [x29, #224]
    add     x11, x11, x1, lsl #1
    ldr     x1, [x29, #232]
    add     x11, x11, x1
    ldr     x1, [x29, #240]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #248]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #256]
    sub     x12, x12, x1, lsl #1
    ldr     x1, [x29, #264]
    add     x13, x13, x1
    ldr     x1, [x29, #272]
    sub     x13, x13, x1
    ldr     x1, [x29, #288]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #296]
    sub     x14, x14, x1, lsl #3
    add     x14, x14, x1
    ldr     x1, [x29, #304]
    sub     x14, x14, x1, lsl #3
    add     x14, x14, x1
    ldr     x1, [x29, #312]
    sub     x15, x15, x1
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #320]
    sub     x15, x15, x1, lsl #1
    ldr     x1, [x29, #328]
    sub     x15, x15, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #336]
    add     x16, x16, x1, lsl #1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #344]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #352]
    add     x16, x16, x1, lsl #3
    sub     x16, x16, x1
    ldr     x1, [x29, #360]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #368]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #376]
    add     x17, x17, x1, lsl #1
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #384]
    sub     x2, x2, x1, lsl #2
    ldr     x1, [x29, #392]
    sub     x2, x2, x1
    sub     x2, x2, x1, lsl #1
    ldr     x1, [x29, #400]
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #408]
    sub     x3, x3, x1, lsl #3
    add     x3, x3, x1
    ldr     x1, [x29, #416]
    sub     x3, x3, x1
    sub     x3, x3, x1, lsl #1
    ldr     x1, [x29, #424]
    add     x3, x3, x1
    add     x3, x3, x1, lsl #1
    ldr     x1, [x29, #432]
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #440]
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #448]
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #456]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #464]
    add     x5, x5, x1
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #472]
    add     x5, x5, x1, lsl #3
    ldr     x1, [x29, #480]
    add     x6, x6, x1
    ldr     x1, [x29, #488]
    sub     x6, x6, x1, lsl #2
    ldr     x1, [x29, #504]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #512]
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #520]
    sub     x7, x7, x1, lsl #1
    ldr     x1, [x29, #528]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #536]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #544]
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #552]
    add     x9, x9, x1, lsl #3
    ldr     x1, [x29, #560]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #568]
    add     x9, x9, x1, lsl #3
    ldr     x1, [x29, #576]
    sub     x10, x10, x1
    ldr     x1, [x29, #584]
    sub     x10, x10, x1
    ldr     x1, [x29, #592]
    sub     x10, x10, x1, lsl #1
    ldr     x1, [x29, #600]
    add     x11, x11, x1, lsl #3
    sub     x11, x11, x1
    ldr     x1, [x29, #608]
    add     x11, x11, x1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #616]
    add     x11, x11, x1, lsl #3
    ldr     x1, [x29, #624]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #632]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #640]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #648]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #656]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #664]
    sub     x13, x13, x1, lsl #3
    add     x13, x13, x1
    ldr     x1, [x29, #672]
    add     x14, x14, x1, lsl #1
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #680]
    add     x14, x14, x1, lsl #3
    sub     x14, x14, x1
    ldr     x1, [x29, #688]
    add     x14, x14, x1, lsl #3
    sub     x14, x14, x1
    ldr     x1, [x29, #696]
    add     x15, x15, x1
    ldr     x1, [x29, #704]
    sub     x15, x15, x1
    ldr     x1, [x29, #720]
    add     x16, x16, x1
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #728]
    sub     x16, x16, x1
    ldr     x1, [x29, #736]
    add     x16, x16, x1, lsl #3
    sub     x16, x16, x1
    ldr     x1, [x29, #744]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #752]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #760]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #768]
    add     x2, x2, x1, lsl #3
    ldr     x1, [x29, #776]
    add     x2, x2, x1
    add     x2, x2, x1, lsl #2
    ldr     x1, [x29, #784]
    sub     x2, x2, x1, lsl #3
    add     x2, x2, x1
    ldr     x1, [x29, #792]
    add     x3, x3, x1, lsl #3
    sub     x3, x3, x1
    ldr     x1, [x29, #800]
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    ldr     x1, [x29, #808]
    add     x3, x3, x1, lsl #3
    sub     x3, x3, x1
    ldr     x1, [x29, #816]
    sub     x4, x4, x1
    sub     x4, x4, x1, lsl #1
    ldr     x1, [x29, #824]
    sub     x4, x4, x1, lsl #3
    add     x4, x4, x1
    ldr     x1, [x29, #832]
    sub     x4, x4, x1, lsl #2
    ldr     x1, [x29, #840]
    add     x5, x5, x1, lsl #3
    sub     x5, x5, x1
    ldr     x1, [x29, #848]
    add     x5, x5, x1, lsl #2
    ldr     x1, [x29, #856]
    add     x5, x5, x1, lsl #3
    ldr     x1, [x29, #864]
    add     x6, x6, x1, lsl #3
    ldr     x1, [x29, #872]
    add     x6, x6, x1, lsl #1
    add     x6, x6, x1, lsl #2
    ldr     x1, [x29, #880]
    add     x6, x6, x1, lsl #3
    ldr     x1, [x29, #888]
    add     x7, x7, x1
    ldr     x1, [x29, #896]
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    ldr     x1, [x29, #912]
    add     x8, x8, x1
    ldr     x1, [x29, #920]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #2
    ldr     x1, [x29, #928]
    add     x8, x8, x1
    add     x8, x8, x1, lsl #1
    ldr     x1, [x29, #936]
    add     x9, x9, x1, lsl #3
    sub     x9, x9, x1
    ldr     x1, [x29, #944]
    add     x9, x9, x1
    add     x9, x9, x1, lsl #1
    ldr     x1, [x29, #952]
    add     x9, x9, x1, lsl #3
    ldr     x1, [x29, #960]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #968]
    sub     x10, x10, x1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #976]
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #984]
    add     x11, x11, x1, lsl #3
    sub     x11, x11, x1
    ldr     x1, [x29, #992]
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #1000]
    add     x11, x11, x1, lsl #3
    ldr     x1, [x29, #1008]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1016]
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1024]
    sub     x12, x12, x1
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #1032]
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1040]
    sub     x13, x13, x1
    sub     x13, x13, x1, lsl #1
    ldr     x1, [x29, #1048]
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #1056]
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1064]
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1072]
    sub     x14, x14, x1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #1080]
    add     x15, x15, x1, lsl #3
    sub     x15, x15, x1
    ldr     x1, [x29, #1088]
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #1096]
    add     x15, x15, x1
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #1104]
    add     x16, x16, x1, lsl #1
    ldr     x1, [x29, #1112]
    sub     x16, x16, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #1120]
    sub     x16, x16, x1
    ldr     x1, [x29, #1128]
    add     x17, x17, x1, lsl #1
    ldr     x1, [x29, #1136]
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #1144]
    add     x17, x17, x1
    add     x17, x17, x1, lsl #1
    bl      .Lepi_swar4_s3_r0
    add     x24, x24, #256
    add     x25, x25, #192
    subs    x23, x23, #1
    b.ne    .Ldw6_x
    add     x24, x24, #128
    subs    x22, x22, #1
    b.ne    .Ldw6_y

    // === pw6: PW1x1 64->64, 4x4, res=True, shift=3 [100% SWAR-4] ===
    add     x24, x21, #16384
    add     x24, x24, #2112
    add     x25, x21, #448
    mov     x19, #64
    mov     x22, #4
.Lpw6_y:
    mov     x23, #1
.Lpw6_x:
    mov     x2, x24
    add     x3, x2, #64
    add     x4, x3, #64
    add     x5, x4, #64
    mov     x8, x29
    mov     x9, #0
.Lpw6_pack:
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    ldrb    w6, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x6, x6, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x6, x6, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x6, x6, x0, lsl #48
    add     x9, x9, #1
    ldrb    w7, [x2, x9]
    ldrb    w0, [x3, x9]
    orr     x7, x7, x0, lsl #16
    ldrb    w0, [x4, x9]
    orr     x7, x7, x0, lsl #32
    ldrb    w0, [x5, x9]
    orr     x7, x7, x0, lsl #48
    add     x9, x9, #1
    stp     x6, x7, [x8], #16
    cmp     x9, #64
    b.ne    .Lpw6_pack
    movz    x2, #33662
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #33513
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #29949
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #33481
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33786
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #28964
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #36352
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #34257
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #35185
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #29486
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32974
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #34572
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #33289
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33555
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #33806
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #35822
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    ldr     x1, [x29, #8]
    sub     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #16]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #1
    add     x7, x7, x1, lsl #3
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #24]
    sub     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #3
    sub     x12, x12, x1
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #32]
    sub     x2, x2, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #40]
    sub     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #1
    sub     x10, x10, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #48]
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x14, x14, x1, lsl #3
    ldr     x1, [x29, #56]
    add     x2, x2, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #64]
    sub     x2, x2, x1, lsl #3
    add     x9, x9, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #72]
    add     x3, x3, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #80]
    add     x5, x5, x1, lsl #3
    add     x6, x6, x1, lsl #2
    add     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #2
    add     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #88]
    sub     x2, x2, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #96]
    add     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #104]
    add     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #112]
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #120]
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #2
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #128]
    sub     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #3
    add     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #136]
    sub     x2, x2, x1, lsl #2
    add     x4, x4, x1, lsl #2
    add     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x16, x16, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #144]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x13, x13, x1, lsl #2
    ldr     x1, [x29, #152]
    add     x2, x2, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x13, x13, x1, lsl #3
    ldr     x1, [x29, #160]
    sub     x2, x2, x1, lsl #3
    add     x8, x8, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #168]
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #176]
    add     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #184]
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #192]
    sub     x7, x7, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #200]
    sub     x2, x2, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #1
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #3
    add     x16, x16, x1
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #208]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #216]
    sub     x3, x3, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #224]
    add     x4, x4, x1, lsl #3
    add     x7, x7, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #232]
    add     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #240]
    sub     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #248]
    add     x4, x4, x1, lsl #2
    add     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #256]
    sub     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    ldr     x1, [x29, #264]
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #272]
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    ldr     x1, [x29, #280]
    sub     x2, x2, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #288]
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #296]
    add     x2, x2, x1
    sub     x4, x4, x1, lsl #1
    add     x10, x10, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #304]
    sub     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #3
    sub     x7, x7, x1, lsl #1
    sub     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    ldr     x1, [x29, #312]
    sub     x2, x2, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #320]
    add     x2, x2, x1, lsl #1
    add     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #2
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #328]
    sub     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x9, x9, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #336]
    sub     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #3
    add     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #344]
    add     x3, x3, x1, lsl #2
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #352]
    sub     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #3
    ldr     x1, [x29, #360]
    add     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    ldr     x1, [x29, #368]
    sub     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #376]
    add     x3, x3, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #384]
    add     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #1
    add     x8, x8, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    ldr     x1, [x29, #392]
    add     x2, x2, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #400]
    add     x3, x3, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #408]
    sub     x5, x5, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #2
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #416]
    sub     x2, x2, x1, lsl #2
    sub     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #3
    ldr     x1, [x29, #424]
    sub     x2, x2, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #432]
    sub     x3, x3, x1, lsl #3
    add     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #440]
    sub     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x14, x14, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #448]
    add     x4, x4, x1, lsl #1
    add     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #456]
    add     x4, x4, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #464]
    add     x2, x2, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #472]
    add     x2, x2, x1, lsl #2
    add     x7, x7, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #480]
    sub     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #1
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1
    ldr     x1, [x29, #488]
    sub     x3, x3, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x10, x10, x1
    add     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #496]
    add     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    add     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #504]
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    bl      .Lepi_swar4_s3_r1
    movz    x2, #33850
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #32960
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #36159
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #35277
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #35019
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #30044
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #30916
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #31288
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32643
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #32495
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #29947
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #32032
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #38560
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #33602
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32871
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #31978
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    add     x6, x6, x1, lsl #1
    add     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #8]
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    ldr     x1, [x29, #16]
    add     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #3
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #24]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x14, x14, x1, lsl #1
    add     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #32]
    add     x5, x5, x1, lsl #3
    add     x6, x6, x1, lsl #3
    add     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #40]
    sub     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x13, x13, x1, lsl #3
    ldr     x1, [x29, #48]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    add     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #56]
    sub     x8, x8, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #64]
    add     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #72]
    sub     x2, x2, x1, lsl #3
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #80]
    sub     x4, x4, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #88]
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    ldr     x1, [x29, #96]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #1
    sub     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #104]
    add     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    add     x8, x8, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #112]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #120]
    add     x5, x5, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #128]
    add     x2, x2, x1, lsl #2
    add     x7, x7, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x17, x17, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #136]
    add     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #1
    add     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #144]
    sub     x2, x2, x1, lsl #3
    add     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #152]
    sub     x8, x8, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #160]
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #3
    ldr     x1, [x29, #168]
    sub     x2, x2, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #2
    add     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #2
    ldr     x1, [x29, #176]
    sub     x5, x5, x1, lsl #3
    add     x9, x9, x1, lsl #2
    add     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #184]
    sub     x6, x6, x1, lsl #3
    add     x8, x8, x1, lsl #3
    add     x10, x10, x1
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #192]
    add     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #200]
    add     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #3
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #208]
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #1
    sub     x6, x6, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #216]
    sub     x2, x2, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #224]
    add     x6, x6, x1, lsl #2
    sub     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    ldr     x1, [x29, #232]
    add     x7, x7, x1, lsl #3
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    add     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #240]
    sub     x7, x7, x1, lsl #3
    add     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #248]
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    sub     x14, x14, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #256]
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    add     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #264]
    add     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #272]
    add     x5, x5, x1, lsl #3
    add     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #3
    add     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #280]
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #288]
    sub     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #2
    ldr     x1, [x29, #296]
    add     x5, x5, x1, lsl #2
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    ldr     x1, [x29, #304]
    add     x2, x2, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    add     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #312]
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #3
    ldr     x1, [x29, #320]
    add     x3, x3, x1, lsl #1
    sub     x4, x4, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #1
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #328]
    sub     x13, x13, x1, lsl #2
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #336]
    add     x6, x6, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #344]
    sub     x4, x4, x1, lsl #2
    add     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #352]
    add     x2, x2, x1, lsl #1
    add     x4, x4, x1, lsl #3
    add     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #360]
    sub     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #3
    ldr     x1, [x29, #368]
    add     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    add     x6, x6, x1, lsl #1
    add     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #376]
    add     x4, x4, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #384]
    add     x4, x4, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #392]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #400]
    sub     x8, x8, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #408]
    add     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #416]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #424]
    add     x8, x8, x1, lsl #1
    add     x8, x8, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #432]
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #440]
    sub     x6, x6, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #448]
    add     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #3
    add     x8, x8, x1, lsl #3
    add     x11, x11, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #456]
    sub     x2, x2, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #464]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #2
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #472]
    add     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #480]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #488]
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #496]
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #504]
    add     x2, x2, x1, lsl #2
    add     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #1
    sub     x11, x11, x1, lsl #2
    sub     x15, x15, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    bl      .Lepi_swar4_s3_r1
    movz    x2, #31882
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #36266
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #34023
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #29496
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #34385
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #32450
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #35510
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #32965
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32415
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #30254
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #35537
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #31100
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #32481
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #30757
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #31541
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #34574
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x2, x2, x1, lsl #3
    add     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #8]
    sub     x3, x3, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #16]
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    ldr     x1, [x29, #24]
    add     x2, x2, x1, lsl #1
    add     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x12, x12, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #32]
    sub     x6, x6, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    add     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #1
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #40]
    sub     x14, x14, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #48]
    sub     x7, x7, x1
    add     x8, x8, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #56]
    add     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #2
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    ldr     x1, [x29, #64]
    add     x2, x2, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    ldr     x1, [x29, #72]
    add     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #2
    add     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #80]
    add     x2, x2, x1, lsl #3
    add     x4, x4, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #88]
    sub     x2, x2, x1, lsl #1
    add     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #96]
    add     x2, x2, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #104]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    add     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #1
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #112]
    sub     x4, x4, x1, lsl #3
    add     x7, x7, x1, lsl #1
    add     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #120]
    sub     x5, x5, x1, lsl #3
    add     x9, x9, x1, lsl #2
    ldr     x1, [x29, #128]
    add     x2, x2, x1, lsl #3
    add     x4, x4, x1, lsl #1
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #136]
    add     x3, x3, x1, lsl #2
    sub     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #144]
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #152]
    add     x7, x7, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    ldr     x1, [x29, #160]
    sub     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #1
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #168]
    add     x2, x2, x1, lsl #3
    add     x5, x5, x1, lsl #3
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #176]
    sub     x2, x2, x1, lsl #3
    add     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #184]
    add     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #192]
    add     x2, x2, x1, lsl #3
    add     x13, x13, x1, lsl #1
    sub     x15, x15, x1, lsl #1
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #200]
    sub     x3, x3, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #208]
    add     x3, x3, x1, lsl #2
    sub     x7, x7, x1, lsl #2
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    ldr     x1, [x29, #216]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    add     x7, x7, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #2
    ldr     x1, [x29, #224]
    add     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #2
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #1
    add     x12, x12, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #232]
    add     x2, x2, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #240]
    add     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #2
    ldr     x1, [x29, #248]
    sub     x2, x2, x1, lsl #1
    sub     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #3
    add     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #1
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #256]
    sub     x4, x4, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #264]
    add     x2, x2, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #272]
    add     x5, x5, x1, lsl #3
    add     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #2
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #280]
    sub     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    add     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #2
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #288]
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #296]
    add     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #304]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #312]
    sub     x3, x3, x1, lsl #1
    sub     x3, x3, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    add     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #320]
    sub     x4, x4, x1, lsl #3
    add     x8, x8, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #1
    ldr     x1, [x29, #328]
    sub     x3, x3, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #336]
    add     x5, x5, x1, lsl #2
    add     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    add     x13, x13, x1, lsl #3
    ldr     x1, [x29, #344]
    add     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #1
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #352]
    add     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #360]
    add     x3, x3, x1, lsl #1
    add     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #2
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #368]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #376]
    add     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #3
    add     x13, x13, x1
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #384]
    add     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #3
    ldr     x1, [x29, #392]
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x14, x14, x1, lsl #3
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #400]
    sub     x2, x2, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #408]
    sub     x2, x2, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #416]
    sub     x4, x4, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #424]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #432]
    sub     x4, x4, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #2
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #440]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #448]
    sub     x9, x9, x1, lsl #3
    add     x10, x10, x1, lsl #1
    add     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #456]
    sub     x2, x2, x1, lsl #2
    add     x5, x5, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x14, x14, x1
    ldr     x1, [x29, #464]
    add     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    add     x7, x7, x1, lsl #2
    add     x11, x11, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #472]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    add     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #480]
    add     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #488]
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #496]
    sub     x2, x2, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #504]
    sub     x3, x3, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    add     x11, x11, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #2
    add     x16, x16, x1, lsl #2
    bl      .Lepi_swar4_s3_r1
    movz    x2, #31088
    orr     x2, x2, x2, lsl #16
    orr     x2, x2, x2, lsl #32
    movz    x3, #34532
    orr     x3, x3, x3, lsl #16
    orr     x3, x3, x3, lsl #32
    movz    x4, #32048
    orr     x4, x4, x4, lsl #16
    orr     x4, x4, x4, lsl #32
    movz    x5, #35831
    orr     x5, x5, x5, lsl #16
    orr     x5, x5, x5, lsl #32
    movz    x6, #33412
    orr     x6, x6, x6, lsl #16
    orr     x6, x6, x6, lsl #32
    movz    x7, #31662
    orr     x7, x7, x7, lsl #16
    orr     x7, x7, x7, lsl #32
    movz    x8, #35506
    orr     x8, x8, x8, lsl #16
    orr     x8, x8, x8, lsl #32
    movz    x9, #34099
    orr     x9, x9, x9, lsl #16
    orr     x9, x9, x9, lsl #32
    movz    x10, #32786
    orr     x10, x10, x10, lsl #16
    orr     x10, x10, x10, lsl #32
    movz    x11, #34489
    orr     x11, x11, x11, lsl #16
    orr     x11, x11, x11, lsl #32
    movz    x12, #32888
    orr     x12, x12, x12, lsl #16
    orr     x12, x12, x12, lsl #32
    movz    x13, #34620
    orr     x13, x13, x13, lsl #16
    orr     x13, x13, x13, lsl #32
    movz    x14, #34601
    orr     x14, x14, x14, lsl #16
    orr     x14, x14, x14, lsl #32
    movz    x15, #35001
    orr     x15, x15, x15, lsl #16
    orr     x15, x15, x15, lsl #32
    movz    x16, #32701
    orr     x16, x16, x16, lsl #16
    orr     x16, x16, x16, lsl #32
    movz    x17, #31583
    orr     x17, x17, x17, lsl #16
    orr     x17, x17, x17, lsl #32
    ldr     x1, [x29, #0]
    sub     x3, x3, x1, lsl #2
    add     x4, x4, x1, lsl #2
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #8]
    add     x2, x2, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x13, x13, x1, lsl #2
    add     x14, x14, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #16]
    sub     x5, x5, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #24]
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #3
    add     x14, x14, x1, lsl #3
    add     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #32]
    sub     x2, x2, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #3
    ldr     x1, [x29, #40]
    sub     x3, x3, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #48]
    add     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    ldr     x1, [x29, #56]
    add     x4, x4, x1, lsl #2
    add     x5, x5, x1, lsl #2
    add     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x10, x10, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #64]
    sub     x2, x2, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #72]
    add     x3, x3, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x14, x14, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #80]
    sub     x4, x4, x1, lsl #3
    add     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    add     x8, x8, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #88]
    sub     x4, x4, x1, lsl #1
    sub     x4, x4, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #96]
    add     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #104]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #112]
    sub     x3, x3, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #1
    sub     x9, x9, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #120]
    sub     x2, x2, x1, lsl #3
    add     x7, x7, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    ldr     x1, [x29, #128]
    add     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #136]
    sub     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #144]
    sub     x5, x5, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #152]
    add     x7, x7, x1, lsl #3
    add     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    ldr     x1, [x29, #160]
    sub     x5, x5, x1, lsl #1
    sub     x5, x5, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x12, x12, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #3
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #168]
    sub     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    add     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #176]
    sub     x7, x7, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #184]
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #192]
    sub     x2, x2, x1, lsl #2
    sub     x5, x5, x1, lsl #2
    sub     x8, x8, x1, lsl #2
    add     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #200]
    sub     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x8, x8, x1, lsl #1
    sub     x10, x10, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    ldr     x1, [x29, #208]
    sub     x5, x5, x1, lsl #2
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    ldr     x1, [x29, #216]
    add     x2, x2, x1, lsl #3
    add     x3, x3, x1
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x10, x10, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #224]
    add     x6, x6, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #232]
    sub     x8, x8, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #240]
    sub     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #248]
    sub     x6, x6, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x10, x10, x1, lsl #1
    add     x10, x10, x1, lsl #2
    add     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #256]
    sub     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x9, x9, x1, lsl #3
    ldr     x1, [x29, #264]
    sub     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #1
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #2
    sub     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #3
    ldr     x1, [x29, #272]
    add     x4, x4, x1, lsl #3
    add     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #280]
    sub     x2, x2, x1, lsl #1
    sub     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #2
    sub     x7, x7, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x11, x11, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #288]
    sub     x8, x8, x1, lsl #3
    add     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #1
    sub     x14, x14, x1, lsl #2
    sub     x15, x15, x1, lsl #3
    add     x16, x16, x1, lsl #2
    ldr     x1, [x29, #296]
    add     x6, x6, x1, lsl #3
    add     x8, x8, x1, lsl #2
    sub     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #3
    add     x14, x14, x1, lsl #2
    add     x16, x16, x1, lsl #3
    sub     x17, x17, x1, lsl #1
    ldr     x1, [x29, #304]
    add     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #312]
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    add     x9, x9, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #320]
    sub     x2, x2, x1, lsl #3
    add     x3, x3, x1, lsl #3
    add     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #2
    sub     x12, x12, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #328]
    add     x2, x2, x1, lsl #2
    sub     x3, x3, x1, lsl #3
    sub     x6, x6, x1, lsl #2
    sub     x7, x7, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #336]
    sub     x2, x2, x1, lsl #3
    add     x4, x4, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #1
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #344]
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #2
    add     x9, x9, x1, lsl #1
    add     x10, x10, x1, lsl #3
    add     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #3
    add     x15, x15, x1, lsl #3
    ldr     x1, [x29, #352]
    sub     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    add     x12, x12, x1, lsl #2
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x17, x17, x1, lsl #2
    ldr     x1, [x29, #360]
    add     x5, x5, x1, lsl #3
    add     x6, x6, x1, lsl #3
    add     x8, x8, x1, lsl #1
    add     x9, x9, x1, lsl #2
    sub     x11, x11, x1, lsl #2
    add     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #368]
    sub     x3, x3, x1, lsl #3
    sub     x4, x4, x1, lsl #2
    sub     x5, x5, x1, lsl #3
    add     x7, x7, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x13, x13, x1, lsl #2
    ldr     x1, [x29, #376]
    sub     x3, x3, x1, lsl #3
    add     x4, x4, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #1
    sub     x11, x11, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #384]
    sub     x3, x3, x1, lsl #3
    add     x5, x5, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x10, x10, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #392]
    sub     x5, x5, x1, lsl #3
    add     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    add     x12, x12, x1
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #400]
    sub     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #1
    sub     x16, x16, x1, lsl #1
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #408]
    add     x3, x3, x1, lsl #2
    add     x7, x7, x1, lsl #2
    add     x8, x8, x1, lsl #3
    add     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    add     x13, x13, x1, lsl #3
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #416]
    add     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x15, x15, x1, lsl #3
    ldr     x1, [x29, #424]
    sub     x8, x8, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x13, x13, x1, lsl #3
    ldr     x1, [x29, #432]
    add     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    sub     x5, x5, x1, lsl #2
    add     x8, x8, x1, lsl #3
    sub     x16, x16, x1, lsl #2
    ldr     x1, [x29, #440]
    add     x3, x3, x1
    add     x6, x6, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    sub     x11, x11, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    add     x15, x15, x1, lsl #2
    add     x17, x17, x1, lsl #3
    ldr     x1, [x29, #448]
    add     x2, x2, x1, lsl #2
    sub     x4, x4, x1, lsl #3
    add     x7, x7, x1, lsl #3
    add     x10, x10, x1, lsl #3
    add     x15, x15, x1, lsl #2
    ldr     x1, [x29, #456]
    sub     x11, x11, x1, lsl #3
    sub     x13, x13, x1, lsl #3
    sub     x14, x14, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #464]
    sub     x2, x2, x1, lsl #3
    sub     x11, x11, x1, lsl #2
    sub     x12, x12, x1, lsl #2
    sub     x14, x14, x1, lsl #3
    ldr     x1, [x29, #472]
    add     x2, x2, x1, lsl #2
    add     x3, x3, x1, lsl #2
    sub     x4, x4, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1
    add     x7, x7, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #480]
    sub     x2, x2, x1, lsl #3
    sub     x5, x5, x1, lsl #3
    sub     x6, x6, x1, lsl #3
    sub     x7, x7, x1, lsl #3
    sub     x8, x8, x1, lsl #3
    sub     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #3
    add     x14, x14, x1, lsl #3
    sub     x17, x17, x1, lsl #3
    ldr     x1, [x29, #488]
    sub     x2, x2, x1, lsl #2
    sub     x5, x5, x1, lsl #3
    add     x6, x6, x1, lsl #2
    add     x9, x9, x1, lsl #3
    add     x16, x16, x1, lsl #3
    ldr     x1, [x29, #496]
    add     x2, x2, x1, lsl #3
    sub     x3, x3, x1, lsl #3
    sub     x10, x10, x1, lsl #3
    add     x15, x15, x1, lsl #3
    sub     x16, x16, x1, lsl #3
    ldr     x1, [x29, #504]
    add     x9, x9, x1, lsl #3
    add     x11, x11, x1, lsl #3
    sub     x12, x12, x1, lsl #3
    add     x14, x14, x1, lsl #3
    bl      .Lepi_swar4_s3_r1
    add     x24, x24, #256
    add     x25, x25, #192
    subs    x23, x23, #1
    b.ne    .Lpw6_x
    add     x25, x25, #128
    subs    x22, x22, #1
    b.ne    .Lpw6_y

    // === GAP 4x4 (padded 6x6x64) ===
    add     x24, x21, #448
    add     x25, x21, #24576
    add     x25, x25, #2112
    mov     x22, #0
.Lgap_c:
    mov     w0, #0
    add     x2, x24, x22
    mov     x23, #4
.Lgap_y:
    ldrb    w1, [x2, #0]
    add     w0, w0, w1
    ldrb    w1, [x2, #64]
    add     w0, w0, w1
    ldrb    w1, [x2, #128]
    add     w0, w0, w1
    ldrb    w1, [x2, #192]
    add     w0, w0, w1
    add     x2, x2, #384
    subs    x23, x23, #1
    b.ne    .Lgap_y
    lsr     w0, w0, #4
    strb    w0, [x25, x22]
    add     x22, x22, #1
    cmp     x22, #64
    b.ne    .Lgap_c

    // === FC 64->10 (pure immediate int4, 0 data loads) ===
    add     x24, x21, #24576
    add     x24, x24, #2112
    movn    w2, #99
    movz    w3, #95
    movz    w4, #27
    movz    w5, #79
    movz    w6, #54
    movz    w7, #54
    movn    w8, #131
    movn    w9, #41
    movn    w10, #29
    movz    w11, #0
    ldrb    w0, [x24, #0]
    sub     w2, w2, w0
    sub     w3, w3, w0
    sub     w4, w4, w0, lsl #1
    sub     w6, w6, w0, lsl #1
    add     w7, w7, w0
    add     w8, w8, w0, lsl #2
    sub     w9, w9, w0, lsl #1
    sub     w10, w10, w0
    ldrb    w0, [x24, #1]
    add     w2, w2, w0
    add     w3, w3, w0
    sub     w4, w4, w0, lsl #1
    add     w5, w5, w0
    sub     w6, w6, w0, lsl #1
    add     w7, w7, w0
    sub     w8, w8, w0, lsl #1
    sub     w9, w9, w0
    sub     w9, w9, w0, lsl #1
    add     w10, w10, w0, lsl #1
    add     w11, w11, w0
    ldrb    w0, [x24, #2]
    sub     w2, w2, w0
    add     w3, w3, w0
    add     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    sub     w6, w6, w0
    sub     w8, w8, w0
    sub     w10, w10, w0
    add     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #3]
    sub     w2, w2, w0
    add     w3, w3, w0
    sub     w4, w4, w0
    sub     w4, w4, w0, lsl #2
    sub     w5, w5, w0, lsl #1
    add     w6, w6, w0
    add     w6, w6, w0, lsl #2
    sub     w7, w7, w0, lsl #1
    sub     w8, w8, w0
    add     w9, w9, w0
    add     w10, w10, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #4]
    add     w2, w2, w0
    sub     w4, w4, w0, lsl #1
    add     w5, w5, w0, lsl #2
    add     w6, w6, w0
    sub     w8, w8, w0, lsl #2
    sub     w9, w9, w0, lsl #1
    ldrb    w0, [x24, #5]
    sub     w2, w2, w0
    sub     w3, w3, w0
    sub     w3, w3, w0, lsl #1
    add     w4, w4, w0, lsl #1
    add     w5, w5, w0
    add     w7, w7, w0
    add     w8, w8, w0
    sub     w10, w10, w0
    sub     w10, w10, w0, lsl #1
    sub     w11, w11, w0
    sub     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #6]
    add     w2, w2, w0, lsl #1
    add     w4, w4, w0
    sub     w5, w5, w0, lsl #1
    sub     w6, w6, w0
    sub     w7, w7, w0
    sub     w9, w9, w0
    add     w10, w10, w0
    ldrb    w0, [x24, #7]
    sub     w2, w2, w0
    add     w3, w3, w0, lsl #1
    add     w4, w4, w0, lsl #1
    sub     w5, w5, w0, lsl #1
    sub     w6, w6, w0, lsl #1
    sub     w7, w7, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #8]
    sub     w2, w2, w0, lsl #1
    sub     w4, w4, w0
    sub     w5, w5, w0
    sub     w6, w6, w0
    add     w9, w9, w0
    add     w10, w10, w0, lsl #1
    ldrb    w0, [x24, #9]
    add     w2, w2, w0, lsl #1
    sub     w4, w4, w0
    sub     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    sub     w7, w7, w0
    add     w8, w8, w0
    add     w10, w10, w0
    add     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #10]
    sub     w2, w2, w0, lsl #1
    sub     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    add     w6, w6, w0
    add     w6, w6, w0, lsl #1
    add     w7, w7, w0, lsl #1
    sub     w8, w8, w0
    sub     w9, w9, w0
    add     w10, w10, w0, lsl #1
    sub     w11, w11, w0
    ldrb    w0, [x24, #11]
    add     w3, w3, w0
    sub     w4, w4, w0
    sub     w4, w4, w0, lsl #1
    add     w5, w5, w0
    sub     w6, w6, w0
    add     w7, w7, w0
    add     w9, w9, w0
    ldrb    w0, [x24, #12]
    sub     w2, w2, w0
    sub     w2, w2, w0, lsl #1
    sub     w4, w4, w0
    add     w5, w5, w0
    add     w5, w5, w0, lsl #1
    sub     w6, w6, w0
    add     w7, w7, w0
    add     w7, w7, w0, lsl #1
    sub     w8, w8, w0
    add     w9, w9, w0, lsl #1
    sub     w10, w10, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #13]
    sub     w4, w4, w0
    add     w5, w5, w0
    sub     w6, w6, w0
    add     w7, w7, w0
    add     w8, w8, w0, lsl #1
    add     w9, w9, w0
    add     w9, w9, w0, lsl #1
    sub     w10, w10, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #14]
    add     w3, w3, w0
    sub     w6, w6, w0
    add     w7, w7, w0
    add     w7, w7, w0, lsl #1
    sub     w8, w8, w0, lsl #1
    sub     w9, w9, w0
    sub     w9, w9, w0, lsl #1
    ldrb    w0, [x24, #15]
    sub     w3, w3, w0, lsl #1
    add     w5, w5, w0
    add     w7, w7, w0, lsl #1
    sub     w8, w8, w0
    sub     w9, w9, w0, lsl #1
    sub     w10, w10, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #16]
    sub     w2, w2, w0
    sub     w3, w3, w0
    add     w4, w4, w0
    add     w4, w4, w0, lsl #1
    add     w6, w6, w0
    add     w6, w6, w0, lsl #1
    sub     w10, w10, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #17]
    sub     w3, w3, w0, lsl #3
    add     w3, w3, w0
    add     w4, w4, w0
    sub     w5, w5, w0
    add     w6, w6, w0
    sub     w10, w10, w0
    add     w11, w11, w0, lsl #2
    ldrb    w0, [x24, #18]
    sub     w3, w3, w0
    sub     w3, w3, w0, lsl #1
    add     w4, w4, w0
    sub     w5, w5, w0
    sub     w5, w5, w0, lsl #1
    sub     w6, w6, w0
    sub     w8, w8, w0
    add     w9, w9, w0
    add     w10, w10, w0, lsl #1
    ldrb    w0, [x24, #19]
    add     w2, w2, w0
    sub     w3, w3, w0, lsl #1
    sub     w5, w5, w0
    add     w6, w6, w0
    sub     w7, w7, w0
    add     w9, w9, w0
    sub     w10, w10, w0
    add     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #20]
    sub     w6, w6, w0, lsl #1
    sub     w7, w7, w0, lsl #1
    sub     w9, w9, w0, lsl #1
    add     w10, w10, w0
    add     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #21]
    sub     w2, w2, w0, lsl #1
    add     w3, w3, w0, lsl #1
    add     w4, w4, w0, lsl #1
    add     w4, w4, w0, lsl #2
    sub     w6, w6, w0
    sub     w6, w6, w0, lsl #1
    sub     w7, w7, w0
    sub     w7, w7, w0, lsl #1
    sub     w8, w8, w0, lsl #1
    sub     w9, w9, w0, lsl #1
    add     w10, w10, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #22]
    sub     w2, w2, w0
    add     w3, w3, w0
    sub     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    sub     w6, w6, w0
    sub     w6, w6, w0, lsl #1
    add     w8, w8, w0
    add     w9, w9, w0
    add     w9, w9, w0, lsl #2
    ldrb    w0, [x24, #23]
    sub     w2, w2, w0, lsl #1
    add     w4, w4, w0
    add     w4, w4, w0, lsl #2
    sub     w5, w5, w0
    sub     w5, w5, w0, lsl #1
    sub     w6, w6, w0
    sub     w6, w6, w0, lsl #1
    add     w7, w7, w0
    add     w8, w8, w0, lsl #1
    sub     w9, w9, w0, lsl #1
    add     w10, w10, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #24]
    sub     w2, w2, w0
    add     w3, w3, w0
    sub     w4, w4, w0
    sub     w5, w5, w0, lsl #1
    add     w6, w6, w0
    add     w7, w7, w0
    sub     w8, w8, w0
    sub     w9, w9, w0
    sub     w10, w10, w0, lsl #2
    add     w11, w11, w0
    add     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #25]
    sub     w2, w2, w0
    sub     w4, w4, w0
    sub     w5, w5, w0, lsl #1
    add     w6, w6, w0
    sub     w7, w7, w0, lsl #1
    sub     w8, w8, w0, lsl #1
    add     w9, w9, w0, lsl #2
    add     w10, w10, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #26]
    add     w2, w2, w0, lsl #2
    sub     w3, w3, w0, lsl #1
    sub     w4, w4, w0, lsl #2
    sub     w6, w6, w0
    sub     w6, w6, w0, lsl #1
    add     w7, w7, w0
    add     w8, w8, w0
    add     w9, w9, w0
    add     w9, w9, w0, lsl #1
    sub     w11, w11, w0
    ldrb    w0, [x24, #27]
    sub     w2, w2, w0
    sub     w4, w4, w0
    sub     w4, w4, w0, lsl #1
    add     w6, w6, w0, lsl #1
    add     w7, w7, w0, lsl #1
    sub     w9, w9, w0, lsl #1
    add     w10, w10, w0, lsl #1
    ldrb    w0, [x24, #28]
    add     w2, w2, w0, lsl #1
    add     w3, w3, w0
    sub     w4, w4, w0, lsl #1
    add     w5, w5, w0
    sub     w7, w7, w0
    sub     w8, w8, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #29]
    sub     w3, w3, w0, lsl #1
    add     w5, w5, w0, lsl #1
    sub     w6, w6, w0
    add     w7, w7, w0, lsl #1
    sub     w8, w8, w0
    sub     w8, w8, w0, lsl #1
    sub     w10, w10, w0, lsl #1
    sub     w11, w11, w0
    ldrb    w0, [x24, #30]
    add     w3, w3, w0
    add     w3, w3, w0, lsl #1
    sub     w4, w4, w0
    sub     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    sub     w6, w6, w0
    add     w9, w9, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #31]
    sub     w2, w2, w0, lsl #2
    add     w3, w3, w0, lsl #3
    add     w6, w6, w0, lsl #1
    sub     w8, w8, w0
    sub     w9, w9, w0
    sub     w10, w10, w0, lsl #1
    sub     w11, w11, w0, lsl #3
    ldrb    w0, [x24, #32]
    sub     w2, w2, w0
    add     w4, w4, w0
    add     w4, w4, w0, lsl #1
    add     w6, w6, w0
    sub     w7, w7, w0, lsl #1
    sub     w9, w9, w0
    sub     w10, w10, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #33]
    sub     w2, w2, w0
    sub     w2, w2, w0, lsl #1
    sub     w3, w3, w0
    add     w4, w4, w0
    sub     w8, w8, w0
    add     w9, w9, w0, lsl #2
    add     w10, w10, w0
    sub     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #34]
    sub     w2, w2, w0, lsl #2
    sub     w6, w6, w0, lsl #1
    sub     w9, w9, w0
    add     w10, w10, w0
    add     w10, w10, w0, lsl #1
    ldrb    w0, [x24, #35]
    sub     w2, w2, w0
    sub     w3, w3, w0
    add     w4, w4, w0, lsl #2
    sub     w5, w5, w0
    sub     w6, w6, w0
    add     w7, w7, w0
    sub     w8, w8, w0
    sub     w10, w10, w0
    ldrb    w0, [x24, #36]
    add     w2, w2, w0
    add     w2, w2, w0, lsl #1
    sub     w3, w3, w0
    sub     w4, w4, w0
    add     w5, w5, w0, lsl #1
    sub     w6, w6, w0, lsl #1
    add     w7, w7, w0, lsl #1
    sub     w8, w8, w0
    add     w9, w9, w0
    sub     w10, w10, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #37]
    add     w2, w2, w0
    sub     w3, w3, w0
    add     w4, w4, w0, lsl #1
    sub     w7, w7, w0
    sub     w7, w7, w0, lsl #1
    add     w8, w8, w0, lsl #1
    sub     w9, w9, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #38]
    sub     w2, w2, w0, lsl #1
    add     w3, w3, w0, lsl #1
    sub     w4, w4, w0, lsl #1
    sub     w6, w6, w0, lsl #1
    add     w8, w8, w0
    add     w8, w8, w0, lsl #1
    sub     w9, w9, w0
    add     w10, w10, w0
    ldrb    w0, [x24, #39]
    add     w4, w4, w0, lsl #1
    sub     w6, w6, w0
    sub     w6, w6, w0, lsl #1
    add     w7, w7, w0
    add     w8, w8, w0
    sub     w9, w9, w0
    sub     w11, w11, w0
    ldrb    w0, [x24, #40]
    sub     w2, w2, w0
    sub     w3, w3, w0
    add     w4, w4, w0
    add     w6, w6, w0, lsl #1
    sub     w7, w7, w0
    sub     w10, w10, w0, lsl #1
    sub     w11, w11, w0
    ldrb    w0, [x24, #41]
    add     w2, w2, w0, lsl #2
    sub     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    sub     w5, w5, w0, lsl #2
    add     w7, w7, w0, lsl #2
    sub     w8, w8, w0
    sub     w9, w9, w0
    add     w10, w10, w0
    ldrb    w0, [x24, #42]
    add     w2, w2, w0
    sub     w3, w3, w0
    add     w4, w4, w0
    sub     w5, w5, w0
    add     w6, w6, w0
    sub     w7, w7, w0
    sub     w8, w8, w0, lsl #1
    sub     w9, w9, w0, lsl #1
    add     w10, w10, w0, lsl #1
    sub     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #43]
    sub     w2, w2, w0
    sub     w4, w4, w0
    add     w5, w5, w0, lsl #1
    sub     w6, w6, w0
    sub     w6, w6, w0, lsl #1
    add     w7, w7, w0
    sub     w8, w8, w0
    add     w9, w9, w0
    add     w10, w10, w0, lsl #1
    sub     w11, w11, w0
    ldrb    w0, [x24, #44]
    sub     w2, w2, w0
    sub     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    add     w6, w6, w0, lsl #2
    sub     w7, w7, w0
    sub     w8, w8, w0
    sub     w9, w9, w0
    add     w10, w10, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #45]
    sub     w2, w2, w0
    sub     w2, w2, w0, lsl #1
    sub     w3, w3, w0
    sub     w4, w4, w0, lsl #1
    sub     w5, w5, w0, lsl #1
    add     w6, w6, w0
    add     w6, w6, w0, lsl #1
    add     w7, w7, w0
    sub     w8, w8, w0
    add     w9, w9, w0
    sub     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #46]
    sub     w3, w3, w0
    sub     w5, w5, w0
    sub     w6, w6, w0, lsl #1
    sub     w7, w7, w0, lsl #1
    sub     w8, w8, w0
    add     w9, w9, w0, lsl #1
    sub     w10, w10, w0
    add     w11, w11, w0
    add     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #47]
    add     w2, w2, w0
    add     w2, w2, w0, lsl #1
    sub     w3, w3, w0, lsl #1
    add     w4, w4, w0
    sub     w7, w7, w0
    add     w8, w8, w0
    sub     w9, w9, w0, lsl #1
    sub     w10, w10, w0, lsl #1
    sub     w11, w11, w0
    ldrb    w0, [x24, #48]
    add     w2, w2, w0
    add     w3, w3, w0, lsl #1
    add     w4, w4, w0, lsl #1
    add     w5, w5, w0
    sub     w6, w6, w0
    sub     w7, w7, w0, lsl #1
    sub     w8, w8, w0, lsl #1
    add     w9, w9, w0
    sub     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #49]
    add     w2, w2, w0
    sub     w3, w3, w0
    add     w4, w4, w0
    sub     w5, w5, w0
    add     w7, w7, w0
    add     w8, w8, w0, lsl #1
    add     w9, w9, w0
    sub     w10, w10, w0, lsl #2
    ldrb    w0, [x24, #50]
    sub     w2, w2, w0
    sub     w2, w2, w0, lsl #1
    sub     w4, w4, w0
    sub     w5, w5, w0
    add     w6, w6, w0
    add     w6, w6, w0, lsl #1
    add     w7, w7, w0, lsl #1
    add     w8, w8, w0
    sub     w9, w9, w0
    add     w10, w10, w0, lsl #1
    sub     w11, w11, w0
    ldrb    w0, [x24, #51]
    sub     w3, w3, w0
    sub     w3, w3, w0, lsl #1
    sub     w4, w4, w0, lsl #1
    sub     w6, w6, w0, lsl #1
    sub     w7, w7, w0
    sub     w7, w7, w0, lsl #1
    add     w8, w8, w0, lsl #2
    sub     w9, w9, w0
    add     w10, w10, w0, lsl #2
    sub     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #52]
    add     w2, w2, w0
    add     w3, w3, w0
    sub     w5, w5, w0, lsl #1
    add     w6, w6, w0, lsl #2
    sub     w7, w7, w0, lsl #1
    sub     w8, w8, w0
    sub     w9, w9, w0
    sub     w10, w10, w0, lsl #1
    ldrb    w0, [x24, #53]
    sub     w2, w2, w0
    sub     w4, w4, w0
    sub     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    sub     w6, w6, w0, lsl #1
    add     w7, w7, w0
    add     w8, w8, w0, lsl #2
    sub     w9, w9, w0
    add     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #54]
    sub     w2, w2, w0
    sub     w3, w3, w0
    add     w4, w4, w0
    add     w4, w4, w0, lsl #1
    add     w6, w6, w0
    add     w6, w6, w0, lsl #1
    sub     w7, w7, w0
    sub     w8, w8, w0
    sub     w9, w9, w0, lsl #2
    ldrb    w0, [x24, #55]
    sub     w2, w2, w0, lsl #1
    add     w4, w4, w0
    add     w5, w5, w0, lsl #1
    sub     w8, w8, w0
    add     w9, w9, w0
    sub     w10, w10, w0
    ldrb    w0, [x24, #56]
    sub     w4, w4, w0
    sub     w5, w5, w0, lsl #2
    sub     w6, w6, w0
    sub     w7, w7, w0, lsl #1
    add     w8, w8, w0
    add     w8, w8, w0, lsl #1
    add     w9, w9, w0, lsl #1
    add     w10, w10, w0
    ldrb    w0, [x24, #57]
    sub     w2, w2, w0, lsl #1
    sub     w3, w3, w0, lsl #1
    sub     w4, w4, w0
    add     w5, w5, w0
    sub     w7, w7, w0
    sub     w8, w8, w0, lsl #1
    sub     w9, w9, w0
    add     w11, w11, w0
    add     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #58]
    add     w2, w2, w0
    sub     w4, w4, w0
    add     w5, w5, w0
    add     w5, w5, w0, lsl #1
    sub     w7, w7, w0, lsl #2
    add     w9, w9, w0
    sub     w10, w10, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #59]
    sub     w2, w2, w0
    add     w5, w5, w0
    add     w6, w6, w0
    add     w8, w8, w0
    sub     w9, w9, w0, lsl #1
    sub     w11, w11, w0
    ldrb    w0, [x24, #60]
    add     w3, w3, w0, lsl #1
    sub     w4, w4, w0
    sub     w6, w6, w0
    sub     w9, w9, w0
    sub     w10, w10, w0
    add     w11, w11, w0
    ldrb    w0, [x24, #61]
    add     w2, w2, w0, lsl #2
    sub     w3, w3, w0
    sub     w4, w4, w0
    sub     w5, w5, w0, lsl #1
    add     w6, w6, w0
    sub     w7, w7, w0
    sub     w8, w8, w0
    sub     w10, w10, w0, lsl #1
    ldrb    w0, [x24, #62]
    sub     w2, w2, w0
    sub     w2, w2, w0, lsl #1
    add     w3, w3, w0, lsl #1
    add     w4, w4, w0
    add     w5, w5, w0
    add     w6, w6, w0
    add     w6, w6, w0, lsl #1
    sub     w7, w7, w0
    add     w9, w9, w0
    sub     w10, w10, w0, lsl #1
    sub     w11, w11, w0, lsl #1
    ldrb    w0, [x24, #63]
    add     w2, w2, w0
    add     w3, w3, w0
    add     w4, w4, w0
    add     w4, w4, w0, lsl #1
    sub     w5, w5, w0
    sub     w6, w6, w0
    sub     w6, w6, w0, lsl #1
    sub     w8, w8, w0
    add     w9, w9, w0
    add     w10, w10, w0
    ldr     x1, [sp, #96]
    cbz     x1, .Lfc_argmax
    str     w2, [x1, #0]
    str     w3, [x1, #4]
    str     w4, [x1, #8]
    str     w5, [x1, #12]
    str     w6, [x1, #16]
    str     w7, [x1, #20]
    str     w8, [x1, #24]
    str     w9, [x1, #28]
    str     w10, [x1, #32]
    str     w11, [x1, #36]
.Lfc_argmax:
    mov     w0, #0
    mov     w1, w2
    cmp     w3, w1
    csel    w1, w3, w1, gt
    mov     w12, #1
    csel    w0, w12, w0, gt
    cmp     w4, w1
    csel    w1, w4, w1, gt
    mov     w12, #2
    csel    w0, w12, w0, gt
    cmp     w5, w1
    csel    w1, w5, w1, gt
    mov     w12, #3
    csel    w0, w12, w0, gt
    cmp     w6, w1
    csel    w1, w6, w1, gt
    mov     w12, #4
    csel    w0, w12, w0, gt
    cmp     w7, w1
    csel    w1, w7, w1, gt
    mov     w12, #5
    csel    w0, w12, w0, gt
    cmp     w8, w1
    csel    w1, w8, w1, gt
    mov     w12, #6
    csel    w0, w12, w0, gt
    cmp     w9, w1
    csel    w1, w9, w1, gt
    mov     w12, #7
    csel    w0, w12, w0, gt
    cmp     w10, w1
    csel    w1, w10, w1, gt
    mov     w12, #8
    csel    w0, w12, w0, gt
    cmp     w11, w1
    csel    w1, w11, w1, gt
    mov     w12, #9
    csel    w0, w12, w0, gt

    ldp     x19, x20, [sp, #0]
    ldp     x21, x22, [sp, #16]
    ldp     x23, x24, [sp, #32]
    ldp     x25, x26, [sp, #48]
    ldp     x27, x28, [sp, #64]
    ldp     x29, x30, [sp, #80]
    add     sp, sp, #3440
    add     sp, sp, #24576
    ret

.Lpack_dw_tile16_s1:
    mov     x8, x29
    mov     x9, #3
.Lpdw1_ky:
    mov     x10, x0
    add     x11, x10, x19
    add     x12, x11, x19
    add     x13, x12, x19
    add     x14, x13, x19
    add     x15, x14, x19
    mov     x16, #0
.Lpdw1_c:
    ldrb    w1, [x10, x16]
    ldrb    w2, [x11, x16]
    orr     x1, x1, x2, lsl #16
    ldrb    w2, [x12, x16]
    orr     x1, x1, x2, lsl #32
    ldrb    w2, [x13, x16]
    orr     x1, x1, x2, lsl #48
    str     x1, [x8, #0]
    ldrb    w2, [x14, x16]
    lsr     x1, x1, #16
    orr     x1, x1, x2, lsl #48
    str     x1, [x8, #8]
    ldrb    w2, [x15, x16]
    lsr     x1, x1, #16
    orr     x1, x1, x2, lsl #48
    str     x1, [x8, #16]
    add     x8, x8, #24
    add     x16, x16, #1
    cmp     x16, #16
    b.ne    .Lpdw1_c
    add     x0, x0, x20
    subs    x9, x9, #1
    b.ne    .Lpdw1_ky
    ret

.Lpack_dw_tile16_s2:
    mov     x8, x29
    mov     x9, #3
    lsl     x7, x19, #1
.Lpdw2_ky:
    mov     x10, x0
    add     x11, x10, x7
    add     x12, x11, x7
    add     x13, x12, x7
    add     x14, x13, x7
    mov     x16, #0
.Lpdw2_c:
    ldrb    w1, [x10, x16]
    ldrb    w2, [x11, x16]
    orr     x1, x1, x2, lsl #16
    ldrb    w2, [x12, x16]
    orr     x1, x1, x2, lsl #32
    ldrb    w2, [x13, x16]
    orr     x1, x1, x2, lsl #48
    str     x1, [x8, #0]
    ldrb    w2, [x14, x16]
    lsr     x1, x1, #16
    orr     x1, x1, x2, lsl #48
    str     x1, [x8, #16]
    add     x17, x16, x19
    ldrb    w1, [x10, x17]
    ldrb    w2, [x11, x17]
    orr     x1, x1, x2, lsl #16
    ldrb    w2, [x12, x17]
    orr     x1, x1, x2, lsl #32
    ldrb    w2, [x13, x17]
    orr     x1, x1, x2, lsl #48
    str     x1, [x8, #8]
    add     x8, x8, #24
    add     x16, x16, #1
    cmp     x16, #16
    b.ne    .Lpdw2_c
    add     x0, x0, x20
    subs    x9, x9, #1
    b.ne    .Lpdw2_ky
    ret

.Lepi_swar4_s2_r0:
    eor     x2, x2, #0x8000800080008000
    eor     x3, x3, #0x8000800080008000
    eor     x4, x4, #0x8000800080008000
    eor     x5, x5, #0x8000800080008000
    eor     x6, x6, #0x8000800080008000
    eor     x7, x7, #0x8000800080008000
    eor     x8, x8, #0x8000800080008000
    eor     x9, x9, #0x8000800080008000
    eor     x10, x10, #0x8000800080008000
    eor     x11, x11, #0x8000800080008000
    eor     x12, x12, #0x8000800080008000
    eor     x13, x13, #0x8000800080008000
    eor     x14, x14, #0x8000800080008000
    eor     x15, x15, #0x8000800080008000
    eor     x16, x16, #0x8000800080008000
    eor     x17, x17, #0x8000800080008000
    mov     x1, x25
    mov     w28, #4
.Lepi_swar4_s2_r0_lane:
    sbfx    x0, x2, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #0]
    lsr     x2, x2, #16
    sbfx    x0, x3, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #1]
    lsr     x3, x3, #16
    sbfx    x0, x4, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #2]
    lsr     x4, x4, #16
    sbfx    x0, x5, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #3]
    lsr     x5, x5, #16
    sbfx    x0, x6, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #4]
    lsr     x6, x6, #16
    sbfx    x0, x7, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #5]
    lsr     x7, x7, #16
    sbfx    x0, x8, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #6]
    lsr     x8, x8, #16
    sbfx    x0, x9, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #7]
    lsr     x9, x9, #16
    sbfx    x0, x10, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #8]
    lsr     x10, x10, #16
    sbfx    x0, x11, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #9]
    lsr     x11, x11, #16
    sbfx    x0, x12, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #10]
    lsr     x12, x12, #16
    sbfx    x0, x13, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #11]
    lsr     x13, x13, #16
    sbfx    x0, x14, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #12]
    lsr     x14, x14, #16
    sbfx    x0, x15, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #13]
    lsr     x15, x15, #16
    sbfx    x0, x16, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #14]
    lsr     x16, x16, #16
    sbfx    x0, x17, #2, #14
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #15]
    lsr     x17, x17, #16
    add     x1, x1, x19
    subs    w28, w28, #1
    b.ne    .Lepi_swar4_s2_r0_lane
    add     x25, x25, #16
    ret

.Lepi_swar4_s3_r0:
    eor     x2, x2, #0x8000800080008000
    eor     x3, x3, #0x8000800080008000
    eor     x4, x4, #0x8000800080008000
    eor     x5, x5, #0x8000800080008000
    eor     x6, x6, #0x8000800080008000
    eor     x7, x7, #0x8000800080008000
    eor     x8, x8, #0x8000800080008000
    eor     x9, x9, #0x8000800080008000
    eor     x10, x10, #0x8000800080008000
    eor     x11, x11, #0x8000800080008000
    eor     x12, x12, #0x8000800080008000
    eor     x13, x13, #0x8000800080008000
    eor     x14, x14, #0x8000800080008000
    eor     x15, x15, #0x8000800080008000
    eor     x16, x16, #0x8000800080008000
    eor     x17, x17, #0x8000800080008000
    mov     x1, x25
    mov     w28, #4
.Lepi_swar4_s3_r0_lane:
    sbfx    x0, x2, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #0]
    lsr     x2, x2, #16
    sbfx    x0, x3, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #1]
    lsr     x3, x3, #16
    sbfx    x0, x4, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #2]
    lsr     x4, x4, #16
    sbfx    x0, x5, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #3]
    lsr     x5, x5, #16
    sbfx    x0, x6, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #4]
    lsr     x6, x6, #16
    sbfx    x0, x7, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #5]
    lsr     x7, x7, #16
    sbfx    x0, x8, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #6]
    lsr     x8, x8, #16
    sbfx    x0, x9, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #7]
    lsr     x9, x9, #16
    sbfx    x0, x10, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #8]
    lsr     x10, x10, #16
    sbfx    x0, x11, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #9]
    lsr     x11, x11, #16
    sbfx    x0, x12, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #10]
    lsr     x12, x12, #16
    sbfx    x0, x13, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #11]
    lsr     x13, x13, #16
    sbfx    x0, x14, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #12]
    lsr     x14, x14, #16
    sbfx    x0, x15, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #13]
    lsr     x15, x15, #16
    sbfx    x0, x16, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #14]
    lsr     x16, x16, #16
    sbfx    x0, x17, #3, #13
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #15]
    lsr     x17, x17, #16
    add     x1, x1, x19
    subs    w28, w28, #1
    b.ne    .Lepi_swar4_s3_r0_lane
    add     x25, x25, #16
    ret

.Lepi_swar4_s3_r1:
    eor     x2, x2, #0x8000800080008000
    eor     x3, x3, #0x8000800080008000
    eor     x4, x4, #0x8000800080008000
    eor     x5, x5, #0x8000800080008000
    eor     x6, x6, #0x8000800080008000
    eor     x7, x7, #0x8000800080008000
    eor     x8, x8, #0x8000800080008000
    eor     x9, x9, #0x8000800080008000
    eor     x10, x10, #0x8000800080008000
    eor     x11, x11, #0x8000800080008000
    eor     x12, x12, #0x8000800080008000
    eor     x13, x13, #0x8000800080008000
    eor     x14, x14, #0x8000800080008000
    eor     x15, x15, #0x8000800080008000
    eor     x16, x16, #0x8000800080008000
    eor     x17, x17, #0x8000800080008000
    mov     x1, x25
    mov     w28, #4
.Lepi_swar4_s3_r1_lane:
    sbfx    x0, x2, #3, #13
    ldrb    w20, [x1, #0]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #0]
    lsr     x2, x2, #16
    sbfx    x0, x3, #3, #13
    ldrb    w20, [x1, #1]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #1]
    lsr     x3, x3, #16
    sbfx    x0, x4, #3, #13
    ldrb    w20, [x1, #2]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #2]
    lsr     x4, x4, #16
    sbfx    x0, x5, #3, #13
    ldrb    w20, [x1, #3]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #3]
    lsr     x5, x5, #16
    sbfx    x0, x6, #3, #13
    ldrb    w20, [x1, #4]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #4]
    lsr     x6, x6, #16
    sbfx    x0, x7, #3, #13
    ldrb    w20, [x1, #5]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #5]
    lsr     x7, x7, #16
    sbfx    x0, x8, #3, #13
    ldrb    w20, [x1, #6]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #6]
    lsr     x8, x8, #16
    sbfx    x0, x9, #3, #13
    ldrb    w20, [x1, #7]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #7]
    lsr     x9, x9, #16
    sbfx    x0, x10, #3, #13
    ldrb    w20, [x1, #8]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #8]
    lsr     x10, x10, #16
    sbfx    x0, x11, #3, #13
    ldrb    w20, [x1, #9]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #9]
    lsr     x11, x11, #16
    sbfx    x0, x12, #3, #13
    ldrb    w20, [x1, #10]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #10]
    lsr     x12, x12, #16
    sbfx    x0, x13, #3, #13
    ldrb    w20, [x1, #11]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #11]
    lsr     x13, x13, #16
    sbfx    x0, x14, #3, #13
    ldrb    w20, [x1, #12]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #12]
    lsr     x14, x14, #16
    sbfx    x0, x15, #3, #13
    ldrb    w20, [x1, #13]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #13]
    lsr     x15, x15, #16
    sbfx    x0, x16, #3, #13
    ldrb    w20, [x1, #14]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #14]
    lsr     x16, x16, #16
    sbfx    x0, x17, #3, #13
    ldrb    w20, [x1, #15]
    add     w0, w0, w20
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #15]
    lsr     x17, x17, #16
    add     x1, x1, x19
    subs    w28, w28, #1
    b.ne    .Lepi_swar4_s3_r1_lane
    add     x25, x25, #16
    ret

.Lepi_swar4_s4_r0:
    eor     x2, x2, #0x8000800080008000
    eor     x3, x3, #0x8000800080008000
    eor     x4, x4, #0x8000800080008000
    eor     x5, x5, #0x8000800080008000
    eor     x6, x6, #0x8000800080008000
    eor     x7, x7, #0x8000800080008000
    eor     x8, x8, #0x8000800080008000
    eor     x9, x9, #0x8000800080008000
    eor     x10, x10, #0x8000800080008000
    eor     x11, x11, #0x8000800080008000
    eor     x12, x12, #0x8000800080008000
    eor     x13, x13, #0x8000800080008000
    eor     x14, x14, #0x8000800080008000
    eor     x15, x15, #0x8000800080008000
    eor     x16, x16, #0x8000800080008000
    eor     x17, x17, #0x8000800080008000
    mov     x1, x25
    mov     w28, #4
.Lepi_swar4_s4_r0_lane:
    sbfx    x0, x2, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #0]
    lsr     x2, x2, #16
    sbfx    x0, x3, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #1]
    lsr     x3, x3, #16
    sbfx    x0, x4, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #2]
    lsr     x4, x4, #16
    sbfx    x0, x5, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #3]
    lsr     x5, x5, #16
    sbfx    x0, x6, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #4]
    lsr     x6, x6, #16
    sbfx    x0, x7, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #5]
    lsr     x7, x7, #16
    sbfx    x0, x8, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #6]
    lsr     x8, x8, #16
    sbfx    x0, x9, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #7]
    lsr     x9, x9, #16
    sbfx    x0, x10, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #8]
    lsr     x10, x10, #16
    sbfx    x0, x11, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #9]
    lsr     x11, x11, #16
    sbfx    x0, x12, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #10]
    lsr     x12, x12, #16
    sbfx    x0, x13, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #11]
    lsr     x13, x13, #16
    sbfx    x0, x14, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #12]
    lsr     x14, x14, #16
    sbfx    x0, x15, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #13]
    lsr     x15, x15, #16
    sbfx    x0, x16, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #14]
    lsr     x16, x16, #16
    sbfx    x0, x17, #4, #12
    bic     w0, w0, w0, asr #31
    cmp     w0, #255
    csel    w0, w26, w0, gt
    strb    w0, [x1, #15]
    lsr     x17, x17, #16
    add     x1, x1, x19
    subs    w28, w28, #1
    b.ne    .Lepi_swar4_s4_r0_lane
    add     x25, x25, #16
    ret

    .size cifar10_l1_u1b_predict, .-cifar10_l1_u1b_predict
    .section .note.GNU-stack,"",%progbits
