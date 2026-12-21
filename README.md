# Pure-Immediate AArch64 Neural Networks on Raspberry Pi 5

CIFAR-10 classifiers compiled into **plain scalar AArch64 machine code in which the weights are the instructions**.
Every weight is baked into the immediate/shift fields of `add`/`sub` instructions, so the model lives in the
**instruction cache** and inference performs **zero weight loads from data memory**.

- **0 B** of `.rodata` / `.data` / `.bss` in the model objects (checked by `audit.py`)
- **0** multiply, divide, FP or SIMD/NEON instructions, **0** literal-pool loads
- **1,000/1,000 bit-exact** against reference logits (QEMU and native Pi 5)
- **Earlier speed claim withdrawn:** this README previously said 3.1×–3.6× faster than a matching NEON `sdot` C implementation. The Round 1 audit (2026-12-20) showed those C baselines were only partially auto-vectorized scalar C. Against a **hand-tuned NEON `sdot`** kernel for the same models, the pure-assembly kernels are **slower** (tuned NEON is 2.38× faster than AH1a and 1.93× faster than AI2a at 1 thread). The speedup column below is only versus the partially auto-vectorized scalar-C baselines.
- **Current records (lab, Round 1 & 2 audit):** AH1a, 64 KiB L1i, 80.82% 10k (test-set selected), and AI2a, 512 KiB L2, 89.76% 10k (test-set selected). A stratified 5k validation re-check (80.63–80.70% L1i; 89.47–89.67% L2) shows the +0.02 / +0.06 pp test-set gains sit inside selection/sampling noise (not a clean leak-free accuracy estimate, since warm-start anchors and teachers saw all 50k training images). The models shipped in this bundle are earlier milestones.

Hardware for all numbers below: Raspberry Pi 5, BCM2712, 4× Cortex-A76 @ 2.4 GHz, 64 KiB L1i per core,
512 KiB private L2 per core, gcc 14.2 `-O3`.

## Verified Raspberry Pi 5 results

| Model | Where the code lives | `.text` | CIFAR-10 acc (10k) | 4-thread FPS | Speedup vs partially auto-vectorized scalar C |
|---|---|---:|---:|---:|---:|
| **U1b** hybrid int4/APoT SWAR-4 | 64 KiB L1i | 63.88 KiB | **80.32%** | **25,289.6** | **3.11×** |
| **V1a** hybrid int4/Po2 SWAR-4 | 512 KiB L2 | 460.63 KiB | **89.26%** | **9,462.3** | **3.62×** |

Earlier milestones on the same hardware and kernel family:

| Model | Where the code lives | `.text` | CIFAR-10 acc (10k) | 4-thread FPS |
|---|---|---:|---:|---:|
| Q1b hybrid int4/Po2 SWAR-4 | 64 KiB L1i | 63.24 KiB | 77.90% | 25,604 |
| T1b hybrid int4/Po2 SWAR-4 | 64 KiB L1i | 61.88 KiB | 78.93% | 25,396 |
| R1a hybrid int4/Po2 SWAR-4 | 512 KiB L2 | 456.22 KiB | 86.63% | 9,503 |
| S1a hybrid int4/Po2 SWAR-4 | 512 KiB L2 | 460.63 KiB | 88.95% | 9,478 |

| Partially auto-vectorized scalar-C baseline | 1-thread FPS | 4-thread FPS |
|---|---:|---:|
| C-NEON-U (same model as U1b, 80.32%) | 2,038.6 | 8,144.6 |
| C-NEON-V (same model as V1a, 89.26%) | 653.6 | 2,610.9 |

All passes were unthrottled (`vcgencmd get_throttled` = `0xe0000` on these older runs; later runs report `0xf0000`, also sticky history bits only).
These "NEON" baselines are naive GCC-compiled scalar C (only partially auto-vectorized), not hand-tuned NEON `sdot`; they store their weights in data memory.

This repository ships two earlier builds, **U1b** (fits in L1i, 80.32%) and **V1a** (fits in L2, 89.26%), with everything needed to regenerate, audit and verify them.

## The four core ideas

1. **Instruction-cache weights.** A weight is not loaded; it *is* the instruction. `add x13, x13, x1, lsl #2`
   multiplies four packed activations by 4 and accumulates them, with the weight 4 encoded in the opcode and
   shift amount. Negative weights use `sub`. The CPU fetches weights through the instruction path, which has its
   own 64 KiB L1i, effectively doubling the cache available to the model versus a data-side kernel.

2. **4-lane SWAR-4.** One 64-bit register holds four 8-bit activations in 16-bit lanes
   (`a0 | a1<<16 | a2<<32 | a3<<48`). A single scalar `add`/`sub` with a shifted operand applies one weight to
   four pixels at once. No SIMD instructions are used, so the kernel is pure integer scalar code, yet it gets
   4-way data parallelism. 16-bit lanes leave guard bits so partial sums never overflow into the next lane.

