/*
 * Bit-exact -O3 C baseline for Experiment O (Wider 115,408-weight Residual CNN).
 * Exact same integer math as Python & pure-immediate AArch64 assembly,
 * reading weights from .rodata.
 */
#include <stdint.h>
#include <string.h>
#include "model_l2_v_weights.h"

static inline uint8_t clamp_u8(int32_t v) {
    if (v < 0) return 0;
    if (v > 255) return 255;
    return (uint8_t)v;
}

static void conv3x3_s1_pad(
    const uint8_t *in_pad, uint8_t *out_pad,
    int H, int W, int Cin, int Cout,
    const int8_t *wt, const int32_t *bias, int shift
) {
    int in_rs = (W + 2) * Cin;
    int out_rs = (W + 2) * Cout;
    memset(out_pad, 0, (size_t)(H + 2) * (size_t)out_rs);
    for (int y = 0; y < H; y++) {
        for (int x = 0; x < W; x++) {
            uint8_t *op = out_pad + (y + 1) * out_rs + (x + 1) * Cout;
            for (int oc = 0; oc < Cout; oc++) {
                int32_t acc = bias[oc];
                const int8_t *w_oc = wt + oc * Cin * 9;
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        const uint8_t *ip = in_pad + (y + ky) * in_rs + (x + kx) * Cin;
                        for (int ic = 0; ic < Cin; ic++) {
                            acc += (int32_t)ip[ic] * (int32_t)w_oc[ic * 9 + ky * 3 + kx];
                        }
                    }
                }
                op[oc] = clamp_u8(acc >> shift);
            }
        }
    }
}

static void dw3x3(
    const uint8_t *in_pad, uint8_t *out,
    int Hin, int Win, int Hout, int Wout, int C, int stride,
    const int8_t *wt, const int32_t *bias, int shift
) {
    (void)Hin;
    int in_rs = (Win + 2) * C;
    for (int y = 0; y < Hout; y++) {
        for (int x = 0; x < Wout; x++) {
            uint8_t *op = out + (y * Wout + x) * C;
            for (int c = 0; c < C; c++) {
                int32_t acc = bias[c];
                const int8_t *w_c = wt + c * 9;
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        acc += (int32_t)in_pad[(y * stride + ky) * in_rs + (x * stride + kx) * C + c]
                             * (int32_t)w_c[ky * 3 + kx];
                    }
                }
                op[c] = clamp_u8(acc >> shift);
            }
        }
    }
}

static void pw1x1_pad(
    const uint8_t *in, uint8_t *out_pad,
    int H, int W, int Cin, int Cout,
    const int8_t *wt, const int32_t *bias, int shift, int residual
) {
    int out_rs = (W + 2) * Cout;
    if (!residual) {
        memset(out_pad, 0, (size_t)(H + 2) * (size_t)out_rs);
    }
    for (int y = 0; y < H; y++) {
        for (int x = 0; x < W; x++) {
            const uint8_t *ip = in + (y * W + x) * Cin;
            uint8_t *op = out_pad + (y + 1) * out_rs + (x + 1) * Cout;
            for (int oc = 0; oc < Cout; oc++) {
                int32_t acc = bias[oc];
                const int8_t *w_oc = wt + oc * Cin;
                for (int ic = 0; ic < Cin; ic++) {
                    acc += (int32_t)ip[ic] * (int32_t)w_oc[ic];
                }
                int32_t val = acc >> shift;
                if (residual) {
                    val += (int32_t)op[oc];
                }
                op[oc] = clamp_u8(val);
            }
        }
    }
}

int cifar10_l2_v_c_predict(const uint8_t *img, int32_t *logits_out) {
    uint8_t buf_a[27744];
    uint8_t buf_b[12288];
    uint8_t gap[160];

    memset(buf_b, 0, 34 * 34 * 3);
    for (int y = 0; y < 32; y++) {
        memcpy(buf_b + (y + 1) * 34 * 3 + 3, img + y * 32 * 3, 32 * 3);
    }

    conv3x3_s1_pad(buf_b, buf_a, 32, 32,   3,  24, W_CONV1, B_CONV1, SHIFT_CONV1);
    dw3x3(buf_a, buf_b, 32, 32, 16, 16,  24, 2, W_DW1, B_DW1, SHIFT_DW1);
    pw1x1_pad(buf_b, buf_a, 16, 16,  24,  48, W_PW1, B_PW1, SHIFT_PW1, 0);
    dw3x3(buf_a, buf_b, 16, 16, 16, 16,  48, 1, W_DW2, B_DW2, SHIFT_DW2);
    pw1x1_pad(buf_b, buf_a, 16, 16,  48,  48, W_PW2, B_PW2, SHIFT_PW2, 1);
    dw3x3(buf_a, buf_b, 16, 16, 16, 16,  48, 1, W_DW3, B_DW3, SHIFT_DW3);
    pw1x1_pad(buf_b, buf_a, 16, 16,  48,  80, W_PW3, B_PW3, SHIFT_PW3, 0);
    dw3x3(buf_a, buf_b, 16, 16,  8,  8,  80, 2, W_DW4, B_DW4, SHIFT_DW4);
    pw1x1_pad(buf_b, buf_a,  8,  8,  80, 112, W_PW4, B_PW4, SHIFT_PW4, 0);
    dw3x3(buf_a, buf_b,  8,  8,  8,  8, 112, 1, W_DW5, B_DW5, SHIFT_DW5);
    pw1x1_pad(buf_b, buf_a,  8,  8, 112, 112, W_PW5, B_PW5, SHIFT_PW5, 1);
    dw3x3(buf_a, buf_b,  8,  8,  8,  8, 112, 1, W_DW6, B_DW6, SHIFT_DW6);
    pw1x1_pad(buf_b, buf_a,  8,  8, 112, 128, W_PW6, B_PW6, SHIFT_PW6, 0);
    dw3x3(buf_a, buf_b,  8,  8,  8,  8, 128, 1, W_DW7, B_DW7, SHIFT_DW7);
    pw1x1_pad(buf_b, buf_a,  8,  8, 128, 128, W_PW7, B_PW7, SHIFT_PW7, 1);
    dw3x3(buf_a, buf_b,  8,  8,  4,  4, 128, 2, W_DW8, B_DW8, SHIFT_DW8);
    pw1x1_pad(buf_b, buf_a,  4,  4, 128, 160, W_PW8, B_PW8, SHIFT_PW8, 0);
    dw3x3(buf_a, buf_b,  4,  4,  4,  4, 160, 1, W_DW9, B_DW9, SHIFT_DW9);
    pw1x1_pad(buf_b, buf_a,  4,  4, 160, 160, W_PW9, B_PW9, SHIFT_PW9, 1);

    // GAP 4x4 from padded 6x6x160 in buf_a
    for (int c = 0; c < 160; c++) {
        int32_t s = 0;
        for (int y = 0; y < 4; y++) {
            for (int x = 0; x < 4; x++) {
                s += buf_a[((y + 1) * 6 + (x + 1)) * 160 + c];
            }
        }
        gap[c] = (uint8_t)(s >> 4);
    }

    int best_c = 0;
    int32_t best_v = 0;
    for (int oc = 0; oc < 10; oc++) {
        int32_t acc = B_FC[oc];
        const int8_t *w_oc = W_FC + oc * 160;
        for (int ic = 0; ic < 160; ic++) {
            acc += (int32_t)gap[ic] * (int32_t)w_oc[ic];
        }
        if (logits_out) logits_out[oc] = acc;
        if (oc == 0 || acc > best_v) {
            best_v = acc;
            best_c = oc;
        }
    }
    return best_c;
}
