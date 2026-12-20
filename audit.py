import subprocess, sys, re, shutil
from collections import Counter

f = sys.argv[1]
od = "aarch64-linux-gnu-objdump" if shutil.which("aarch64-linux-gnu-objdump") else "objdump"
h = subprocess.run([od, "-h", f], capture_output=True, text=True).stdout
secs = {}
for l in h.split("\n"):
    p = l.split()
    if len(p) > 2 and p[0].isdigit():
        secs[p[1]] = int(p[2], 16)
print(f, "sections:", {k: v for k, v in secs.items()})
data_b = sum(v for k, v in secs.items() if k.startswith((".rodata", ".data", ".bss")))
print(" .rodata/.data/.bss bytes:", data_b)
d = subprocess.run([od, "-d", f], capture_output=True, text=True).stdout
mn = []
for l in d.split("\n"):
    m = re.match(r"\s+[0-9a-f]+:\s+[0-9a-f]{8}\s+(\S+)\s*(.*)", l)
    if m:
        mn.append((m.group(1), m.group(2)))
c = Counter(x[0] for x in mn)
print(" insts:", len(mn))
simd = [x for x in mn if re.search(r"\b[vq]\d+\b|\b\d+\.[bhsd]\b", x[1]) or x[0].startswith("f")]
lit = [x for x in mn if x[0].startswith("ldr") and ("=" in x[1] or re.search(r"\bliteral", x[1]))]
mul = [x for x in mn if re.match(r"(mul|madd|msub|mneg|smull|umull|smaddl|umaddl|umsubl|smsubl|sdiv|udiv|adr|adrp)$", x[0])]
print(" mul/div/adr:", len(mul), " fp/simd:", len(simd), " literal ldr:", len(lit))
assert len(mn) > 0 and data_b == 0 and len(mul) == 0 and len(simd) == 0 and len(lit) == 0, "PURE-IMMEDIATE AUDIT FAILED!"
print(" AUDIT: PASS (strict pure-immediate)")
