// FPGA wrapper (Part III-2). Board-independent: map the ports in your constraint file.
//   sw[3:0]  = a (4-bit) / a[3:0] ,  sw[7:4]  = b / a[7:4] ... see the mode notes below
//   For the 8-bit design use 16 switches (a = sw[7:0], b = sw[15:8]) + 2 buttons (cin, simd_mode)
//   A slow clock (about 1 Hz) is derived from the board clock so each result can be
//   watched on LEDs; probe_clk / probe_* pins go to the oscilloscope.
// Nandan Kalaria, 2025102089
module fpga_top #(parameter CLK_HZ = 100_000_000, parameter SLOW_HZ = 1) (
    input         clk_board,
    input         rst_btn,
    input  [15:0] sw,          // a = sw[7:0], b = sw[15:8]
    input         cin_btn,
    input         simd_sw,     // 0: one 8-bit add, 1: two 4-bit adds
    input         sel4,        // 1: drive LEDs from the 4-bit CLA (a = sw[3:0], b = sw[11:8])
    output [9:0]  led,         // {cout1, cout0, sum[7:0]}
    output        probe_clk,   // scope channel 1
    output        probe_s3,    // scope channel 2 : sum bit 3
    output        probe_s7,    // scope channel 3 : sum bit 7
    output        probe_cout   // scope channel 4 : final carry
);
    // clock divider
    localparam integer DIV = CLK_HZ / (2*SLOW_HZ);
    reg [31:0] cnt = 0; reg slow = 0;
    always @(posedge clk_board) if (cnt == DIV-1) begin cnt <= 0; slow <= ~slow; end else cnt <= cnt + 1;

    wire [7:0] sum8; wire co0, co1;
    simd8_reg  u8 (.clk(slow), .rst(rst_btn), .a(sw[7:0]), .b(sw[15:8]), .cin(cin_btn),
                   .simd_mode(simd_sw), .sum(sum8), .cout0(co0), .cout1(co1));
    wire [3:0] sum4; wire co4;
    cla4_reg   u4 (.clk(slow), .rst(rst_btn), .a(sw[3:0]), .b(sw[11:8]), .cin(cin_btn),
                   .sum(sum4), .cout(co4));

    assign led        = sel4 ? {5'b0, co4, sum4} : {co1, co0, sum8};
    assign probe_clk  = slow;
    assign probe_s3   = sel4 ? sum4[3] : sum8[3];
    assign probe_s7   = sum8[7];
    assign probe_cout = sel4 ? co4 : co1;
endmodule
