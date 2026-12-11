`timescale 1ns/1ps
// Self-checking testbench. Part 1: all 16 rows of practice-data.csv.
// Part 2: three validation cases (normal / missing input / constraint violation).
module tb_digital_controller;
    reg clk = 0;
    reg reset, enable, input_a, input_b;
    wire expected_output;
    reg [4:0] vec [0:15];
    integer i, errors = 0;
    reg [255:0] nm;

    digital_controller dut (.clk(clk), .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .expected_output(expected_output));

    always #5 clk = ~clk;

    task apply_and_check(input [255:0] name, input r, input e, input a, input b, input exp);
    begin
        reset = r; enable = e; input_a = a; input_b = b;
        @(posedge clk); #1;
        if (expected_output === exp)
            $display("PASS %0s  rst=%b en=%b a=%b b=%b  expected=%b observed=%b", name, r,e,a,b, exp, expected_output);
        else begin
            $display("FAIL %0s  rst=%b en=%b a=%b b=%b  expected=%b observed=%b", name, r,e,a,b, exp, expected_output);
            errors = errors + 1;
        end
    end
    endtask

    initial begin
        $dumpfile("work/wave.vcd"); $dumpvars(0, tb_digital_controller);
        $readmemb("work/vectors.mem", vec);

        $display("--- Part 1: practice-data.csv (16 rows) ---");
        for (i = 0; i < 16; i = i + 1) begin
            $swrite(nm, "T%02d", i+1);
            apply_and_check(nm, vec[i][4], vec[i][3], vec[i][2], vec[i][1], vec[i][0]);
        end

        $display("--- Part 2: validation cases ---");
        // V-T01 Normal input: en=1, a=1, b=1, rst=0 -> 1
        apply_and_check("V-T01 normal", 0,1,1,1, 1'b1);

        // V-T02 Missing input: input_b undriven (z) while en=1, a=1 -> output unknown (x), must NOT silently become 0/1
        reset = 0; enable = 1; input_a = 1; input_b = 1'bz;
        @(posedge clk); #1;
        if (expected_output === 1'bx) $display("PASS V-T02 missing input_b (z): observed=x (unknown propagated, not hidden)");
        else begin $display("FAIL V-T02 missing input_b: observed=%b", expected_output); errors = errors + 1; end

        // V-T03 Constraint violation: reset and enable both asserted with a=b=1 -> reset wins, output 0
        apply_and_check("V-T03 reset+enable violation", 1,1,1,1, 1'b0);

        if (errors == 0) $display("ALL TESTS PASSED"); else $display("TESTS FAILED: %0d", errors);
        $finish;
    end
endmodule
