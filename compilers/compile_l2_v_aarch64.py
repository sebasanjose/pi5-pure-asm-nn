#!/usr/bin/env python3
"""
Experiment K: Isomorphic Channel-Permutation Mixed SWAR-4/3 + Selective 2-Row DW
on L2-Resident 85.31% CIFAR-10 (zero retraining, 100% bit-exact with F2/G1/H2b/I1b/J2b).

Variants:
  - k1: Permuted Mixed SWAR-4/3 (pw5: 2/6, pw6: 2/7, pw7: 3/7, pw8: 6/8 SWAR-4)
        + Selective 2-Row DW on 16x16 layers (dw2, dw3) only -> compact ~450 KiB .text
        so code + 40 KiB stack fits cleanly inside Pi 5's 512 KiB L2.
  - k2: Permuted Mixed SWAR-4/3 + Full 2-Row DW on (dw2, dw3, dw5, dw6, dw7).

Strict pure-immediate guarantees:
  - 0 B .rodata / .data / .bss
  - 0 mul/madd/msub/div, 0 FP/SIMD, 0 adr/adrp, 0 literal-pool ldr
"""

import json
import sys

ACC_REGS = [
    "w2", "w3", "w4", "w5", "w6", "w7", "w8", "w9",
    "w10", "w11", "w12", "w13", "w14", "w15", "w16", "w17",
]
XACC_REGS = [r.replace("w", "x") for r in ACC_REGS]

CONV1_XREGS = XACC_REGS + ["x18", "x19", "x20", "x21", "x27", "x28", "x29", "x30"]
CONV1_WREGS = [r.replace("x", "w") for r in CONV1_XREGS]

SWAR21_BIAS = 1 << 20   # 0x00100000 (3-pixel 21-bit PW SWAR)
SWAR16_BIAS = 1 << 15   # 0x00008000 (4-pixel 16-bit Conv/DW/PW SWAR)


def emit_load_imm32(lines, reg, val):
    val = int(val)
    assert -(1 << 31) <= val < (1 << 31)
    if 0 <= val <= 0xFFFF:
        lines.append(f"    movz    {reg}, #{val}")
    elif -0x10000 <= val < 0:
        inv = (~val) & 0xFFFF
        lines.append(f"    movn    {reg}, #{inv}")
    else:
        u = val & 0xFFFFFFFF
        lo = u & 0xFFFF
        hi = (u >> 16) & 0xFFFF
        lines.append(f"    movz    {reg}, #{lo}")
        if hi != 0:
            lines.append(f"    movk    {reg}, #{hi}, lsl #16")


def emit_add_imm(lines, dst, src, imm):
    if imm == 0:
        if dst != src:
            lines.append(f"    mov     {dst}, {src}")
    elif imm <= 4095:
        lines.append(f"    add     {dst}, {src}, #{imm}")
    else:
        hi = (imm // 4096) * 4096
        lo = imm - hi
        lines.append(f"    add     {dst}, {src}, #{hi}")
        if lo > 0:
            lines.append(f"    add     {dst}, {dst}, #{lo}")


def emit_weight_mac(lines, acc_reg, in_reg, w):
    w = int(w)
    assert -8 <= w <= 8, f"Weight {w} out of int4 range [-8, 8]"
    if w == 0:
        return 0
    elif w == 1:
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}"); return 1
    elif w == -1:
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}"); return 1
    elif w == 2:
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}, lsl #1"); return 1
    elif w == -2:
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}, lsl #1"); return 1
    elif w == 4:
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}, lsl #2"); return 1
    elif w == -4:
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}, lsl #2"); return 1
    elif w == 8:
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}, lsl #3"); return 1
    elif w == -8:
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}, lsl #3"); return 1
    elif w == 3:
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}")
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}, lsl #1"); return 2
    elif w == -3:
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}")
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}, lsl #1"); return 2
    elif w == 5:
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}")
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}, lsl #2"); return 2
    elif w == -5:
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}")
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}, lsl #2"); return 2
    elif w == 6:
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}, lsl #1")
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}, lsl #2"); return 2
    elif w == -6:
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}, lsl #1")
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}, lsl #2"); return 2
    elif w == 7:
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}, lsl #3")
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}"); return 2
    elif w == -7:
        lines.append(f"    sub     {acc_reg}, {acc_reg}, {in_reg}, lsl #3")
        lines.append(f"    add     {acc_reg}, {acc_reg}, {in_reg}"); return 2
    raise ValueError(w)


def emit_weight_mac64(lines, acc_xreg, in_xreg, w):
    return emit_weight_mac(lines, acc_xreg, in_xreg, w)


