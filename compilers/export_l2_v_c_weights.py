#!/usr/bin/env python3
"""Export model_l2_85_int4.json to model_l2_85_weights.h for the -O3 C baseline."""
import json
import sys

def fmt_arr(vals, per_line=16):
    lines = []
    for i in range(0, len(vals), per_line):
        lines.append("    " + ", ".join(str(int(v)) for v in vals[i:i+per_line]))
    return ",\n".join(lines)

def flatten(x):
    if isinstance(x, list):
        out = []
        for item in x:
            out.extend(flatten(item))
        return out
    return [x]

def main():
    in_path = sys.argv[1] if len(sys.argv) > 1 else "models/l2_v1a/model_l2_v.json"
    out_path = sys.argv[2] if len(sys.argv) > 2 else "benchmarks/model_l2_v_weights.h"
    with open(in_path) as f:
        m = json.load(f)

    out = [
        "#ifndef CIFAR10_L2_85_MODEL_WEIGHTS_H",
        "#define CIFAR10_L2_85_MODEL_WEIGHTS_H",
        "#include <stdint.h>",
        "",
    ]
    for cfg in m["layers"]:
        name = cfg["name"]
        wf = flatten(cfg["w"])
        bf = flatten(cfg["b"])
        out.append(f"#define SHIFT_{name.upper()} {cfg['shift']}")
        out.append(f"static const int8_t W_{name.upper()}[{len(wf)}] = {{")
        out.append(fmt_arr(wf))
        out.append("};")
        out.append(f"static const int32_t B_{name.upper()}[{len(bf)}] = {{")
        out.append(fmt_arr(bf, 12))
        out.append("};")
        out.append("")

    wfc = flatten(m["fc"]["w"])
    bfc = flatten(m["fc"]["b"])
    out.append(f"static const int8_t W_FC[{len(wfc)}] = {{")
    out.append(fmt_arr(wfc))
    out.append("};")
    out.append(f"static const int32_t B_FC[{len(bfc)}] = {{")
    out.append(fmt_arr(bfc, 10))
    out.append("};")
    out.append("")
    out.append("#endif")
    with open(out_path, "w") as f:
        f.write("\n".join(out) + "\n")
    print(f"Wrote {out_path}")

if __name__ == "__main__":
    main()
