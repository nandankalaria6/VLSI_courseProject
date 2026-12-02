// 8-bit SIMD-reconfigurable adder from two 4-bit CLA instances (Part III-1)
// simd_mode = 0 : one 8-bit add   {cout, s} = a + b + cin
// simd_mode = 1 : two 4-bit adds  {cout0, s[3:0]} = a[3:0]+b[3:0]+cin ,
//                                 {cout1, s[7:4]} = a[7:4]+b[7:4]
// Nandan Kalaria, 2025102089
module cla4_core (
    input  [3:0] a, b,
    input        cin,
    output [3:0] s,
    output       cout,
    output [4:0] c    
);
    wire [3:0] p = a ^ b;
    wire [3:0] g = a & b;

    assign c[0] = cin;
    assign c[1] = g[0] | (p[0] & cin);
    assign c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
    assign c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin);
    assign c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
                       | (p[3] & p[2] & p[1] & p[0] & cin);
    assign s    = p ^ c[3:0];
    assign cout = c[4];
endmodule


module cla4_reg (
    input            clk, rst,
    input      [3:0] a, b,
    input            cin,
    output reg [3:0] sum,
    output reg       cout
);
    reg  [3:0] ra, rb;
    reg        rc;
    wire [3:0] s;
    wire       co;
    wire [4:0] c;
    always @(posedge clk) begin
        if (rst) begin ra <= 0; rb <= 0; rc <= 0; sum <= 0; cout <= 0; end
        else begin
            ra <= a; rb <= b; rc <= cin;      
            sum <= s; cout <= co;             
        end
    end
    cla4_core uutc (.a(ra), .b(rb), .cin(rc), .s(s), .cout(co), .c(c));
endmodule

module simd8_core (
    input  [7:0] a, b,
    input        cin, simd_mode,
    output [7:0] s,
    output       cout0,        
    output       cout1         
);
    wire [4:0] c_lo, c_hi;
    wire cin1 = cout0 & ~simd_mode;
    cla4_core CLA0 (.a(a[3:0]), .b(b[3:0]), .cin(cin),  .s(s[3:0]), .cout(cout0), .c(c_lo));
    cla4_core CLA1 (.a(a[7:4]), .b(b[7:4]), .cin(cin1), .s(s[7:4]), .cout(cout1), .c(c_hi));
endmodule

module simd8_reg (
    input            clk, rst,
    input      [7:0] a, b,
    input            cin, simd_mode,
    output reg [7:0] sum,
    output reg       cout0, cout1
);
    reg [7:0] ra, rb; reg rc, rm;
    wire [7:0] s; wire co0, co1;
    always @(posedge clk) begin
        if (rst) begin ra<=0; rb<=0; rc<=0; rm<=0; sum<=0; cout0<=0; cout1<=0; end
        else begin
            ra <= a; rb <= b; rc <= cin; rm <= simd_mode;
            sum <= s; cout0 <= co0; cout1 <= co1;
        end
    end
    simd8_core u0 (.a(ra), .b(rb), .cin(rc), .simd_mode(rm), .s(s), .cout0(co0), .cout1(co1));
endmodule
