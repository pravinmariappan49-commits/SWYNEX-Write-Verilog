#!/usr/bin/env python3
"""Original CSV -> Verilog-readable vector file (working copy). Does not modify the original."""
import csv, sys
src, dst = sys.argv[1], sys.argv[2]
with open(src, newline="") as f, open(dst, "w") as out:
    out.write("// reset enable input_a input_b expected_output   (generated from practice-data.csv)\n")
    for row in csv.DictReader(f):
        for k in ("reset","enable","input_a","input_b","expected_output"):
            if row[k].strip() not in ("0","1"):
                sys.exit(f"{row['case_id']}: missing/invalid value in {k!r}: {row[k]!r} (not replaced)")
        out.write(f"{row['reset']}{row['enable']}{row['input_a']}{row['input_b']}{row['expected_output']} // {row['case_id']}\n")
