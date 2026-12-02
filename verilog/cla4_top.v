// FPGA top for the 4-bit CLA alone (Part III-2)
// Nandan Kalaria, 2025102089
//
// Uses cla4_reg from cla4.v (input DFFs -> CLA -> output DFFs).
//   sw[3:0]  = A        sw[7:4] = B        sw[8] = Cin
//   btn_rst  = synchronous reset (active high)
//   led[3:0] = S        led[4]  = Cout
//   probe_*  = header pins for the oscilloscope
// The board clock is divided down to SLOW_HZ so you can see each result on the LEDs.
// For scope captures, set SLOW_HZ to e.g. 1_000_000 (1 MHz) so edges are easy to trigger on.
// Change CLK_HZ to your board's oscillator frequency.
module cla4_top #(
    parameter integer CLK_HZ  = 100_000_000,   // board clock
    parameter integer SLOW_HZ = 1               // adder clock
)(
    input        clk_board,
    input        btn_rst,
    input  [8:0] sw,
    output [4:0] led,
    output       probe_clk,     // scope CH1 : adder clock
    output       probe_cin,     // scope CH2 : registered Cin (C0)
    output       probe_s3,      // scope CH3 : S3 (end of the critical path)
    output       probe_cout     // scope CH4 : Cout
);
    // ---------------- clock divider ----------------
    localparam integer DIV = CLK_HZ / (2 * SLOW_HZ);
    reg [31:0] cnt  = 0;
    reg        slow = 0;
    always @(posedge clk_board) begin
        if (cnt == DIV - 1) begin
            cnt  <= 0;
            slow <= ~slow;
        end else
            cnt <= cnt + 1;
    end

    // ---------------- reset synchroniser (into the slow clock domain) ----------------
    reg [1:0] rst_sync = 2'b11;
    always @(posedge slow) rst_sync <= {rst_sync[0], btn_rst};
    wire rst = rst_sync[1];

    // ---------------- registered 4-bit CLA ----------------
    wire [3:0] sum;
    wire       cout;
    cla4_reg u_cla (
        .clk  (slow),
        .rst  (rst),
        .a    (sw[3:0]),
        .b    (sw[7:4]),
        .cin  (sw[8]),
        .sum  (sum),
        .cout (cout)
    );

    // copy of the input register for Cin (same clock edge as inside cla4_reg)
    reg cin_q = 0;
    always @(posedge slow) cin_q <= rst ? 1'b0 : sw[8];

    // ---------------- outputs ----------------
    assign led        = {cout, sum};
    assign probe_clk  = slow;
    assign probe_cin  = cin_q;         // Cin as captured by the input register
    assign probe_s3   = sum[3];
    assign probe_cout = cout;
endmodule
