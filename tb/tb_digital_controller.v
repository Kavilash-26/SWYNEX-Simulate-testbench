// =============================================================================
// Testbench:   tb_digital_controller
// Project:     SWYNEX VLSI Design Internship — Task 3: Simulate testbench
// Description: Self-checking Verilog-2001 testbench simulating and comparing
//              both rtl/digital_controller.v (registered synchronous) and
//              rtl/digital_controller_comb.v (combinational reference) across:
//                1. Power-up synchronous reset (X -> 0)
//                2. Exhaustive 16-row truth-table sweep (T01-T16)
//                3. Active-high reset override while output_q == 1
//                4. Enable-low synchronous clear while output_q == 1
//                5. Back-to-back toggle stress sequence
//
// Run with Icarus Verilog:
//   iverilog -g2001 -Wall -o outputs/sim.out rtl/digital_controller.v rtl/digital_controller_comb.v tb/tb_digital_controller.v
//   vvp outputs/sim.out
// =============================================================================

`timescale 1ns/1ps

module tb_digital_controller;

    reg  clk;
    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire output_q;
    wire output_y;

    integer i;
    integer pass_count;
    integer fail_count;
    reg     expected;

    // 100 MHz nominal functional clock (10 ns period)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    digital_controller u_dut (
        .clk      (clk),
        .reset    (reset),
        .enable   (enable),
        .input_a  (input_a),
        .input_b  (input_b),
        .output_q (output_q)
    );

    digital_controller_comb u_ref_comb (
        .reset    (reset),
        .enable   (enable),
        .input_a  (input_a),
        .input_b  (input_b),
        .output_y (output_y)
    );

    task apply_and_check;
        input [127:0] label;
        input         rst_v;
        input         en_v;
        input         a_v;
        input         b_v;
        begin
            @(negedge clk);
            reset   = rst_v;
            enable  = en_v;
            input_a = a_v;
            input_b = b_v;
            expected = (~rst_v) & en_v & a_v & b_v;
            @(posedge clk);
            #1;
            if (output_q === expected && output_y === expected) begin
                pass_count = pass_count + 1;
                $display("PASS %0s: rst=%b en=%b a=%b b=%b | exp=%b seq_q=%b comb_y=%b",
                         label, reset, enable, input_a, input_b, expected, output_q, output_y);
            end else begin
                fail_count = fail_count + 1;
                $display("FAIL %0s: rst=%b en=%b a=%b b=%b | exp=%b seq_q=%b comb_y=%b",
                         label, reset, enable, input_a, input_b, expected, output_q, output_y);
            end
        end
    endtask

    initial begin
        $dumpfile("outputs/digital_controller.vcd");
        $dumpvars(0, tb_digital_controller);

        pass_count = 0;
        fail_count = 0;
        reset      = 1'b1;
        enable     = 1'b0;
        input_a    = 1'b0;
        input_b    = 1'b0;

        // 1. Power-up synchronous reset (2 cycles)
        repeat (2) @(posedge clk);
        #1;
        if (output_q === 1'b0) begin
            pass_count = pass_count + 1;
            $display("PASS INIT_RESET: output_q cleared to 0 after 2 reset edges");
        end else begin
            fail_count = fail_count + 1;
            $display("FAIL INIT_RESET: expected=0 observed=%b", output_q);
        end

        // 2. Exhaustive 16-row sweep (matches practice-data.csv T01-T16)
        for (i = 0; i < 16; i = i + 1) begin
            apply_and_check("SWEEP", i[3], i[2], i[1], i[0]);
        end

        // 3. Active-high reset override from asserted state
        apply_and_check("ARM_HIGH_1", 1'b0, 1'b1, 1'b1, 1'b1);
        apply_and_check("RST_OVERRIDE", 1'b1, 1'b1, 1'b1, 1'b1);

        // 4. Enable-low synchronous clear from asserted state (no hold)
        apply_and_check("ARM_HIGH_2", 1'b0, 1'b1, 1'b1, 1'b1);
        apply_and_check("EN_CLEAR", 1'b0, 1'b0, 1'b1, 1'b1);

        // 5. Back-to-back toggle checks
        apply_and_check("TOGGLE_A_LOW", 1'b0, 1'b1, 1'b0, 1'b1);
        apply_and_check("TOGGLE_HIGH",  1'b0, 1'b1, 1'b1, 1'b1);
        apply_and_check("TOGGLE_B_LOW", 1'b0, 1'b1, 1'b1, 1'b0);

        $display("SUMMARY: PASS=%0d FAIL=%0d TOTAL=%0d", pass_count, fail_count, pass_count + fail_count);
        if (fail_count != 0) begin
            $fatal(1, "Testbench failed with %0d mismatches.", fail_count);
        end
        $finish;
    end

endmodule
