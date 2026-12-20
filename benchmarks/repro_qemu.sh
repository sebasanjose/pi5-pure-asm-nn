#!/usr/bin/env bash
# Reproduce U1b (L1i) and V1a (L2) on any host: regenerate assembly from the
# model JSON, assemble, run the strict pure-immediate audit, and verify
# 1,000/1,000 bit-exact logits under qemu-aarch64.
#
# Usage:  ./benchmarks/repro_qemu.sh
# Needs:  python3, qemu-aarch64, and an AArch64 assembler/linker.
#         On x86 hosts: aarch64-linux-gnu-gcc (Debian/Ubuntu: gcc-aarch64-linux-gnu).
#         On an AArch64 host (e.g. Raspberry Pi 5) native gcc is used.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
BUILD="$ROOT/build/qemu"
rm -rf "$BUILD"; mkdir -p "$BUILD"

if command -v aarch64-linux-gnu-gcc >/dev/null 2>&1 && [ "$(uname -m)" != "aarch64" ]; then
  CC=aarch64-linux-gnu-gcc
  SIZE=aarch64-linux-gnu-size
else
  CC=gcc
  SIZE=size
fi
command -v qemu-aarch64 >/dev/null 2>&1 || { echo "ERROR: qemu-aarch64 not found"; exit 1; }
echo "compiler: $CC ($($CC --version | head -1))"
echo "emulator: $(qemu-aarch64 --version | head -1)"

IMG="$ROOT/data/cifar10_test_1000.bin"
fail() { echo "FAILED: $*"; exit 1; }

echo
echo "=== [1/4] Regenerate AArch64 assembly from model JSON ==="
python3 compilers/compile_l1_u_aarch64.py models/l1_u1b/model_l1_u.json "$BUILD/cifar10_l1_u1b.s" cifar10_l1_u1b_predict --loop-epi
cmp "$BUILD/cifar10_l1_u1b.s" models/l1_u1b/cifar10_l1_u1b.s || fail "U1b regenerated .s differs from shipped .s"
echo "U1b: regenerated .s is byte-identical to models/l1_u1b/cifar10_l1_u1b.s"
python3 compilers/compile_l2_v_aarch64.py models/l2_v1a/model_l2_v.json "$BUILD/cifar10_l2_v1a.s" cifar10_l2_v1a_predict o1a
cmp "$BUILD/cifar10_l2_v1a.s" models/l2_v1a/cifar10_l2_v1a.s || fail "V1a regenerated .s differs from shipped .s"
echo "V1a: regenerated .s is byte-identical to models/l2_v1a/cifar10_l2_v1a.s"

echo
echo "=== [2/4] Assemble + strict pure-immediate audit (audit.py) ==="
$CC -O3 -c "$BUILD/cifar10_l1_u1b.s" -o "$BUILD/cifar10_l1_u1b.o"
$CC -O3 -c "$BUILD/cifar10_l2_v1a.s" -o "$BUILD/cifar10_l2_v1a.o"
for o in cifar10_l1_u1b cifar10_l2_v1a; do
  python3 audit.py "$BUILD/$o.o" | tee "$BUILD/$o.audit.txt"
  grep -q "AUDIT: PASS" "$BUILD/$o.audit.txt" || fail "audit failed for $o"
  echo "$o: $($SIZE $BUILD/$o.o | awk 'NR==2{print "text="$1" B data="$2" B bss="$3" B"}')"
done

echo
echo "=== [3/4] Build static AArch64 verification binaries (ASM + matching NEON C) ==="
$CC -O3 -static -pthread benchmarks/bench_l1_u.c "$BUILD/cifar10_l1_u1b.o" \
    benchmarks/cifar10_l1_u_c_baseline.c -Ibenchmarks -o "$BUILD/bench_l1_u"
$CC -O3 -static -pthread benchmarks/bench_l2_v.c "$BUILD/cifar10_l2_v1a.o" \
    benchmarks/cifar10_l2_v_c_baseline.c -Ibenchmarks -o "$BUILD/bench_l2_v"

echo
echo "=== [4/4] qemu-aarch64 bit-exact verification (1,000 CIFAR-10 test images) ==="
qemu-aarch64 "$BUILD/bench_l1_u" "$IMG" models/l1_u1b/l1_u_ref_logits_1000.bin 1 1 verify_u | tee "$BUILD/verify_u.txt"
qemu-aarch64 "$BUILD/bench_l2_v" "$IMG" models/l2_v1a/l2_v_ref_logits_1000.bin 1 1 verify_v | tee "$BUILD/verify_v.txt"

grep -qE '^VERIFY U1b +: 1000/1000 bit-exact \(max_abs_diff=0\)' "$BUILD/verify_u.txt" || fail "U1b not 1000/1000 bit-exact"
grep -qE '^VERIFY V1a +: 1000/1000 bit-exact \(max_abs_diff=0\)' "$BUILD/verify_v.txt" || fail "V1a not 1000/1000 bit-exact"
grep -qE '^VERIFY C-NEON-U: 1000/1000 bit-exact \(max_abs_diff=0\)' "$BUILD/verify_u.txt" || fail "C-NEON-U not bit-exact"
grep -qE '^VERIFY C-NEON-V: 1000/1000 bit-exact \(max_abs_diff=0\)' "$BUILD/verify_v.txt" || fail "C-NEON-V not bit-exact"

echo
echo "REPRO QEMU: PASS  (U1b and V1a: audit PASS, 1000/1000 bit-exact, max_abs_diff = 0)"
