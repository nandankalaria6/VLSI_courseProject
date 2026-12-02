// Testbench: exhaustive check of the 4-bit CLA (all 512 combinations of a, b, cin)
// plus a directed sequence through the registered version.
`timescale 1ns/1ps
module tb_cla4;
    reg [3:0] a, b; reg cin;
    wire [3:0] s; wire cout; wire [4:0] c;
    integer i, errors = 0;
    cla4_core dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout), .c(c));

    // registered DUT
    reg clk = 0, rst = 1;
    wire [3:0] rsum; wire rcout;
    always #5 clk = ~clk;                       // 100 MHz in simulation
    cla4_reg rdut (.clk(clk), .rst(rst), .a(a), .b(b), .cin(cin), .sum(rsum), .cout(rcout));

    initial begin
        $dumpfile("tb_cla44.vcd"); $dumpvars(0, tb_cla4);   // declare all signals at t = 0
        $dumpoff;                      // do not record the exhaustive loop (file would be huge)
        // 1) exhaustive combinational check
        for (i = 0; i < 512; i = i + 1) begin
            {a, b, cin} = i[8:0];
            #1;
            if ({cout, s} !== a + b + cin) begin
                errors = errors + 1;
                $display("ERROR a=%d b=%d cin=%d -> %d (expected %d)", a, b, cin, {cout,s}, a+b+cin);
            end
        end
        $display("cla4_core exhaustive: %0d errors out of 512", errors);
        // 2) directed vectors through the registered adder (result appears one clock later)
        $dumpon;                       // record the directed tests
        @(negedge clk) rst = 0;
        apply(4'b1111, 4'b0000, 1'b0);   // 15+0+0 = 15  (S = 1111)
        apply(4'b1111, 4'b0000, 1'b1);   // 15+0+1 = 16  critical path: carry ripples through all bits
        apply(4'b0101, 4'b1010, 1'b0);   // all propagate, no carry
        apply(4'b1000, 4'b1000, 1'b0);   // generate at MSB only -> cout
        apply(4'b0011, 4'b0001, 1'b1);   // mixed
        apply(4'b0000, 4'b0000, 1'b0);
        repeat (3) @(negedge clk);
        $finish;
    end
    task apply(input [3:0] ta, tb, input tc);
        begin
            @(negedge clk); a = ta; b = tb; cin = tc;
            @(posedge clk); @(posedge clk); #1;          // input reg, then output reg
            $display("t=%0t  a=%b b=%b cin=%b  ->  cout=%b sum=%b  (%0d)  %s", $time, ta, tb, tc,
                     rcout, rsum, {rcout, rsum}, ({rcout,rsum} == ta+tb+tc) ? "OK" : "WRONG");
        end
    endtask
endmodule