def emit_zero_buf(lines, label, base_off, num_bytes):
    emit_add_imm(lines, "x0", "x21", base_off)
    emit_load_imm32(lines, "w1", (num_bytes + 15) // 16)
    lines.append(f".Lzero_{label}:")
    lines.append("    stp     xzr, xzr, [x0], #16")
    lines.append("    subs    w1, w1, #1")
    lines.append(f"    b.ne    .Lzero_{label}")


def emit_broadcast16(lines, wreg, xreg, bias):
    b16 = int(bias) + SWAR16_BIAS
    assert 0 <= b16 <= 0xFFFF, f"16-bit SWAR bias {bias} -> {b16} out of range"
    lines.append(f"    movz    {xreg}, #{b16}")
    lines.append(f"    orr     {xreg}, {xreg}, {xreg}, lsl #16")
    lines.append(f"    orr     {xreg}, {xreg}, {xreg}, lsl #32")


def emit_broadcast21(lines, wreg, xreg, bias):
    b21 = int(bias) + SWAR21_BIAS
    assert 0 <= b21 < (1 << 21), f"21-bit SWAR bias {bias} -> {b21} out of range"
    emit_load_imm32(lines, wreg, b21)
    lines.append(f"    orr     {xreg}, {xreg}, {xreg}, lsl #21")
    lines.append(f"    orr     {xreg}, {xreg}, {xreg}, lsl #42")


def emit_swar4_epilogue_inline_regs(lines, xregs, shift, cout, base_off=0):
    for idx, xr in enumerate(xregs):
        oc = base_off + idx
        lines.append(f"    eor     {xr}, {xr}, #0x8000800080008000")
        for lane in range(4):
            lines.append(f"    sbfx    x0, {xr}, #{16 * lane + shift}, #{16 - shift}")
            lines.append(f"    bic     w0, w0, w0, asr #31")
            lines.append(f"    cmp     w0, #255")
            lines.append(f"    csel    w0, w26, w0, gt")
            off = oc + lane * cout
            assert off <= 4095
            lines.append(f"    strb    w0, [x25, #{off}]")


def emit_swar4_epilogue_helper(lines, shift, res):
    lines.append(f".Lepi_swar4_s{shift}_r{int(res)}:")
    for i in range(16):
        lines.append(f"    eor     {XACC_REGS[i]}, {XACC_REGS[i]}, #0x8000800080008000")
    lines.append(f"    mov     x1, x25")
    for lane in range(4):
        for i in range(16):
            xr = XACC_REGS[i]
            lines.append(f"    sbfx    x0, {xr}, #{16 * lane + shift}, #{16 - shift}")
            if res:
                lines.append(f"    ldrb    w20, [x1, #{i}]")
                lines.append(f"    add     w0, w0, w20")
            lines.append(f"    bic     w0, w0, w0, asr #31")
            lines.append(f"    cmp     w0, #255")
            lines.append(f"    csel    w0, w26, w0, gt")
            lines.append(f"    strb    w0, [x1, #{i}]")
        if lane < 3:
            lines.append(f"    add     x1, x1, x19")
    lines.append(f"    add     x25, x25, #16")
    lines.append(f"    ret")


def emit_swar4_2row_epilogue_helper(lines, shift):
    lines.append(f".Lepi_swar4_2row_s{shift}:")
    for i in range(16):
        lines.append(f"    eor     {XACC_REGS[i]}, {XACC_REGS[i]}, #0x8000800080008000")
    lines.append(f"    mov     x1, x25")
    for lane in range(4):
        for i in range(8):
            xr = XACC_REGS[i]
            lines.append(f"    sbfx    x0, {xr}, #{16 * lane + shift}, #{16 - shift}")
            lines.append(f"    bic     w0, w0, w0, asr #31")
            lines.append(f"    cmp     w0, #255")
            lines.append(f"    csel    w0, w26, w0, gt")
            lines.append(f"    strb    w0, [x1, #{i}]")
        if lane < 3:
            lines.append(f"    add     x1, x1, x19")
    lines.append(f"    add     x1, x25, x20")
    for lane in range(4):
        for i in range(8):
            xr = XACC_REGS[8 + i]
            lines.append(f"    sbfx    x0, {xr}, #{16 * lane + shift}, #{16 - shift}")
            lines.append(f"    bic     w0, w0, w0, asr #31")
            lines.append(f"    cmp     w0, #255")
            lines.append(f"    csel    w0, w26, w0, gt")
            lines.append(f"    strb    w0, [x1, #{i}]")
        if lane < 3:
            lines.append(f"    add     x1, x1, x19")
    lines.append(f"    add     x25, x25, #8")
    lines.append(f"    ret")


def emit_pw3_flat_epilogue_helper(lines, shift, res):
    tag = f".Lepi_pw3f_s{shift}_r{int(res)}"
    lines.append(f"{tag}:")
    lines.append(f"    movz    x20, #0x0010, lsl #16")
    lines.append(f"    orr     x20, x20, x20, lsl #21")
    lines.append(f"    orr     x20, x20, x20, lsl #42")
    for i in range(16):
        lines.append(f"    eor     {XACC_REGS[i]}, {XACC_REGS[i]}, x20")
    lines.append(f"    mov     x1, x25")
    for i in range(16):
        xr = XACC_REGS[i]
        lines.append(f"    sbfx    x0, {xr}, #{shift}, #{21 - shift}")
        if res:
            lines.append(f"    ldrb    w20, [x1, #{i}]")
            lines.append(f"    add     w0, w0, w20")
        lines.append(f"    bic     w0, w0, w0, asr #31")
        lines.append(f"    cmp     w0, #255")
        lines.append(f"    csel    w0, w26, w0, gt")
        lines.append(f"    strb    w0, [x1, #{i}]")
    lines.append(f"    cmp     x23, #1")
    lines.append(f"    b.eq    {tag}_done")
    for lane, dreg in ((1, "x19"), (2, "x18")):
        lines.append(f"    add     x1, x1, {dreg}")
        for i in range(16):
            xr = XACC_REGS[i]
            lines.append(f"    sbfx    x0, {xr}, #{21 * lane + shift}, #{21 - shift}")
            if res:
                lines.append(f"    ldrb    w20, [x1, #{i}]")
                lines.append(f"    add     w0, w0, w20")
            lines.append(f"    bic     w0, w0, w0, asr #31")
            lines.append(f"    cmp     w0, #255")
            lines.append(f"    csel    w0, w26, w0, gt")
            lines.append(f"    strb    w0, [x1, #{i}]")
    lines.append(f"{tag}_done:")
    lines.append(f"    add     x25, x25, #16")
    lines.append(f"    ret")


def emit_conv3x3_swar4_24ch(lines, cfg, in_buf_off, out_buf_off, out_padded, needed_swar4, save_area, pack_off):
    name = cfg["name"]
    cin, cout = cfg["cin"], cfg["cout"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    shift = cfg["shift"]
    W, B = cfg["w"], cfg["b"]
    assert cin == 3 and cout == 24 and w_out % 4 == 0

    for oc in range(cout):
        neg = sum(W[oc][ic][ky][kx] for ic in range(cin) for ky in range(3) for kx in range(3) if W[oc][ic][ky][kx] < 0)
        pos = sum(W[oc][ic][ky][kx] for ic in range(cin) for ky in range(3) for kx in range(3) if W[oc][ic][ky][kx] > 0)
        assert B[oc] + SWAR16_BIAS + 255 * neg - 255 >= 0
        assert B[oc] + SWAR16_BIAS + 255 * pos + 255 <= 65535

    in_row_stride = (w_out + 2) * cin
    out_row_stride = (w_out + (2 if out_padded else 0)) * cout
    out_start_off = out_buf_off + (out_row_stride + cout if out_padded else 0)
    in_row_gap = in_row_stride - w_out * cin
    out_row_gap = out_row_stride - w_out * cout

    lines.append(f"    // === {name}: Conv3x3 {cin}->{cout}, {h_out}x{w_out}, shift={shift} [SINGLE-PASS 24ch SWAR-4] ===")
    emit_add_imm(lines, "x24", "x21", in_buf_off)
    emit_add_imm(lines, "x25", "x21", out_start_off)
    lines.append(f"    mov     x22, #{h_out}")
    lines.append(f".L{name}_y:")
    lines.append(f"    mov     x23, #{w_out // 4}")
    lines.append(f".L{name}_x:")

    for i in range(24):
        emit_broadcast16(lines, CONV1_WREGS[i], CONV1_XREGS[i], B[i])

    w_insts = 0
    for ky in range(3):
        for ic in range(cin):
            used = [any(W[i][ic][ky][kx] != 0 for i in range(24)) for kx in range(3)]
            if not any(used):
                continue
            base = ky * in_row_stride + ic
            first_kx = next(kx for kx in range(3) if used[kx])
            last_kx = max(kx for kx in range(3) if used[kx])
            lines.append(f"    ldrb    w1, [x24, #{base + first_kx * cin}]")
            lines.append(f"    ldrb    w0, [x24, #{base + (first_kx + 1) * cin}]")
            lines.append(f"    orr     x1, x1, x0, lsl #16")
            lines.append(f"    ldrb    w0, [x24, #{base + (first_kx + 2) * cin}]")
            lines.append(f"    orr     x1, x1, x0, lsl #32")
            lines.append(f"    ldrb    w0, [x24, #{base + (first_kx + 3) * cin}]")
            lines.append(f"    orr     x1, x1, x0, lsl #48")
            for kx in range(first_kx, last_kx + 1):
                if kx > first_kx:
                    lines.append(f"    ldrb    w0, [x24, #{base + (kx + 3) * cin}]")
                    lines.append(f"    lsr     x1, x1, #16")
                    lines.append(f"    orr     x1, x1, x0, lsl #48")
                if used[kx]:
                    for i in range(24):
                        w_insts += emit_weight_mac64(lines, CONV1_XREGS[i], "x1", W[i][ic][ky][kx])

    emit_swar4_epilogue_inline_regs(lines, CONV1_XREGS[16:24], shift, cout, base_off=16)
    needed_swar4.add((shift, False))
    lines.append(f"    mov     x19, #{cout}")
    lines.append(f"    bl      .Lepi_swar4_s{shift}_r0")
    emit_add_imm(lines, "x25", "x25", 4 * cout - 16)
    emit_add_imm(lines, "x24", "x24", 4 * cin)
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .L{name}_x")
    emit_add_imm(lines, "x24", "x24", in_row_gap)
    emit_add_imm(lines, "x25", "x25", out_row_gap)
    lines.append(f"    subs    x22, x22, #1")
    lines.append(f"    b.ne    .L{name}_y")

    lines.append(f"    add     x21, sp, #{save_area}")
    emit_add_imm(lines, "x29", "x21", pack_off)
    return w_insts


def emit_dw3x3_swar4(lines, cfg, in_buf_off, out_buf_off, out_padded, needed_swar4):
    name = cfg["name"]
    c_tot = cfg["cin"]
    h_in, w_in = cfg["h_in"], cfg["w_in"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    stride = cfg["stride"]
    shift = cfg["shift"]
    W, B = cfg["w"], cfg["b"]
    assert w_out % 4 == 0

    for c in range(c_tot):
        neg = sum(W[c][0][ky][kx] for ky in range(3) for kx in range(3) if W[c][0][ky][kx] < 0)
        pos = sum(W[c][0][ky][kx] for ky in range(3) for kx in range(3) if W[c][0][ky][kx] > 0)
        assert B[c] + SWAR16_BIAS + 255 * neg - 255 >= 0
        assert B[c] + SWAR16_BIAS + 255 * pos + 255 <= 65535

    in_row_stride = (w_in + 2) * c_tot
    out_row_stride = (w_out + (2 if out_padded else 0)) * c_tot
    out_start_off = out_buf_off + (out_row_stride + c_tot if out_padded else 0)
    in_x_step = 4 * stride * c_tot
    in_row_gap = stride * in_row_stride - w_out * stride * c_tot
    out_row_gap = out_row_stride - w_out * c_tot

    lines.append(f"    // === {name}: DW3x3 {c_tot}ch, {h_in}x{w_in}->s{stride}->{h_out}x{w_out}, shift={shift} [SWAR-4 EOR/SBFX] ===")
    emit_add_imm(lines, "x24", "x21", in_buf_off)
    emit_add_imm(lines, "x25", "x21", out_start_off)
    lines.append(f"    mov     x19, #{c_tot}")
    lines.append(f"    mov     x22, #{h_out}")
    lines.append(f".L{name}_y:")
    lines.append(f"    mov     x23, #{w_out // 4}")
    lines.append(f".L{name}_x:")

    w_insts = 0
    for tile in range(0, c_tot, 16):
        tc = min(16, c_tot - tile)
        for i in range(tc):
            emit_broadcast16(lines, ACC_REGS[i], XACC_REGS[i], B[tile + i])
        for ky in range(3):
            row_base = ky * in_row_stride
            lines.append(f"    add     x27, x24, #{row_base}")
            for i in range(tc):
                c = tile + i
                used = [W[c][0][ky][kx] != 0 for kx in range(3)]
                if not any(used):
                    continue
                if stride == 1:
                    first_kx = next(kx for kx in range(3) if used[kx])
                    last_kx = max(kx for kx in range(3) if used[kx])
                    lines.append(f"    ldrb    w1, [x27, #{c + first_kx * c_tot}]")
                    lines.append(f"    ldrb    w0, [x27, #{c + (first_kx + 1) * c_tot}]")
                    lines.append(f"    orr     x1, x1, x0, lsl #16")
                    lines.append(f"    ldrb    w0, [x27, #{c + (first_kx + 2) * c_tot}]")
                    lines.append(f"    orr     x1, x1, x0, lsl #32")
                    lines.append(f"    ldrb    w0, [x27, #{c + (first_kx + 3) * c_tot}]")
                    lines.append(f"    orr     x1, x1, x0, lsl #48")
                    for kx in range(first_kx, last_kx + 1):
                        if kx > first_kx:
                            lines.append(f"    ldrb    w0, [x27, #{c + (kx + 3) * c_tot}]")
                            lines.append(f"    lsr     x1, x1, #16")
                            lines.append(f"    orr     x1, x1, x0, lsl #48")
                        if used[kx]:
                            w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[c][0][ky][kx])
                else:
                    if used[0] or used[2]:
                        if used[0]:
                            lines.append(f"    ldrb    w1, [x27, #{c}]")
                            lines.append(f"    ldrb    w0, [x27, #{c + 2 * c_tot}]")
                            lines.append(f"    orr     x1, x1, x0, lsl #16")
                            lines.append(f"    ldrb    w0, [x27, #{c + 4 * c_tot}]")
                            lines.append(f"    orr     x1, x1, x0, lsl #32")
                            lines.append(f"    ldrb    w0, [x27, #{c + 6 * c_tot}]")
                            lines.append(f"    orr     x1, x1, x0, lsl #48")
                            w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[c][0][ky][0])
                            if used[2]:
                                lines.append(f"    ldrb    w0, [x27, #{c + 8 * c_tot}]")
                                lines.append(f"    lsr     x1, x1, #16")
                                lines.append(f"    orr     x1, x1, x0, lsl #48")
                                w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[c][0][ky][2])
                        else:
                            lines.append(f"    ldrb    w1, [x27, #{c + 2 * c_tot}]")
                            lines.append(f"    ldrb    w0, [x27, #{c + 4 * c_tot}]")
                            lines.append(f"    orr     x1, x1, x0, lsl #16")
                            lines.append(f"    ldrb    w0, [x27, #{c + 6 * c_tot}]")
                            lines.append(f"    orr     x1, x1, x0, lsl #32")
                            lines.append(f"    ldrb    w0, [x27, #{c + 8 * c_tot}]")
                            lines.append(f"    orr     x1, x1, x0, lsl #48")
                            w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[c][0][ky][2])
                    if used[1]:
                        lines.append(f"    ldrb    w1, [x27, #{c + 1 * c_tot}]")
                        lines.append(f"    ldrb    w0, [x27, #{c + 3 * c_tot}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #16")
                        lines.append(f"    ldrb    w0, [x27, #{c + 5 * c_tot}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #32")
                        lines.append(f"    ldrb    w0, [x27, #{c + 7 * c_tot}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #48")
                        w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[c][0][ky][1])
        if tc == 16:
            needed_swar4.add((shift, False))
            lines.append(f"    bl      .Lepi_swar4_s{shift}_r0")
        else:
            emit_swar4_epilogue_inline_regs(lines, XACC_REGS[:tc], shift, c_tot, base_off=0)
            lines.append(f"    add     x25, x25, #{tc}")

    emit_add_imm(lines, "x24", "x24", in_x_step)
    emit_add_imm(lines, "x25", "x25", 3 * c_tot)
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .L{name}_x")
    emit_add_imm(lines, "x24", "x24", in_row_gap)
    emit_add_imm(lines, "x25", "x25", out_row_gap)
    lines.append(f"    subs    x22, x22, #1")
    lines.append(f"    b.ne    .L{name}_y")
    return w_insts


