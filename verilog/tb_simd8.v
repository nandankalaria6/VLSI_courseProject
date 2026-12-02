// Testbench for the SIMD-reconfigurable 8-bit adder: exhaustive in both modes
// (2 x 2^17 = 262144 cases) and directed vectors through the registered version.
`timescale 1ns/1ps
module tb_simd8;
    reg [7:0] a, b; reg cin, m;
    wire [7:0] s; wire co0, co1;
    integer i, errors = 0;
    reg [8:0] lo, hi, full;
    simd8_core dut (.a(a), .b(b), .cin(cin), .simd_mode(m), .s(s), .cout0(co0), .cout1(co1));

    reg clk = 0, rst = 1;
    wire [7:0] rsum; wire rco0, rco1;
    always #5 clk = ~clk;
    simd8_reg rdut (.clk(clk), .rst(rst), .a(a), .b(b), .cin(cin), .simd_mode(m),
                    .sum(rsum), .cout0(rco0), .cout1(rco1));

    initial begin
        $dumpfile("tb_simd8.vcd"); $dumpvars(0, tb_simd8);   // declare all signals at t = 0
        $dumpoff;                      // do not record the exhaustive loop (file would be huge)
        for (i = 0; i < 262144; i = i + 1) begin
            {m, a, b, cin} = i[17:0];
            #1;
            lo = a[3:0] + b[3:0] + cin;
            if (m == 0) begin
                full = a + b + cin;
                if ({co1, s} !== full || co0 !== lo[4]) errors = errors + 1;
            end else begin
                hi = a[7:4] + b[7:4];
                if (s !== {hi[3:0], lo[3:0]} || co0 !== lo[4] || co1 !== hi[4]) errors = errors + 1;
            end
        end
        $display("simd8_core exhaustive (both modes): %0d errors out of 262144", errors);
        $dumpon;                       // record the directed tests
        @(negedge clk) rst = 0;
        apply(8'hFF, 8'h00, 1, 0);   // 8-bit mode, worst case: carry from bit 0 to cout (S = 00, cout = 1)
        apply(8'hFF, 8'h00, 1, 1);   // dual 4-bit: lo = F+0+1 = 10 (S lo = 0, co0 = 1), hi = F+0 = F
        apply(8'h0F, 8'h01, 0, 0);   // 8-bit: carry crosses the nibble boundary -> 10
        apply(8'h0F, 8'h01, 0, 1);   // dual: carry is blocked -> lo 0 (co0=1), hi 0
        apply(8'h7F, 8'h01, 0, 0);   // 8-bit: 80
        apply(8'hA5, 8'h5A, 1, 0);   // 8-bit: all propagate + cin -> 100 (cout=1)
        apply(8'h88, 8'h88, 0, 1);   // dual: both nibbles overflow -> co0 = co1 = 1
        repeat (3) @(negedge clk);
        $finish;
    end
    task apply(input [7:0] ta, tb, input tc, tm);
        begin
            @(negedge clk); a = ta; b = tb; cin = tc; m = tm;
            @(posedge clk); @(posedge clk); #1;
            $display("t=%0t mode=%0d a=%h b=%h cin=%b -> sum=%h co0=%b co1=%b", $time, tm, ta, tb, tc, rsum, rco0, rco1);
        end
    endtask
endmodule
