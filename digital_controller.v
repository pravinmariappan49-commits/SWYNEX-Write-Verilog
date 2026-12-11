// digital_controller.v  -  Task 02 (Write Verilog), Swynex VLSI Internship
// Small synthesizable controller. Synthetic practice case only.
//
// Behaviour (matches practice-data.csv, 16 rows):
//   next output = 1 only when reset=0 AND enable=1 AND input_a=1 AND input_b=1
//   reset has priority over everything (synchronous, active-high)
// Output is registered: it updates on the rising edge of clk.
//
// Assumptions: inputs are known 0/1 values, stable around the rising clk edge.
`timescale 1ns/1ps
module digital_controller (
    input  wire clk,
    input  wire reset,            // synchronous, active-high, highest priority
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  expected_output   // registered result
);
    always @(posedge clk) begin
        if (reset)
            expected_output <= 1'b0;
        else if (enable)
            expected_output <= input_a & input_b;
        else
            expected_output <= 1'b0;   // disabled -> output low (per truth table T01-T04)
    end
endmodule