def emit_dw3x3_swar4_2row(lines, cfg, in_buf_off, out_buf_off, out_padded, needed_swar4_2row):
    name = cfg["name"]
    c_tot = cfg["cin"]
    h_in, w_in = cfg["h_in"], cfg["w_in"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    stride = cfg["stride"]
    shift = cfg["shift"]
    W, B = cfg["w"], cfg["b"]
    assert stride == 1 and w_out % 4 == 0 and h_out % 2 == 0 and c_tot % 8 == 0

    for c in range(c_tot):
        neg = sum(W[c][0][ky][kx] for ky in range(3) for kx in range(3) if W[c][0][ky][kx] < 0)
        pos = sum(W[c][0][ky][kx] for ky in range(3) for kx in range(3) if W[c][0][ky][kx] > 0)
        assert B[c] + SWAR16_BIAS + 255 * neg - 255 >= 0
        assert B[c] + SWAR16_BIAS + 255 * pos + 255 <= 65535

    in_row_stride = (w_in + 2) * c_tot
    out_row_stride = (w_out + (2 if out_padded else 0)) * c_tot
    out_start_off = out_buf_off + (out_row_stride + c_tot if out_padded else 0)
    in_x_step = 4 * c_tot
    in_row_gap = 2 * in_row_stride - w_out * c_tot
    out_row_gap = 2 * out_row_stride - w_out * c_tot

    lines.append(f"    // === {name}: DW3x3 {c_tot}ch, {h_in}x{w_in}->s1->{h_out}x{w_out}, shift={shift} [2-ROW SWAR-4 EOR/SBFX] ===")
    emit_add_imm(lines, "x24", "x21", in_buf_off)
    emit_add_imm(lines, "x25", "x21", out_start_off)
    lines.append(f"    mov     x19, #{c_tot}")
    emit_load_imm32(lines, "w20", out_row_stride)
    lines.append(f"    mov     x22, #{h_out // 2}")
    lines.append(f".L{name}_y:")
    lines.append(f"    mov     x23, #{w_out // 4}")
    lines.append(f".L{name}_x:")

    needed_swar4_2row.add(shift)
    w_insts = 0
    for tile in range(0, c_tot, 8):
        for i in range(8):
            c = tile + i
            emit_broadcast16(lines, ACC_REGS[i], XACC_REGS[i], B[c])
            lines.append(f"    mov     {XACC_REGS[8 + i]}, {XACC_REGS[i]}")

        for in_r in range(4):
            row_base = in_r * in_row_stride
            emit_add_imm(lines, "x27", "x24", row_base)
            for i in range(8):
                c = tile + i
                use0 = [W[c][0][in_r][kx] != 0 if in_r < 3 else False for kx in range(3)]
                use1 = [W[c][0][in_r - 1][kx] != 0 if in_r > 0 else False for kx in range(3)]
                used = [use0[kx] or use1[kx] for kx in range(3)]
                if not any(used):
                    continue
                first_kx = next(kx for kx in range(3) if used[kx])
                last_kx = max(kx for kx in range(3) if used[kx])
                lines.append(f"    ldrb    w1, [x27, #{c + first_kx * c_tot}]")
                lines.append(f"    ldrb    w0, [x27, #{c + (first_kx + 1) * c_tot}]")
                lines.append(f"    orr     x1, x1, x0, lsl #16")
                lines.append(f"    ldrb    w0, [x27, #{c + (first_kx + 2) * c_tot}]")
                lines.append(f"    orr     x1, x1, x0, lsl #32")
                lines.append(f"    ldrb    w0, [x27, #{c + (first_kx + 3) * c_tot}]")
                lines.append(f"    orr     x1, x1, x0, lsl #48")
                for kx in range(first_kx, last_kx + 1):
                    if kx > first_kx:
                        lines.append(f"    ldrb    w0, [x27, #{c + (kx + 3) * c_tot}]")
                        lines.append(f"    lsr     x1, x1, #16")
                        lines.append(f"    orr     x1, x1, x0, lsl #48")
                    if use0[kx]:
                        w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[c][0][in_r][kx])
                    if use1[kx]:
                        w_insts += emit_weight_mac64(lines, XACC_REGS[8 + i], "x1", W[c][0][in_r - 1][kx])

        lines.append(f"    bl      .Lepi_swar4_2row_s{shift}")

    emit_add_imm(lines, "x24", "x24", in_x_step)
    emit_add_imm(lines, "x25", "x25", 3 * c_tot)
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .L{name}_x")
    emit_add_imm(lines, "x24", "x24", in_row_gap)
    emit_add_imm(lines, "x25", "x25", out_row_gap)
    lines.append(f"    subs    x22, x22, #1")
    lines.append(f"    b.ne    .L{name}_y")
    return w_insts