3. **Zero-metadata unstructured sparsity.** A zero weight emits **no instruction at all**: 0 bytes of code,
   0 cycles, and no index lists, bitmasks or gathers. Unstructured pruning therefore shrinks both code size and
   runtime directly, unlike dense SIMD where every zero still occupies a lane.

4. **Prune first, then quantize, then polish.**
   1. prune in FP32 with knowledge distillation from a strong teacher (Sparse-FP32: 82.80% for the L1i backbone,
      90.06% for the 115k L2 backbone);
   2. freeze the sparsity masks and the per-layer integer shifts, then run quantization-aware training with
      hybrid **signed int4** (`-8..+8`, non-power-of-two values `±3, ±5, ±6, ±7` cost two shift-add ops) and
      **power-of-two** weights (`{0, ±1, ±2, ±4, ±8}`, one op), plus EMA shadow weights;
   3. **integer-snapped low-LR polish**: re-anchor the latent weights at the exact integer values found by QAT and
      fine-tune at low learning rate. This removed latent-vs-quantized drift and added **+0.41 pts** on L1i
      (79.91% → 80.32%) and **+0.31 pts** on L2 (88.95% → 89.26%) at zero extra instructions.

   On L1i, the ~512 spare instructions left after T1b were spent on **full int4 on `pw4`** (394 two-op weights) and
   **budget-constrained selective 2-term APoT** on `pw5`/`pw6` (32 + 60 weights), which is what took U1b past 80%.

## What the code looks like

Real `objdump -d` output from `U1b`, layer `pw1` (pointwise 16→32, int4 weights), for input channel 0. Each `ldr` reads a
**packed activation** from the stack scratchpad; the weights are in the `add`/`sub` opcodes and shift amounts.
There is not a single weight load:

```text
    1250:	f94003a1 	ldr	x1, [x29]              // 4 packed activations, input channel 0
    1254:	cb010042 	sub	x2, x2, x1             // w = -1
    1258:	cb010063 	sub	x3, x3, x1             // w = -1
    125c:	cb010084 	sub	x4, x4, x1             //            out  -= x
    1260:	cb010484 	sub	x4, x4, x1, lsl #1     //            out  -= 2x   (together w = -3)
    1264:	cb0100c6 	sub	x6, x6, x1             // w = -1
    1268:	8b0100e7 	add	x7, x7, x1             // w = +1
    126c:	8b01014a 	add	x10, x10, x1            // w = +1
    1270:	cb010d6b 	sub	x11, x11, x1, lsl #3    // w = -8
    1274:	cb01058c 	sub	x12, x12, x1, lsl #1    // w = -2
    1278:	8b0101ad 	add	x13, x13, x1            //            out  += x
    127c:	8b0109ad 	add	x13, x13, x1, lsl #2    //            out  += 4x   (together w = +5)
    1280:	cb0105ce 	sub	x14, x14, x1, lsl #1    // w = -2
    1284:	8b0105ef 	add	x15, x15, x1, lsl #1    // w = +2
    1288:	cb010210 	sub	x16, x16, x1            // w = -1
    128c:	8b010e31 	add	x17, x17, x1, lsl #3    //            out  += 8x
    1290:	cb010231 	sub	x17, x17, x1            //            out  -= x    (together w = +7)
```

Output channels whose weight for this input is zero simply have no instruction here.

## Model details

| | U1b | V1a |
|---|---|---|
| Architecture | 6-block depthwise-separable residual CNN, 15,776 logical weights | 9-block depthwise-separable residual CNN, 115,408 weights, 4 residual skips |
| Quantization | signed int4 on conv1, dw1..6, pw1..4, fc; selective 2-term APoT on pw5..6 | hybrid int4 on pw1..4; Po2 on pw5..9 |
| Sparsity | 45.36% overall, 53.52% pointwise | 53.72% pointwise |
| Training | Sparse-FP32-T (82.80%) → fixed-mask QAT + dual-teacher KD (79.91%) → integer-snapped polish (80.32%) | Sparse-FP32-S (90.06%) → QAT-S (S1a, 88.95%) → integer-snapped polish (89.26%) |
| Code size | 65,416 B (63.88 KiB, 99.8% of 64 KiB L1i), 27.36 KiB stack | 471,688 B (460.63 KiB) + 40.61 KiB stack = 501.24 KiB < 512 KiB L2 |
| 1-thread | 158.10 µs/img (6,325.1 FPS), IPC 3.27 | 422.07 µs/img (2,369.3 FPS), IPC 3.15 |
| 4-thread | 158.17 µs/img (25,289.6 FPS), IPC 3.28, 0.03% L1i miss | 422.73 µs/img (9,462.3 FPS), IPC 3.14, 1.07% L1i miss |

