// 4-bit carry look-ahead adder, behavioural (Part III-1)
// Nandan Kalaria, 2025102089
// p = a ^ b, g = a & b, c(i+1) = g(i) | p(i) & c(i), s = p ^ c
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
