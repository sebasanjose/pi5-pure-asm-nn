#!/usr/bin/env bash
# Native Raspberry Pi 5 reproduction: build with -O3 -mcpu=cortex-a76, audit,
# verify bit-exactness, then run perf stat for 1 and 4 threads with a
# temperature / throttling check before and after every pass.
#
# Usage:  ./benchmarks/repro_pi5.sh
# Env:    PASSES_ASM=20  PASSES_C=10   (inferences per thread = passes * 1000)
#
# Thermal policy (same as the recorded runs):
#   - print measure_temp + get_throttled before/after each pass
#   - if temp >= 75 C, idle until temp < 65 C
#   - abort if temp >= 80 C or any *current* throttling/under-voltage bit is set
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
[ "$(uname -m)" = "aarch64" ] || { echo "ERROR: repro_pi5.sh must run natively on an AArch64 Raspberry Pi 5"; exit 1; }

BUILD="$ROOT/build/pi5"
mkdir -p "$BUILD"
LOG="$BUILD/repro_pi5_$(date +%Y%m%d_%H%M%S).log"
IMG="$ROOT/data/cifar10_test_1000.bin"
PASSES_ASM="${PASSES_ASM:-20}"
PASSES_C="${PASSES_C:-10}"
EV="cycles,instructions,L1-icache-loads,L1-icache-load-misses,L1-dcache-loads,L1-dcache-load-misses,l2d_cache,l2d_cache_refill,branch-misses,stalled-cycles-frontend"

log() { echo "$*" | tee -a "$LOG"; }

temp_c() {
  if command -v vcgencmd >/dev/null 2>&1; then vcgencmd measure_temp | sed -E "s/temp=([0-9.]+).*/\1/"
  else awk '{printf "%.1f", $1/1000}' /sys/class/thermal/thermal_zone0/temp; fi
}
throttled() {
  if command -v vcgencmd >/dev/null 2>&1; then vcgencmd get_throttled | cut -d= -f2; else echo "n/a"; fi
}

thermal_check() {
  local label="$1" t th
  t=$(temp_c); th=$(throttled)
  log "[thermal] $label: temp=${t} C throttled=$th"
  if [ "$th" != "n/a" ]; then
    # low nibble = currently active under-voltage / freq cap / throttling / soft temp limit
    if (( (th & 0xF) != 0 )); then log "HALT: active throttling/under-voltage ($th) at $label"; exit 1; fi
  fi
  if awk "BEGIN{exit !($t >= 80)}"; then log "HALT: temperature ${t} C >= 80 C at $label"; exit 1; fi
  if awk "BEGIN{exit !($t >= 75)}"; then
    log "COOLDOWN: ${t} C >= 75 C, waiting until < 65 C"
    while awk "BEGIN{exit !($(temp_c) >= 65)}"; do sleep 10; done
    log "COOLDOWN done: $(temp_c) C"
  fi
}

log "================================================================"
log "[$(date '+%Y-%m-%d %H:%M:%S %Z')] Pi 5 pure-immediate ASM reproduction"
log "host: $(tr -d '\0' < /proc/device-tree/model 2>/dev/null || uname -a)"
log "gcc: $(gcc --version | head -1)"

thermal_check "before build"
log "=== build (-O3 -mcpu=cortex-a76) ==="
gcc -O3 -mcpu=cortex-a76 -c models/l1_u1b/cifar10_l1_u1b.s -o "$BUILD/cifar10_l1_u1b.o"
gcc -O3 -mcpu=cortex-a76 -c models/l2_v1a/cifar10_l2_v1a.s -o "$BUILD/cifar10_l2_v1a.o"
gcc -O3 -mcpu=cortex-a76 -c benchmarks/cifar10_l1_u_c_baseline.c -Ibenchmarks -o "$BUILD/cifar10_l1_u_c_baseline.o"
gcc -O3 -mcpu=cortex-a76 -c benchmarks/cifar10_l2_v_c_baseline.c -Ibenchmarks -o "$BUILD/cifar10_l2_v_c_baseline.o"
gcc -O3 -mcpu=cortex-a76 -pthread benchmarks/bench_l1_u.c "$BUILD/cifar10_l1_u1b.o" "$BUILD/cifar10_l1_u_c_baseline.o" -o "$BUILD/bench_l1_u"
gcc -O3 -mcpu=cortex-a76 -pthread benchmarks/bench_l2_v.c "$BUILD/cifar10_l2_v1a.o" "$BUILD/cifar10_l2_v_c_baseline.o" -o "$BUILD/bench_l2_v"
size "$BUILD"/cifar10_l1_u1b.o "$BUILD"/cifar10_l2_v1a.o "$BUILD"/*_c_baseline.o | tee -a "$LOG"

log "=== strict pure-immediate audit ==="
for o in cifar10_l1_u1b cifar10_l2_v1a; do python3 audit.py "$BUILD/$o.o" | tee -a "$LOG"; done

thermal_check "before verify"
log "=== bit-exact verification ==="
"$BUILD/bench_l1_u" "$IMG" models/l1_u1b/l1_u_ref_logits_1000.bin 1 1 verify_u | tee -a "$LOG"
"$BUILD/bench_l2_v" "$IMG" models/l2_v1a/l2_v_ref_logits_1000.bin 1 1 verify_v | tee -a "$LOG"

PERF=(perf stat)
command -v perf >/dev/null 2>&1 || { log "WARNING: perf not found; running without perf stat"; PERF=(); }

run() {  # binary ref mode threads passes label
  local bin=$1 ref=$2 mode=$3 threads=$4 passes=$5 label=$6
  thermal_check "before $label"
  log "=== PERF $label: mode=$mode threads=$threads passes=$passes ==="
  if [ ${#PERF[@]} -gt 0 ]; then
    perf stat -e "$EV" "$BUILD/$bin" "$IMG" "$ref" "$passes" "$threads" "$mode" 2>&1 | tee -a "$LOG"
  else
    "$BUILD/$bin" "$IMG" "$ref" "$passes" "$threads" "$mode" 2>&1 | tee -a "$LOG"
  fi
  thermal_check "after $label"
}

RU=models/l1_u1b/l1_u_ref_logits_1000.bin
RV=models/l2_v1a/l2_v_ref_logits_1000.bin
run bench_l1_u "$RU" u1b 1 "$PASSES_ASM" "U1b 1T"
run bench_l1_u "$RU" u1b 4 "$PASSES_ASM" "U1b 4T"
run bench_l1_u "$RU" c_u 1 "$PASSES_ASM" "C-NEON-U 1T"
run bench_l1_u "$RU" c_u 4 "$PASSES_C"   "C-NEON-U 4T"
run bench_l2_v "$RV" v1a 1 5             "V1a 1T"
run bench_l2_v "$RV" v1a 4 5             "V1a 4T"
run bench_l2_v "$RV" c_v 1 2             "C-NEON-V 1T"
run bench_l2_v "$RV" c_v 4 2             "C-NEON-V 4T"

thermal_check "final"
log "[$(date '+%Y-%m-%d %H:%M:%S %Z')] reproduction complete; log: $LOG"
