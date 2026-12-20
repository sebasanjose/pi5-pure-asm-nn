#define _GNU_SOURCE
#include <pthread.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

extern int cifar10_l1_u1b_predict(const uint8_t *img, int32_t *logits_out);
extern int cifar10_l1_t_c_predict(const uint8_t *img, int32_t *logits_out);

#define IMG_MAGIC 0x43494631u
#define REF_MAGIC 0x4C323835u
#define IMG_SIZE 3072
#define NUM_CLASSES 10

typedef struct {
    uint8_t img[IMG_SIZE];
    uint8_t label;
    uint8_t pad[3];
    int32_t old_logits[NUM_CLASSES];
} OldSample;

typedef struct {
    uint8_t label;
    uint8_t pad[3];
    int32_t ref_logits[NUM_CLASSES];
} RefEntry;

typedef int (*pred_fn)(const uint8_t *, int32_t *);

typedef struct {
    int tid;
    const OldSample *samples;
    uint32_t count;
    int passes;
    pred_fn fn;
    int64_t sink;
    double elapsed_s;
} WorkerArg;

static uint64_t now_ns(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC_RAW, &ts);
    return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec;
}

static void *worker(void *arg) {
    WorkerArg *a = (WorkerArg *)arg;
#ifdef __linux__
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(a->tid, &set);
    sched_setaffinity(0, sizeof(set), &set);
#endif
    int64_t s = 0;
    for (uint32_t i = 0; i < 100; i++) s += a->fn(a->samples[i].img, NULL);
    uint64_t t0 = now_ns();
    for (int p = 0; p < a->passes; p++) {
        for (uint32_t i = 0; i < a->count; i++) {
            s += a->fn(a->samples[i].img, NULL);
        }
    }
    uint64_t t1 = now_ns();
    a->sink = s;
    a->elapsed_s = (double)(t1 - t0) * 1e-9;
    return NULL;
}

static int verify_one(const char *name, pred_fn fn, const OldSample *samples, const RefEntry *refs, uint32_t count) {
    uint32_t ex = 0, ok = 0;
    int32_t max_diff = 0;
    for (uint32_t i = 0; i < count; i++) {
        int32_t la[NUM_CLASSES];
        int pa = fn(samples[i].img, la);
        int eq = 1;
        for (int c = 0; c < NUM_CLASSES; c++) {
            int32_t d = la[c] - refs[i].ref_logits[c];
            if (d < 0) d = -d;
            if (d > max_diff) max_diff = d;
            if (d != 0) eq = 0;
        }
        if (eq) ex++;
        if (pa == refs[i].label) ok++;
    }
    printf("VERIFY %-8s: %u/%u bit-exact (max_abs_diff=%d) | acc=%u/%u (%.2f%%)\n",
           name, ex, count, max_diff, ok, count, 100.0 * ok / count);
    return (ex == count && max_diff == 0) ? 0 : 1;
}

static RefEntry *load_refs(const char *ref_path, uint32_t count) {
    FILE *fr = fopen(ref_path, "rb");
    if (!fr) { perror(ref_path); return NULL; }
    uint32_t rhdr[2];
    if (fread(rhdr, sizeof(uint32_t), 2, fr) != 2 || rhdr[0] != REF_MAGIC || rhdr[1] != count) {
        fclose(fr); return NULL;
    }
    RefEntry *refs = (RefEntry *)malloc(count * sizeof(RefEntry));
    if (fread(refs, sizeof(RefEntry), count, fr) != count) {
        free(refs); fclose(fr); return NULL;
    }
    fclose(fr);
    return refs;
}

int main(int argc, char **argv) {
    const char *img_path = (argc > 1) ? argv[1] : "data/cifar10_test_1000.bin";
    const char *ref_path = (argc > 2) ? argv[2] : "models/l1_u1b/l1_u_ref_logits_1000.bin";
    int passes = (argc > 3) ? atoi(argv[3]) : 20;
    int threads = (argc > 4) ? atoi(argv[4]) : 1;
    const char *mode = (argc > 5) ? argv[5] : "verify_q";

    FILE *fi = fopen(img_path, "rb");
    if (!fi) { perror(img_path); return 1; }
    uint32_t ihdr[2];
    if (fread(ihdr, sizeof(uint32_t), 2, fi) != 2 || ihdr[0] != IMG_MAGIC) return 1;
    uint32_t count = ihdr[1];
    OldSample *samples = (OldSample *)malloc(count * sizeof(OldSample));
    if (fread(samples, sizeof(OldSample), count, fi) != count) return 1;
    fclose(fi);

    if (strcmp(mode, "verify_u") == 0) {
        RefEntry *refs = load_refs(ref_path, count);
        if (!refs) return 1;
        int err = 0;
        err |= verify_one("U1b", cifar10_l1_u1b_predict, samples, refs, count);
        err |= verify_one("C-NEON-U", cifar10_l1_t_c_predict, samples, refs, count);
        free(refs); free(samples);
        return err ? 2 : 0;
    }

    pred_fn fn = NULL;
    if (strcmp(mode, "u1b") == 0) fn = cifar10_l1_u1b_predict;
    else if (strcmp(mode, "c_u") == 0) fn = cifar10_l1_t_c_predict;
    else { fprintf(stderr, "unknown mode %s\n", mode); return 1; }

    pthread_t th[16];
    WorkerArg args[16];
    uint64_t wall0 = now_ns();
    for (int t = 0; t < threads; t++) {
        args[t] = (WorkerArg){t, samples, count, passes, fn, 0, 0.0};
        pthread_create(&th[t], NULL, worker, &args[t]);
    }
    double max_s = 0.0;
    int64_t total_sink = 0;
    for (int t = 0; t < threads; t++) {
        pthread_join(th[t], NULL);
        if (args[t].elapsed_s > max_s) max_s = args[t].elapsed_s;
        total_sink += args[t].sink;
    }
    uint64_t wall1 = now_ns();
    double wall_s = (double)(wall1 - wall0) * 1e-9;
    double total_inf = (double)threads * passes * count;
    double per_thread_us = (max_s / ((double)passes * count)) * 1e6;
    double fps = total_inf / max_s;
    printf("BENCH mode=%-3s threads=%d infs=%.0f max_t=%.4fs wall=%.4fs | %.2f us/img (per-thread) | %.1f FPS | sink=%lld\n",
           mode, threads, total_inf, max_s, wall_s, per_thread_us, fps, (long long)total_sink);

    free(samples);
    return 0;
}
