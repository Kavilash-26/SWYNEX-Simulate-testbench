// =============================================================================
// Module:      digital_controller
// Project:     SWYNEX VLSI Design Internship — Task 2: Write Verilog
// Description: Small synthesizable Verilog-2001 digital controller implementing
//              the Task 1 specification:
//                output_q = (~reset) & enable & input_a & input_b
//
// Assumptions (carried forward from Task 1: Specify logic):
//   - Single rising-edge global clock (clk)
//   - Synchronous active-high reset (reset = 1 forces output_q <= 1'b0)
//   - Disabled state (enable = 0) synchronously clears output_q <= 1'b0 (no hold)
//   - Registered output (1-cycle latency from posedge clk) for glitch immunity
//   - Synthetic practice design; no timing/electrical budgets supplied in Task 2
// =============================================================================

`timescale 1ns/1ps

module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  output_q
);

    always @(posedge clk) begin
        if (reset) begin
            output_q <= 1'b0;
        end else if (enable) begin
            output_q <= input_a & input_b;
        end else begin
            output_q <= 1'b0;
        end
    end

endmodule
