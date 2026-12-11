# Task 02 - Write Verilog (Swynex VLSI Design Internship, Curriculum V2)
Synthetic practice case only; no real data, credentials or personal information.

## Deliverable
`rtl/digital_controller.v` - small synthesizable module.
Function: `expected_output <= ~reset & enable & input_a & input_b` (registered, synchronous active-high reset).

## Workflow (original -> output)
1. `data/original/practice-data.csv` (16 rows, 6 fields; unmodified original)
2. `scripts/csv_to_vectors.py` -> `work/vectors.mem` (working copy; aborts on missing/invalid values instead of replacing them)
3. `tb/tb_digital_controller.v` applies each row, one clock edge per row, compares to `expected_output`
4. Logs: `evidence/sim_log.txt` (simulation), `evidence/synth_log.txt` (Yosys synthesis); waveform `work/wave.vcd`
5. Test record: `validation.csv` (from validation-template.csv)

## How to reproduce
Tools: Icarus Verilog (`iverilog -g2012`, `vvp`), Yosys 0.33, Python 3. Run `bash run.sh` from this folder.

## Assumptions and decisions
- Field names kept as in data-dictionary.csv. Values are single bits; no units.
- Practice rows give only combinational truth-table values, so I made the output registered (updates on posedge clk) with a synchronous reset; one clock edge is applied per row.
- Reset has priority over enable. Disabled (enable=0) forces output 0, as rows T01-T04 require.
- Inputs are assumed known 0/1 and stable at the clock edge.

## Results
- 16/16 practice rows pass; 3/3 validation cases pass (see validation.csv).
- Yosys synthesis: 3 cells (1 AND, 1 ORNOT, 1 synchronous-reset flop), no problems reported.

## Limitations
- Simulation only; no timing analysis, no FPGA/ASIC place-and-route.
- Missing-input behaviour (x propagation) is a simulation observation; real hardware would resolve a floating input unpredictably, so inputs must be driven.
- Clock/reset conventions follow my Task 01 assumptions as far as the supplied files show; no Task 01 output file was supplied here, so the baseline was reconstructed from practice-data.csv.