def emit_post_store_scalar(lines, acc_reg, shift, out_off):
    lines.append(f"    asr     {acc_reg}, {acc_reg}, #{shift}")
    lines.append(f"    bic     {acc_reg}, {acc_reg}, {acc_reg}, asr #31")
    lines.append(f"    cmp     {acc_reg}, #255")
    lines.append(f"    csel    {acc_reg}, w26, {acc_reg}, gt")
    lines.append(f"    strb    {acc_reg}, [x25, #{out_off}]")


def emit_dw3x3_scalar(lines, cfg, in_buf_off, out_buf_off, out_padded):
    name = cfg["name"]
    c_tot = cfg["cin"]
    h_in, w_in = cfg["h_in"], cfg["w_in"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    stride = cfg["stride"]
    shift = cfg["shift"]
    W, B = cfg["w"], cfg["b"]
    in_row_stride = (w_in + 2) * c_tot
    out_row_stride = (w_out + (2 if out_padded else 0)) * c_tot
    out_start_off = out_buf_off + (out_row_stride + c_tot if out_padded else 0)
    in_x_step = stride * c_tot
    in_row_gap = stride * in_row_stride - w_out * stride * c_tot
    out_row_gap = out_row_stride - w_out * c_tot

    lines.append(f"    // === {name}: DW3x3 {c_tot}ch, {h_in}x{w_in}->s{stride}->{h_out}x{w_out}, shift={shift} [SCALAR] ===")
    emit_add_imm(lines, "x24", "x21", in_buf_off)
    emit_add_imm(lines, "x25", "x21", out_start_off)
    lines.append(f"    mov     x22, #{h_out}")
    lines.append(f".L{name}_y:")
    lines.append(f"    mov     x23, #{w_out}")
    lines.append(f".L{name}_x:")

    w_insts = 0
    for tile in range(0, c_tot, 16):
        tc = min(16, c_tot - tile)
        for i in range(tc):
            emit_load_imm32(lines, ACC_REGS[i], B[tile + i])
        for ky in range(3):
            for kx in range(3):
                base = ky * in_row_stride + kx * c_tot
                for i in range(tc):
                    w = W[tile + i][0][ky][kx]
                    if w != 0:
                        lines.append(f"    ldrb    w0, [x24, #{base + tile + i}]")
                        w_insts += emit_weight_mac(lines, ACC_REGS[i], "w0", w)
        for i in range(tc):
            emit_post_store_scalar(lines, ACC_REGS[i], shift, tile + i)

    emit_add_imm(lines, "x24", "x24", in_x_step)
    emit_add_imm(lines, "x25", "x25", c_tot)
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .L{name}_x")
    emit_add_imm(lines, "x24", "x24", in_row_gap)
    emit_add_imm(lines, "x25", "x25", out_row_gap)
    lines.append(f"    subs    x22, x22, #1")
    lines.append(f"    b.ne    .L{name}_y")
    return w_insts


def pw_swar4_tiles(cfg):
    """Return (swar4_tile_indices, swar3_tile_indices) for 16-channel tiles of a PW layer."""
    W, B = cfg["w"], cfg["b"]
    cin, cout = cfg["cin"], cfg["cout"]
    n_tiles = cout // 16
    if cfg["w_out"] % 4 != 0 or cin % 4 != 0 or cout % 16 != 0:
        return [], list(range(n_tiles))
    s4, s3 = [], []
    for t in range(n_tiles):
        ok = True
        for i in range(16):
            oc = t * 16 + i
            neg = sum(W[oc][ic][0][0] for ic in range(cin) if W[oc][ic][0][0] < 0)
            pos = sum(W[oc][ic][0][0] for ic in range(cin) if W[oc][ic][0][0] > 0)
            has_7 = any(abs(W[oc][ic][0][0]) == 7 for ic in range(cin))
            margin = 255 if has_7 else 0
            lo = B[oc] + SWAR16_BIAS + 255 * neg - margin
            hi = B[oc] + SWAR16_BIAS + 255 * pos + margin
            if lo < 0 or hi > 65535:
                ok = False
                break
        if ok:
            s4.append(t)
        else:
            s3.append(t)
    return s4, s3


def emit_pw1x1_swar4_tiles(lines, cfg, in_buf_off, out_buf_off, out_padded, needed_swar4, tile_list, suffix=""):
    """4-pixel 16-bit biased scalar SWAR for an arbitrary sorted list of 16-channel tiles."""
    name = cfg["name"] + suffix
    cin, cout = cfg["cin"], cfg["cout"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    shift = cfg["shift"]
    res = bool(cfg.get("residual", False))
    W, B = cfg["w"], cfg["b"]
    assert len(tile_list) > 0 and tile_list == sorted(tile_list)

    t0 = tile_list[0]
    t_last = tile_list[-1]
    span = (t_last - t0 + 1) * 16

    in_row_stride = w_out * cin
    out_row_stride = (w_out + (2 if out_padded else 0)) * cout
    out_start_off = out_buf_off + (out_row_stride + cout if out_padded else 0) + t0 * 16

    lines.append(f"    // === {name}: PW1x1 {cin}->{cout} tiles={tile_list}, {h_out}x{w_out}, res={res}, shift={shift} [SWAR-4] ===")
    lines.append(f"    mov     x19, #{cout}")
    if w_out == 4:
        # 4x4 special case: 1 SWAR-4 group per row -> single y loop!
        emit_add_imm(lines, "x24", "x21", in_buf_off)
        emit_add_imm(lines, "x25", "x21", out_start_off)
        lines.append(f"    mov     x22, #{h_out}")
        lines.append(f".L{name}_y:")
    else:
        emit_add_imm(lines, "x27", "x21", in_buf_off)
        emit_add_imm(lines, "x28", "x21", out_start_off)
        lines.append(f"    mov     x22, #{h_out}")
        lines.append(f".L{name}_y:")
        lines.append(f"    mov     x24, x27")
        lines.append(f"    mov     x25, x28")
        lines.append(f"    mov     x23, #{w_out // 4}")
        lines.append(f".L{name}_x:")

    # 4x-unrolled indexed pre-pack of 4 pixels into [x29 + ic*8]
    lines.append(f"    mov     x2, x24")
    lines.append(f"    add     x3, x2, #{cin}")
    lines.append(f"    add     x4, x3, #{cin}")
    lines.append(f"    add     x5, x4, #{cin}")
    lines.append(f"    mov     x8, x29")
    lines.append(f"    mov     x9, #0")
    lines.append(f".L{name}_pack:")
    for k in range(0, 4, 2):
        lines.append(f"    ldrb    w6, [x2, x9]")
        lines.append(f"    ldrb    w0, [x3, x9]")
        lines.append(f"    orr     x6, x6, x0, lsl #16")
        lines.append(f"    ldrb    w0, [x4, x9]")
        lines.append(f"    orr     x6, x6, x0, lsl #32")
        lines.append(f"    ldrb    w0, [x5, x9]")
        lines.append(f"    orr     x6, x6, x0, lsl #48")
        lines.append(f"    add     x9, x9, #1")
        lines.append(f"    ldrb    w7, [x2, x9]")
        lines.append(f"    ldrb    w0, [x3, x9]")
        lines.append(f"    orr     x7, x7, x0, lsl #16")
        lines.append(f"    ldrb    w0, [x4, x9]")
        lines.append(f"    orr     x7, x7, x0, lsl #32")
        lines.append(f"    ldrb    w0, [x5, x9]")
        lines.append(f"    orr     x7, x7, x0, lsl #48")
        lines.append(f"    add     x9, x9, #1")
        lines.append(f"    stp     x6, x7, [x8], #16")
    lines.append(f"    cmp     x9, #{cin}")
    lines.append(f"    b.ne    .L{name}_pack")

    needed_swar4.add((shift, res))
    w_insts = 0
    prev_t = None
    for t in tile_list:
        if prev_t is not None and t > prev_t + 1:
            emit_add_imm(lines, "x25", "x25", (t - prev_t - 1) * 16)
        tile = t * 16
        for i in range(16):
            emit_broadcast16(lines, ACC_REGS[i], XACC_REGS[i], B[tile + i])
        for ic in range(cin):
            if not any(W[tile + i][ic][0][0] != 0 for i in range(16)):
                continue
            lines.append(f"    ldr     x1, [x29, #{ic * 8}]")
            for i in range(16):
                w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[tile + i][ic][0][0])
        lines.append(f"    bl      .Lepi_swar4_s{shift}_r{int(res)}")
        prev_t = t

    if w_out == 4:
        emit_add_imm(lines, "x24", "x24", in_row_stride)
        emit_add_imm(lines, "x25", "x25", out_row_stride - span)
        lines.append(f"    subs    x22, x22, #1")
        lines.append(f"    b.ne    .L{name}_y")
    else:
        emit_add_imm(lines, "x24", "x24", 4 * cin)
        emit_add_imm(lines, "x25", "x25", 4 * cout - span)
        lines.append(f"    subs    x23, x23, #1")
        lines.append(f"    b.ne    .L{name}_x")
        emit_add_imm(lines, "x27", "x27", in_row_stride)
        emit_add_imm(lines, "x28", "x28", out_row_stride)
        lines.append(f"    subs    x22, x22, #1")
        lines.append(f"    b.ne    .L{name}_y")
    return w_insts


def emit_pw1x1_swar3_flat_tiles(lines, cfg, in_buf_off, out_buf_off, out_padded, needed_pw3f, tile_list, suffix=""):
    """Flat-grid HxW 3-pixel 21-bit SWAR for an arbitrary sorted list of 16-channel tiles."""
    name = cfg["name"] + suffix
    cin, cout = cfg["cin"], cfg["cout"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    n_pix = h_out * w_out
    assert n_pix % 3 == 1 and out_padded and cin % 4 == 0 and cout % 16 == 0
    assert len(tile_list) > 0 and tile_list == sorted(tile_list)
    n_iters = (n_pix + 2) // 3
    shift = cfg["shift"]
    res = bool(cfg.get("residual", False))
    W, B = cfg["w"], cfg["b"]

    for t in tile_list:
        for i in range(16):
            oc = t * 16 + i
            neg = sum(W[oc][ic][0][0] for ic in range(cin) if W[oc][ic][0][0] < 0)
            pos = sum(W[oc][ic][0][0] for ic in range(cin) if W[oc][ic][0][0] > 0)
            assert B[oc] + SWAR21_BIAS + 255 * neg >= 0
            assert B[oc] + SWAR21_BIAS + 255 * pos < (1 << 21)

    t0 = tile_list[0]
    t_last = tile_list[-1]
    span = (t_last - t0 + 1) * 16

    out_row_stride = (w_out + 2) * cout
    out_start_off = out_buf_off + out_row_stride + cout + t0 * 16

    lines.append(f"    // === {name}: PW1x1 {cin}->{cout} tiles={tile_list}, {h_out}x{w_out} ({n_iters} iters), res={res}, shift={shift} [FLAT SWAR-3] ===")
    emit_add_imm(lines, "x24", "x21", in_buf_off)
    emit_add_imm(lines, "x25", "x21", out_start_off)
    lines.append(f"    mov     x22, #0")
    lines.append(f"    mov     x23, #{n_iters}")
    lines.append(f"    mov     x27, #{cout}")
    lines.append(f"    mov     x28, #{3 * cout}")
    lines.append(f".L{name}_p:")

    lines.append(f"    cmp     x22, #{w_out - 1}")
    lines.append(f"    csel    x19, x28, x27, eq")
    lines.append(f"    cmp     x22, #{w_out - 2}")
    lines.append(f"    csel    x18, x28, x27, eq")

    lines.append(f"    mov     x2, x24")
    lines.append(f"    add     x3, x2, #{cin}")
    lines.append(f"    add     x4, x3, #{cin}")
    lines.append(f"    mov     x8, x29")
    lines.append(f"    mov     x9, #0")
    lines.append(f".L{name}_pack:")
    for k in range(0, 4, 2):
        lines.append(f"    ldrb    w6, [x2, x9]")
        lines.append(f"    ldrb    w0, [x3, x9]")
        lines.append(f"    orr     x6, x6, x0, lsl #21")
        lines.append(f"    ldrb    w0, [x4, x9]")
        lines.append(f"    orr     x6, x6, x0, lsl #42")
        lines.append(f"    add     x9, x9, #1")
        lines.append(f"    ldrb    w7, [x2, x9]")
        lines.append(f"    ldrb    w0, [x3, x9]")
        lines.append(f"    orr     x7, x7, x0, lsl #21")
        lines.append(f"    ldrb    w0, [x4, x9]")
        lines.append(f"    orr     x7, x7, x0, lsl #42")
        lines.append(f"    add     x9, x9, #1")
        lines.append(f"    stp     x6, x7, [x8], #16")
    lines.append(f"    cmp     x9, #{cin}")
    lines.append(f"    b.ne    .L{name}_pack")

    needed_pw3f.add((shift, res))
    w_insts = 0
    prev_t = None
    for t in tile_list:
        if prev_t is not None and t > prev_t + 1:
            emit_add_imm(lines, "x25", "x25", (t - prev_t - 1) * 16)
        tile = t * 16
        for i in range(16):
            emit_broadcast21(lines, ACC_REGS[i], XACC_REGS[i], B[tile + i])
        for ic in range(cin):
            if not any(W[tile + i][ic][0][0] != 0 for i in range(16)):
                continue
            lines.append(f"    ldr     x1, [x29, #{ic * 8}]")
            for i in range(16):
                w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[tile + i][ic][0][0])
        lines.append(f"    bl      .Lepi_pw3f_s{shift}_r{int(res)}")
        prev_t = t

    emit_add_imm(lines, "x24", "x24", 3 * cin)
    lines.append(f"    add     x22, x22, #3")
    lines.append(f"    cmp     x22, #{w_out}")
    lines.append(f"    b.lt    .L{name}_nowrap")
    lines.append(f"    sub     x22, x22, #{w_out}")
    emit_add_imm(lines, "x25", "x25", 5 * cout - span)
    lines.append(f"    b       .L{name}_next")
    lines.append(f".L{name}_nowrap:")
    emit_add_imm(lines, "x25", "x25", 3 * cout - span)
    lines.append(f".L{name}_next:")
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .L{name}_p")
    return w_insts


def emit_gap4x4_padded(lines, in_buf_off, gap_buf_off, channels=128):
    row_stride = 6 * channels
    start_off = in_buf_off + row_stride + channels
    lines.append(f"    // === GAP 4x4 (padded 6x6) {channels}ch ===")
    emit_add_imm(lines, "x24", "x21", start_off)
    emit_add_imm(lines, "x25", "x21", gap_buf_off)
    lines.append(f"    mov     x23, #0")
    lines.append(f".Lgap_c:")
    lines.append(f"    add     x0, x24, x23")
    lines.append(f"    mov     w2, #0")
    for r in range(4):
        for c in range(4):
            off = r * row_stride + c * channels
            lines.append(f"    ldrb    w1, [x0, #{off}]")
            lines.append(f"    add     w2, w2, w1")
    lines.append(f"    asr     w2, w2, #4")
    lines.append(f"    strb    w2, [x25, x23]")
    lines.append(f"    add     x23, x23, #1")
    lines.append(f"    cmp     x23, #{channels}")
    lines.append(f"    b.ne    .Lgap_c")


def emit_fc(lines, fc_cfg, gap_buf_off):
    cin, cout = fc_cfg["cin"], fc_cfg["cout"]
    W, B = fc_cfg["w"], fc_cfg["b"]
    lines.append(f"    // === FC {cin}->{cout} (pure immediate int4, 0 data loads) ===")
    emit_add_imm(lines, "x24", "x21", gap_buf_off)
    for o in range(cout):
        emit_load_imm32(lines, ACC_REGS[o], B[o])
    w_insts = 0
    for ic in range(cin):
        if not any(W[o][ic] != 0 for o in range(cout)):
            continue
        lines.append(f"    ldrb    w0, [x24, #{ic}]")
        for o in range(cout):
            w_insts += emit_weight_mac(lines, ACC_REGS[o], "w0", W[o][ic])
    lines.append("    ldr     x1, [sp, #96]")
    lines.append("    cbz     x1, .Lfc_argmax")
    for o in range(cout):
        lines.append(f"    str     {ACC_REGS[o]}, [x1, #{o * 4}]")
    lines.append(".Lfc_argmax:")
    lines.append(f"    mov     w0, #0")
    lines.append(f"    mov     w1, {ACC_REGS[0]}")
    for o in range(1, cout):
        lines.append(f"    cmp     {ACC_REGS[o]}, w1")
        lines.append(f"    csel    w1, {ACC_REGS[o]}, w1, gt")
        lines.append(f"    mov     w12, #{o}")
        lines.append(f"    csel    w0, w12, w0, gt")
    return w_insts


def main():
    in_path = sys.argv[1] if len(sys.argv) > 1 else "model_l2_hybrid_perm.json"
    out_path = sys.argv[2] if len(sys.argv) > 2 else "cifar10_l2_k1.s"
    sym_name = sys.argv[3] if len(sys.argv) > 3 else "cifar10_l2_k1_predict"
    variant = sys.argv[4] if len(sys.argv) > 4 else "o1a"  # "o1a"/"o1b" (or "l1a"/"l1b")

    if variant in ("o1a", "l1a"):
        dw_swar_set = {"dw1", "dw2", "dw3", "dw4", "dw5", "dw6", "dw7"}
        dw_2row_set = {"dw2", "dw3", "dw5", "dw6", "dw7"}
    elif variant in ("o1b", "l1b"):
        dw_swar_set = {"dw1", "dw2", "dw3", "dw4", "dw5", "dw6", "dw7", "dw8", "dw9"}
        dw_2row_set = {"dw2", "dw3", "dw5", "dw6", "dw7"}
    else:
        raise ValueError(f"Unknown variant {variant}")

    with open(in_path, "r") as f:
        m = json.load(f)

    # Dynamic stack buffer layout for arbitrary channel widths
    max_a = 0
    max_b = 34 * 34 * 3
    max_cin = m["fc"]["cin"]
    for idx_l, cfg_l in enumerate(m["layers"]):
        next_dw = (idx_l + 1 < len(m["layers"])) and (m["layers"][idx_l + 1]["kind"] == "dw")
        pad = next_dw or bool(cfg_l.get("residual", False))
        sz = (cfg_l["h_out"] + (2 if pad else 0)) * (cfg_l["w_out"] + (2 if pad else 0)) * cfg_l["cout"]
        if cfg_l["kind"] in ("conv", "pw"):
            max_a = max(max_a, sz)
        else:
            max_b = max(max_b, sz)
        max_cin = max(max_cin, cfg_l["cin"])
    align16 = lambda n: (n + 15) & ~15
    BUF_A_OFF = 0
    BUF_B_OFF = align16(max_a)
    GAP_OFF   = align16(BUF_B_OFF + max_b)
    PACK_OFF  = align16(GAP_OFF + m["fc"]["cin"])
    SCRATCH   = align16(PACK_OFF + max_cin * 8)
    SAVE_AREA = 112
    FRAME     = SAVE_AREA + SCRATCH
    assert FRAME % 16 == 0
    FRAME_HI  = (FRAME // 4096) * 4096
    FRAME_LO  = FRAME - FRAME_HI

    lines = [
        f"// Experiment O ({variant}): Wider 115k 50%-Sparse 100% SWAR-4 Pure-Immediate AArch64",
        "// ZERO .rodata / .data / .bss, ZERO weight loads, ZERO MUL/MADD, ZERO FP/SIMD",
        "    .arch armv8-a",
        "    .text",
        "    .align 4",
        f"    .global {sym_name}",
        f"    .type {sym_name}, %function",
        f"{sym_name}:",
        f"    sub     sp, sp, #{FRAME_HI}",
        f"    sub     sp, sp, #{FRAME_LO}",
        "    stp     x19, x20, [sp, #0]",
        "    stp     x21, x22, [sp, #16]",
        "    stp     x23, x24, [sp, #32]",
        "    stp     x25, x26, [sp, #48]",
        "    stp     x27, x28, [sp, #64]",
        "    stp     x29, x30, [sp, #80]",
        "    str     x1, [sp, #96]",
        "    mov     x19, x0",
        f"    add     x21, sp, #{SAVE_AREA}",
        "    mov     w26, #255",
    ]
    emit_add_imm(lines, "x29", "x21", PACK_OFF)
    lines.append("")
    emit_zero_buf(lines, "in", BUF_B_OFF, 34 * 34 * 3)
    lines.append("    mov     x0, x19")
    emit_add_imm(lines, "x1", "x21", BUF_B_OFF + 34 * 3 + 3)
    lines.extend([
        "    mov     x2, #32",
        ".Lcopy_row:",
        "    mov     x3, #0",
        ".Lcopy_col:",
        "    ldr     x4, [x0, x3]",
        "    str     x4, [x1, x3]",
        "    add     x3, x3, #8",
        "    cmp     x3, #96",
        "    b.ne    .Lcopy_col",
        "    add     x0, x0, #96",
        "    add     x1, x1, #102",
        "    subs    x2, x2, #1",
        "    b.ne    .Lcopy_row",
        "",
    ])

    layers = m["layers"]
    needed_swar4 = set()
    needed_swar4_2row = set()
    needed_pw3f = set()
    total_w_insts = 0
    for idx, cfg in enumerate(layers):
        kind = cfg["kind"]
        res = bool(cfg.get("residual", False))
        next_is_dw = (idx + 1 < len(layers)) and (layers[idx + 1]["kind"] == "dw")
        out_padded = next_is_dw or res
        if kind in ("conv", "pw"):
            in_buf, out_buf = BUF_B_OFF, BUF_A_OFF
        else:
            in_buf, out_buf = BUF_A_OFF, BUF_B_OFF

        if out_padded and not res:
            pad_bytes = (cfg["h_out"] + 2) * (cfg["w_out"] + 2) * cfg["cout"]
            emit_zero_buf(lines, cfg["name"], out_buf, pad_bytes)

        if kind == "conv":
            wi = emit_conv3x3_swar4_24ch(lines, cfg, in_buf, out_buf, out_padded, needed_swar4, SAVE_AREA, PACK_OFF)
        elif kind == "dw":
            if cfg["name"] in dw_2row_set:
                wi = emit_dw3x3_swar4_2row(lines, cfg, in_buf, out_buf, out_padded, needed_swar4_2row)
            elif cfg["name"] in dw_swar_set:
                wi = emit_dw3x3_swar4(lines, cfg, in_buf, out_buf, out_padded, needed_swar4)
            else:
                wi = emit_dw3x3_scalar(lines, cfg, in_buf, out_buf, out_padded)
        elif kind == "pw":
            s4, s3 = pw_swar4_tiles(cfg)
            assert len(s3) == 0, f"Layer {cfg['name']} has non-SWAR4 tiles: {s3}!"
            wi = emit_pw1x1_swar4_tiles(lines, cfg, in_buf, out_buf, out_padded, needed_swar4, s4)
        total_w_insts += wi
        lines.append("")

    emit_gap4x4_padded(lines, BUF_A_OFF, GAP_OFF, channels=m["fc"]["cin"])
    lines.append("")
    wi_fc = emit_fc(lines, m["fc"], GAP_OFF)
    total_w_insts += wi_fc

    lines.extend([
        "",
        "    ldp     x19, x20, [sp, #0]",
        "    ldp     x21, x22, [sp, #16]",
        "    ldp     x23, x24, [sp, #32]",
        "    ldp     x25, x26, [sp, #48]",
        "    ldp     x27, x28, [sp, #64]",
        "    ldp     x29, x30, [sp, #80]",
        f"    add     sp, sp, #{FRAME_LO}",
        f"    add     sp, sp, #{FRAME_HI}",
        "    ret",
        "",
    ])
    for sh, res in sorted(needed_swar4):
        emit_swar4_epilogue_helper(lines, sh, res)
    for sh in sorted(needed_swar4_2row):
        emit_swar4_2row_epilogue_helper(lines, sh)
    for sh, res in sorted(needed_pw3f):
        emit_pw3_flat_epilogue_helper(lines, sh, res)

    lines.extend([
        f"    .size {sym_name}, .-{sym_name}",
        '    .section .note.GNU-stack,"",%progbits',
        "",
    ])

    with open(out_path, "w") as f:
        f.write("\n".join(lines))
    n_inst = sum(1 for s in lines if s.startswith("    ") and not s.strip().startswith("//") and not s.strip().startswith("."))
    print(f"Generated {out_path} ({variant}): {n_inst} insts ({n_inst*4} B = {n_inst*4/1024:.2f} KiB), weight MACs={total_w_insts}")


if __name__ == "__main__":
    main()
