// =============================================================================
// Module:      digital_controller_comb
// Project:     SWYNEX VLSI Design Internship — Task 2: Write Verilog
// Description: Optional synthesizable purely combinational reference view
//              (0-cycle latency) matching the steady-state practice-data.csv
//              truth table directly:
//                output_y = (~reset) & enable & input_a & input_b
//
// Note: Baseline deliverable is the registered synchronous module in
//       rtl/digital_controller.v.
// =============================================================================

`timescale 1ns/1ps

module digital_controller_comb (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);

    assign output_y = (~reset) & enable & input_a & input_b;

endmodule
