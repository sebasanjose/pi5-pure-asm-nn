#!/usr/bin/env python3
"""
Experiment Q: L1i-Resident (<= 64 KiB .text) Sparse 100% SWAR-4 Pure-Immediate AArch64 Compiler.

Innovations for 64 KiB L1i residency:
  1. Single-pass 16-ch SWAR-4 conv1 (stride 1 or 2) using XACC_REGS[0..15] + shared epilogue.
  2. Shared 16-ch DW3x3 tile-packer helpers (.Lpack_dw_tile16_s1 / _s2) — cuts DW code size
     by ~2.4x while preserving full 4-pixel 64-bit SWAR-4 throughput!
  3. 100% 64-bit SWAR-4 Po2 PW layers with zero-overhead unstructured sparsity (0 insts for zeros).
  4. Optional looped 4-lane SWAR-4 epilogue helper (--loop-epi) saving ~2.7 KiB of L1i when needed.

Strict pure-immediate guarantees:
  - 0 B .rodata / .data / .bss
  - 0 mul/madd/msub/div, 0 FP/SIMD, 0 adr/adrp, 0 literal-pool ldr
"""

import argparse
import json
import sys

ACC_REGS = [
    "w2", "w3", "w4", "w5", "w6", "w7", "w8", "w9",
    "w10", "w11", "w12", "w13", "w14", "w15", "w16", "w17",
]
XACC_REGS = [r.replace("w", "x") for r in ACC_REGS]

SWAR16_BIAS = 1 << 15  # 32768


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


def emit_swar4_epilogue_helper(lines, shift, res, looped=False):
    tag = f".Lepi_swar4_s{shift}_r{int(res)}"
    lines.append(f"{tag}:")
    for i in range(16):
        lines.append(f"    eor     {XACC_REGS[i]}, {XACC_REGS[i]}, #0x8000800080008000")
    lines.append(f"    mov     x1, x25")
    if not looped:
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
    else:
        lines.append(f"    mov     w28, #4")
        lines.append(f"{tag}_lane:")
        for i in range(16):
            xr = XACC_REGS[i]
            lines.append(f"    sbfx    x0, {xr}, #{shift}, #{16 - shift}")
            if res:
                lines.append(f"    ldrb    w20, [x1, #{i}]")
                lines.append(f"    add     w0, w0, w20")
            lines.append(f"    bic     w0, w0, w0, asr #31")
            lines.append(f"    cmp     w0, #255")
            lines.append(f"    csel    w0, w26, w0, gt")
            lines.append(f"    strb    w0, [x1, #{i}]")
            lines.append(f"    lsr     {xr}, {xr}, #16")
        lines.append(f"    add     x1, x1, x19")
        lines.append(f"    subs    w28, w28, #1")
        lines.append(f"    b.ne    {tag}_lane")
    lines.append(f"    add     x25, x25, #16")
    lines.append(f"    ret")


def emit_dw_tile_packer_s1(lines):
    """Shared 16-ch DW3x3 stride-1 tile packer.
    Inputs: x0 = in_buf + y*in_row_stride + x*C + tile, x19 = C, x20 = in_row_stride, x29 = PACK_BUF.
    Writes 3 * 16 * 3 * 8 = 1152 bytes at [x29]: offset ((ky*16 + i)*24 + kx*8).
    """
    lines.extend([
        ".Lpack_dw_tile16_s1:",
        "    mov     x8, x29",
        "    mov     x9, #3",
        ".Lpdw1_ky:",
        "    mov     x10, x0",
        "    add     x11, x10, x19",
        "    add     x12, x11, x19",
        "    add     x13, x12, x19",
        "    add     x14, x13, x19",
        "    add     x15, x14, x19",
        "    mov     x16, #0",
        ".Lpdw1_c:",
        "    ldrb    w1, [x10, x16]",
        "    ldrb    w2, [x11, x16]",
        "    orr     x1, x1, x2, lsl #16",
        "    ldrb    w2, [x12, x16]",
        "    orr     x1, x1, x2, lsl #32",
        "    ldrb    w2, [x13, x16]",
        "    orr     x1, x1, x2, lsl #48",
        "    str     x1, [x8, #0]",
        "    ldrb    w2, [x14, x16]",
        "    lsr     x1, x1, #16",
        "    orr     x1, x1, x2, lsl #48",
        "    str     x1, [x8, #8]",
        "    ldrb    w2, [x15, x16]",
        "    lsr     x1, x1, #16",
        "    orr     x1, x1, x2, lsl #48",
        "    str     x1, [x8, #16]",
        "    add     x8, x8, #24",
        "    add     x16, x16, #1",
        "    cmp     x16, #16",
        "    b.ne    .Lpdw1_c",
        "    add     x0, x0, x20",
        "    subs    x9, x9, #1",
        "    b.ne    .Lpdw1_ky",
        "    ret",
    ])


