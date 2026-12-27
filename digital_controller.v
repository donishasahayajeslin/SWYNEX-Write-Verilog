// SWYNEX VLSI Internship - Task 2: Write Verilog
// Combinational digital controller based on the supplied synthetic practice data.

module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);

    // Active-high reset suppresses the output.
    // Output is high only when reset=0 and enable, input_a, input_b are all 1.
    assign output_y = (~reset) & enable & input_a & input_b;

endmodule
