#!/usr/bin/env bash
# Reproduce: ./run.sh   (needs iverilog, vvp, yosys, python3)
set -e
cd "$(dirname "$0")"
mkdir -p work evidence
python3 scripts/csv_to_vectors.py data/original/practice-data.csv work/vectors.mem
iverilog -g2012 -Wall -o work/sim.vvp rtl/digital_controller.v tb/tb_digital_controller.v
vvp work/sim.vvp | tee evidence/sim_log.txt
yosys -p "read_verilog rtl/digital_controller.v; synth -top digital_controller; stat" | sed -n "/Printing statistics/,\$p" | tee evidence/synth_log.txt