def emit_dw_tile_packer_s2(lines):
    """Shared 16-ch DW3x3 stride-2 tile packer.
    Inputs: x0 = in_buf + 2*y*in_row_stride + 2*x*C + tile, x19 = C, x20 = in_row_stride, x29 = PACK_BUF.
    Writes 3 * 16 * 3 * 8 = 1152 bytes at [x29]: offset ((ky*16 + i)*24 + kx*8).
    """
    lines.extend([
        ".Lpack_dw_tile16_s2:",
        "    mov     x8, x29",
        "    mov     x9, #3",
        "    lsl     x7, x19, #1",
        ".Lpdw2_ky:",
        "    mov     x10, x0",
        "    add     x11, x10, x7",
        "    add     x12, x11, x7",
        "    add     x13, x12, x7",
        "    add     x14, x13, x7",
        "    mov     x16, #0",
        ".Lpdw2_c:",
        "    ldrb    w1, [x10, x16]",
        "    ldrb    w2, [x11, x16]",
        "    orr     x1, x1, x2, lsl #16",
        "    ldrb    w2, [x12, x16]",
        "    orr     x1, x1, x2, lsl #32",
        "    ldrb    w2, [x13, x16]",
        "    orr     x1, x1, x2, lsl #48",
        "    str     x1, [x8, #0]",
        "    ldrb    w2, [x14, x16]",
        "    lsr     x1, x1, #16",
        "    orr     x1, x1, x2, lsl #48",
        "    str     x1, [x8, #16]",
        "    add     x17, x16, x19",
        "    ldrb    w1, [x10, x17]",
        "    ldrb    w2, [x11, x17]",
        "    orr     x1, x1, x2, lsl #16",
        "    ldrb    w2, [x12, x17]",
        "    orr     x1, x1, x2, lsl #32",
        "    ldrb    w2, [x13, x17]",
        "    orr     x1, x1, x2, lsl #48",
        "    str     x1, [x8, #8]",
        "    add     x8, x8, #24",
        "    add     x16, x16, #1",
        "    cmp     x16, #16",
        "    b.ne    .Lpdw2_c",
        "    add     x0, x0, x20",
        "    subs    x9, x9, #1",
        "    b.ne    .Lpdw2_ky",
        "    ret",
    ])