## Reproduce

Requirements: `python3`, `qemu-aarch64` (for the QEMU path) and an AArch64 toolchain
(`gcc-aarch64-linux-gnu` + `binutils-aarch64-linux-gnu` on Debian/Ubuntu x86; native `gcc` on the Pi).

### Any host, under QEMU (correctness, audit, code size)

```bash
./benchmarks/repro_qemu.sh
```

This regenerates the assembly from `model_*.json` and checks it is byte-identical to the shipped `.s`,
assembles it, runs `audit.py`, builds static AArch64 binaries, and verifies 1,000/1,000 bit-exact logits for
U1b and V1a (and the naive GCC-C baselines). Expected last line:

```text
REPRO QEMU: PASS  (U1b and V1a: audit PASS, 1000/1000 bit-exact, max_abs_diff = 0)
```

### Raspberry Pi 5 (native speed)

```bash
./benchmarks/repro_pi5.sh
```

Builds with `-O3 -mcpu=cortex-a76`, audits, verifies bit-exactness, then runs `perf stat` at 1 and 4 threads for
U1b, V1a and both naive GCC-C baselines. It prints `vcgencmd measure_temp` and `get_throttled` before and after every
pass, cools down below 65 °C if the temperature reaches 75 °C, and aborts at 80 °C or on active throttling.
Timing numbers are only meaningful on real Pi 5 silicon; QEMU is for correctness only.

### Manual audit

```bash
aarch64-linux-gnu-gcc -c models/l2_v1a/cifar10_l2_v1a.s -o /tmp/v1a.o
python3 audit.py /tmp/v1a.o
```

### Recompile from the model JSON

```bash
python3 compilers/compile_l1_u_aarch64.py models/l1_u1b/model_l1_u.json u1b.s cifar10_l1_u1b_predict --loop-epi
python3 compilers/compile_l2_v_aarch64.py models/l2_v1a/model_l2_v.json v1a.s cifar10_l2_v1a_predict o1a
```

## Repository layout

```text
.
├── README.md
├── LICENSE                      MIT
├── audit.py                     strict ELF/opcode verifier
├── compilers/
│   ├── compile_l1_u_aarch64.py  model JSON -> U1b AArch64 assembly
│   ├── compile_l2_v_aarch64.py  model JSON -> V1a AArch64 assembly
│   ├── export_l1_u_c_weights.py model JSON -> C header for the naive GCC-C baseline
│   └── export_l2_v_c_weights.py
├── models/
│   ├── l1_u1b/   model_l1_u.json, cifar10_l1_u1b.s, l1_u_ref_logits_1000.bin
│   ├── l2_v1a/   model_l2_v.json, cifar10_l2_v1a.s, l2_v_ref_logits_1000.bin
│   └── checkpoints/  sparse_fp32_t_ckpt.pt (L1i stage-1), sparse_fp32_s_ckpt.pt (L2 stage-1),
│                     fp32_o_ckpt.pt (earlier 88.09% FP32 teacher)
├── benchmarks/
│   ├── bench_l1_u.c, bench_l2_v.c                  verification + threaded timing harness
│   ├── cifar10_l1_u_c_baseline.c, model_l1_u_weights.h   naive GCC-C baseline (U, partially auto-vectorized)
│   ├── cifar10_l2_v_c_baseline.c, model_l2_v_weights.h   naive GCC-C baseline (V, partially auto-vectorized)
│   ├── repro_qemu.sh
│   └── repro_pi5.sh
├── data/
│   └── cifar10_test_1000.bin    first 1,000 CIFAR-10 test images + labels
└── social/
    └── 01..04 *.png             diagrams of the four core ideas
```

The diagrams in `social/` illustrate the four core ideas with the U1b / V1a records of that release (superseded by AH1a / AI2a)
(80.32% at 25,290 FPS in 63.88 KiB L1i; 89.26% at 9,462 FPS in 460.63 KiB L2). Diagrams 02 and 03 also
show earlier SWAR-4 and sparsity milestones (Exp C → L1b, L1b → M1b), and diagram 04 keeps the naive
prune-while-quantizing baseline (P1b, 73.90%) for comparison.

## Notes and limitations

- The models are specific to these trained networks; changing weights means recompiling the assembly.
- Speed numbers require real Raspberry Pi 5 hardware; QEMU validates correctness only.
- CIFAR-10 only, for now.
- Accuracy is CIFAR-10 top-1.
- `data/cifar10_test_1000.bin` contains CIFAR-10 test images (Krizhevsky, Nair, Hinton). CIFAR-10 is
  distributed for research use; check its terms before redistributing.
- The training scripts are not bundled; the quantized models, compilers and generated assembly are.

## License

MIT. See [LICENSE](LICENSE).