def emit_conv3x3_swar4_16ch(lines, cfg, in_buf_off, out_buf_off, out_padded, needed_swar4):
    name = cfg["name"]
    cin, cout = cfg["cin"], cfg["cout"]
    h_in, w_in = cfg["h_in"], cfg["w_in"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    stride = cfg["stride"]
    shift = cfg["shift"]
    W, B = cfg["w"], cfg["b"]
    assert cin == 3 and cout == 16 and w_out % 4 == 0 and stride in (1, 2)

    for oc in range(cout):
        neg = sum(W[oc][ic][ky][kx] for ic in range(cin) for ky in range(3) for kx in range(3) if W[oc][ic][ky][kx] < 0)
        pos = sum(W[oc][ic][ky][kx] for ic in range(cin) for ky in range(3) for kx in range(3) if W[oc][ic][ky][kx] > 0)
        assert B[oc] + SWAR16_BIAS + 255 * neg - 255 >= 0, f"conv1 oc={oc} underflow"
        assert B[oc] + SWAR16_BIAS + 255 * pos + 255 <= 65535, f"conv1 oc={oc} overflow"

    in_row_stride = (w_in + 2) * cin
    out_row_stride = (w_out + (2 if out_padded else 0)) * cout
    out_start_off = out_buf_off + (out_row_stride + cout if out_padded else 0)
    in_x_step = 4 * stride * cin
    in_row_gap = stride * in_row_stride - w_out * stride * cin
    out_row_gap = out_row_stride - w_out * cout

    lines.append(f"    // === {name}: Conv3x3 {cin}->{cout}, s{stride}, {h_in}x{w_in}->{h_out}x{w_out}, shift={shift} [16ch SWAR-4] ===")
    emit_add_imm(lines, "x24", "x21", in_buf_off)
    emit_add_imm(lines, "x25", "x21", out_start_off)
    lines.append(f"    mov     x19, #{cout}")
    lines.append(f"    mov     x22, #{h_out}")
    lines.append(f".L{name}_y:")
    lines.append(f"    mov     x23, #{w_out // 4}")
    lines.append(f".L{name}_x:")

    for i in range(16):
        emit_broadcast16(lines, ACC_REGS[i], XACC_REGS[i], B[i])

    w_insts = 0
    for ky in range(3):
        for ic in range(cin):
            used = [any(W[i][ic][ky][kx] != 0 for i in range(16)) for kx in range(3)]
            if not any(used):
                continue
            base = ky * in_row_stride + ic
            if stride == 1:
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
                        for i in range(16):
                            w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[i][ic][ky][kx])
            else:
                if used[0] or used[2]:
                    if used[0]:
                        lines.append(f"    ldrb    w1, [x24, #{base}]")
                        lines.append(f"    ldrb    w0, [x24, #{base + 2 * cin}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #16")
                        lines.append(f"    ldrb    w0, [x24, #{base + 4 * cin}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #32")
                        lines.append(f"    ldrb    w0, [x24, #{base + 6 * cin}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #48")
                        for i in range(16):
                            w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[i][ic][ky][0])
                        if used[2]:
                            lines.append(f"    ldrb    w0, [x24, #{base + 8 * cin}]")
                            lines.append(f"    lsr     x1, x1, #16")
                            lines.append(f"    orr     x1, x1, x0, lsl #48")
                            for i in range(16):
                                w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[i][ic][ky][2])
                    else:
                        lines.append(f"    ldrb    w1, [x24, #{base + 2 * cin}]")
                        lines.append(f"    ldrb    w0, [x24, #{base + 4 * cin}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #16")
                        lines.append(f"    ldrb    w0, [x24, #{base + 6 * cin}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #32")
                        lines.append(f"    ldrb    w0, [x24, #{base + 8 * cin}]")
                        lines.append(f"    orr     x1, x1, x0, lsl #48")
                        for i in range(16):
                            w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[i][ic][ky][2])
                if used[1]:
                    lines.append(f"    ldrb    w1, [x24, #{base + 1 * cin}]")
                    lines.append(f"    ldrb    w0, [x24, #{base + 3 * cin}]")
                    lines.append(f"    orr     x1, x1, x0, lsl #16")
                    lines.append(f"    ldrb    w0, [x24, #{base + 5 * cin}]")
                    lines.append(f"    orr     x1, x1, x0, lsl #32")
                    lines.append(f"    ldrb    w0, [x24, #{base + 7 * cin}]")
                    lines.append(f"    orr     x1, x1, x0, lsl #48")
                    for i in range(16):
                        w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[i][ic][ky][1])

    needed_swar4.add((shift, False))
    lines.append(f"    bl      .Lepi_swar4_s{shift}_r0")
    emit_add_imm(lines, "x25", "x25", 3 * cout)
    emit_add_imm(lines, "x24", "x24", in_x_step)
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .L{name}_x")
    emit_add_imm(lines, "x24", "x24", in_row_gap)
    emit_add_imm(lines, "x25", "x25", out_row_gap)
    lines.append(f"    subs    x22, x22, #1")
    lines.append(f"    b.ne    .L{name}_y")
    return w_insts


def emit_dw3x3_swar4_packed(lines, cfg, in_buf_off, out_buf_off, out_padded, needed_swar4, used_packers):
    name = cfg["name"]
    c_tot = cfg["cin"]
    h_in, w_in = cfg["h_in"], cfg["w_in"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    stride = cfg["stride"]
    shift = cfg["shift"]
    W, B = cfg["w"], cfg["b"]
    assert w_out % 4 == 0 and c_tot % 16 == 0 and stride in (1, 2)

    for c in range(c_tot):
        neg = sum(W[c][0][ky][kx] for ky in range(3) for kx in range(3) if W[c][0][ky][kx] < 0)
        pos = sum(W[c][0][ky][kx] for ky in range(3) for kx in range(3) if W[c][0][ky][kx] > 0)
        assert B[c] + SWAR16_BIAS + 255 * neg - 255 >= 0, f"{name} c={c} underflow"
        assert B[c] + SWAR16_BIAS + 255 * pos + 255 <= 65535, f"{name} c={c} overflow"

    in_row_stride = (w_in + 2) * c_tot
    out_row_stride = (w_out + (2 if out_padded else 0)) * c_tot
    out_start_off = out_buf_off + (out_row_stride + c_tot if out_padded else 0)
    in_x_step = 4 * stride * c_tot
    in_row_gap = stride * in_row_stride - w_out * stride * c_tot
    out_row_gap = out_row_stride - w_out * c_tot

    used_packers.add(stride)
    needed_swar4.add((shift, False))
    packer_fn = ".Lpack_dw_tile16_s1" if stride == 1 else ".Lpack_dw_tile16_s2"

    lines.append(f"    // === {name}: DW3x3 {c_tot}ch, {h_in}x{w_in}->s{stride}->{h_out}x{w_out}, shift={shift} [PACKED SWAR-4] ===")
    emit_add_imm(lines, "x24", "x21", in_buf_off)
    emit_add_imm(lines, "x25", "x21", out_start_off)
    lines.append(f"    mov     x19, #{c_tot}")
    emit_load_imm32(lines, "w20", in_row_stride)
    lines.append(f"    mov     x22, #{h_out}")
    lines.append(f".L{name}_y:")
    lines.append(f"    mov     x23, #{w_out // 4}")
    lines.append(f".L{name}_x:")

    w_insts = 0
    for tile in range(0, c_tot, 16):
        emit_add_imm(lines, "x0", "x24", tile)
        lines.append(f"    bl      {packer_fn}")
        for i in range(16):
            emit_broadcast16(lines, ACC_REGS[i], XACC_REGS[i], B[tile + i])
        for ky in range(3):
            for i in range(16):
                c = tile + i
                for kx in range(3):
                    w = W[c][0][ky][kx]
                    if w != 0:
                        off = (ky * 16 + i) * 24 + kx * 8
                        lines.append(f"    ldr     x1, [x29, #{off}]")
                        w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", w)
        lines.append(f"    bl      .Lepi_swar4_s{shift}_r0")

    emit_add_imm(lines, "x24", "x24", in_x_step)
    emit_add_imm(lines, "x25", "x25", 3 * c_tot)
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .L{name}_x")
    emit_add_imm(lines, "x24", "x24", in_row_gap)
    emit_add_imm(lines, "x25", "x25", out_row_gap)
    lines.append(f"    subs    x22, x22, #1")
    lines.append(f"    b.ne    .L{name}_y")
    return w_insts


def emit_pw1x1_swar4(lines, cfg, in_buf_off, out_buf_off, out_padded, needed_swar4):
    name = cfg["name"]
    cin, cout = cfg["cin"], cfg["cout"]
    h_out, w_out = cfg["h_out"], cfg["w_out"]
    shift = cfg["shift"]
    res = bool(cfg.get("residual", False))
    W, B = cfg["w"], cfg["b"]
    assert w_out % 4 == 0 and cin % 4 == 0 and cout % 16 == 0

    for oc in range(cout):
        neg = sum(W[oc][ic][0][0] for ic in range(cin) if W[oc][ic][0][0] < 0)
        pos = sum(W[oc][ic][0][0] for ic in range(cin) if W[oc][ic][0][0] > 0)
        assert B[oc] + SWAR16_BIAS + 255 * neg - 255 >= 0, f"{name} oc={oc} underflow"
        assert B[oc] + SWAR16_BIAS + 255 * pos + 255 <= 65535, f"{name} oc={oc} overflow"

    out_row_stride = (w_out + (2 if out_padded else 0)) * cout
    out_start_off = out_buf_off + (out_row_stride + cout if out_padded else 0)
    out_row_gap = out_row_stride - w_out * cout

    lines.append(f"    // === {name}: PW1x1 {cin}->{cout}, {h_out}x{w_out}, res={res}, shift={shift} [100% SWAR-4] ===")
    emit_add_imm(lines, "x24", "x21", in_buf_off)
    emit_add_imm(lines, "x25", "x21", out_start_off)
    lines.append(f"    mov     x19, #{cout}")
    lines.append(f"    mov     x22, #{h_out}")
    lines.append(f".L{name}_y:")
    lines.append(f"    mov     x23, #{w_out // 4}")
    lines.append(f".L{name}_x:")

    # Pre-pack cin channels x 4 horizontal pixels into [x29, #ic*8]
    lines.append(f"    mov     x2, x24")
    lines.append(f"    add     x3, x2, #{cin}")
    lines.append(f"    add     x4, x3, #{cin}")
    lines.append(f"    add     x5, x4, #{cin}")
    lines.append(f"    mov     x8, x29")
    lines.append(f"    mov     x9, #0")
    lines.append(f".L{name}_pack:")
    for _ in range(2):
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
    for tile in range(0, cout, 16):
        for i in range(16):
            emit_broadcast16(lines, ACC_REGS[i], XACC_REGS[i], B[tile + i])
        for ic in range(cin):
            if not any(W[tile + i][ic][0][0] != 0 for i in range(16)):
                continue
            lines.append(f"    ldr     x1, [x29, #{ic * 8}]")
            for i in range(16):
                w_insts += emit_weight_mac64(lines, XACC_REGS[i], "x1", W[tile + i][ic][0][0])
        lines.append(f"    bl      .Lepi_swar4_s{shift}_r{int(res)}")

    emit_add_imm(lines, "x24", "x24", 4 * cin)
    emit_add_imm(lines, "x25", "x25", 3 * cout)
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .L{name}_x")
    emit_add_imm(lines, "x25", "x25", out_row_gap)
    lines.append(f"    subs    x22, x22, #1")
    lines.append(f"    b.ne    .L{name}_y")
    return w_insts


def emit_gap4x4_padded(lines, in_buf_off, gap_buf_off, channels):
    row_stride = 6 * channels
    start_off = in_buf_off + row_stride + channels
    lines.append(f"    // === GAP 4x4 (padded 6x6x{channels}) ===")
    emit_add_imm(lines, "x24", "x21", start_off)
    emit_add_imm(lines, "x25", "x21", gap_buf_off)
    lines.append(f"    mov     x22, #0")
    lines.append(f".Lgap_c:")
    lines.append(f"    mov     w0, #0")
    lines.append(f"    add     x2, x24, x22")
    lines.append(f"    mov     x23, #4")
    lines.append(f".Lgap_y:")
    for px in range(4):
        lines.append(f"    ldrb    w1, [x2, #{px * channels}]")
        lines.append(f"    add     w0, w0, w1")
    emit_add_imm(lines, "x2", "x2", row_stride)
    lines.append(f"    subs    x23, x23, #1")
    lines.append(f"    b.ne    .Lgap_y")
    lines.append(f"    lsr     w0, w0, #4")
    lines.append(f"    strb    w0, [x25, x22]")
    lines.append(f"    add     x22, x22, #1")
    lines.append(f"    cmp     x22, #{channels}")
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


def compile_model(in_path, out_path, sym_name, loop_epi=False):
    with open(in_path, "r") as f:
        m = json.load(f)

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
    PACK_SZ   = max(max_cin * 8, 1152)
    SCRATCH   = align16(PACK_OFF + PACK_SZ)
    SAVE_AREA = 112
    FRAME     = SAVE_AREA + SCRATCH
    assert FRAME % 16 == 0
    FRAME_HI  = (FRAME // 4096) * 4096
    FRAME_LO  = FRAME - FRAME_HI

    lines = [
        f"// Experiment Q: L1i-Resident (<=64 KiB) Sparse 100% SWAR-4 Pure-Immediate AArch64",
        f"// loop_epi={loop_epi}, stack_frame={FRAME} B ({FRAME/1024:.2f} KiB)",
        "// ZERO .rodata / .data / .bss, ZERO weight loads, ZERO MUL/MADD, ZERO FP/SIMD",
        "    .arch armv8-a",
        "    .text",
        "    .align 4",
        f"    .global {sym_name}",
        f"    .type {sym_name}, %function",
        f"{sym_name}:",
    ]
    if FRAME_HI > 0:
        lines.append(f"    sub     sp, sp, #{FRAME_HI}")
    if FRAME_LO > 0:
        lines.append(f"    sub     sp, sp, #{FRAME_LO}")
    lines.extend([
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
    ])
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
    used_packers = set()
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
            wi = emit_conv3x3_swar4_16ch(lines, cfg, in_buf, out_buf, out_padded, needed_swar4)
        elif kind == "dw":
            wi = emit_dw3x3_swar4_packed(lines, cfg, in_buf, out_buf, out_padded, needed_swar4, used_packers)
        elif kind == "pw":
            wi = emit_pw1x1_swar4(lines, cfg, in_buf, out_buf, out_padded, needed_swar4)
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
    ])
    if FRAME_LO > 0:
        lines.append(f"    add     sp, sp, #{FRAME_LO}")
    if FRAME_HI > 0:
        lines.append(f"    add     sp, sp, #{FRAME_HI}")
    lines.extend(["    ret", ""])

    if 1 in used_packers:
        emit_dw_tile_packer_s1(lines)
        lines.append("")
    if 2 in used_packers:
        emit_dw_tile_packer_s2(lines)
        lines.append("")
    for sh, res in sorted(needed_swar4):
        emit_swar4_epilogue_helper(lines, sh, res, looped=loop_epi)
        lines.append("")

    lines.extend([
        f"    .size {sym_name}, .-{sym_name}",
        '    .section .note.GNU-stack,"",%progbits',
        "",
    ])

    with open(out_path, "w") as f:
        f.write("\n".join(lines))
    n_inst = sum(1 for s in lines if s.startswith("    ") and not s.strip().startswith("//") and not s.strip().startswith("."))
    print(f"Generated {out_path} (loop_epi={loop_epi}): {n_inst} insts ({n_inst*4} B = {n_inst*4/1024:.2f} KiB), stack={FRAME/1024:.2f} KiB, weight_MACs={total_w_insts}")
    return n_inst * 4


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("in_json")
    p.add_argument("out_s")
    p.add_argument("sym_name")
    p.add_argument("--loop-epi", action="store_true")
    args = p.parse_args()
    compile_model(args.in_json, args.out_s, args.sym_name, loop_epi=args.loop_epi)
