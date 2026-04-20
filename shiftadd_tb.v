`timescale 1ns / 1ps

module tb_shiftAddMultiplier4Bit;
    reg        clk, rst_n, start;
    reg  [3:0] mc, mp;
    wire [7:0] prod;
    wire       busy;

    shiftAddMultiplier4Bit dut (
        .prod(prod), .busy(busy),
        .mc(mc), .mp(mp),
        .clk(clk), .rst_n(rst_n), .start(start)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    // 4 iterations x 10ns per clock = 40ns + 20ns margin = 60ns per test
    initial begin
        rst_n = 0; start = 0; mc = 0; mp = 0;
        #20; rst_n = 1; #10;

        // Test 1: 0 x 0 = 0
        mc = 4'd0;  mp = 4'd0;  start = 1; #10; start = 0; #60;
        // Test 2: 5 x 3 = 15
        mc = 4'd5;  mp = 4'd3;  start = 1; #10; start = 0; #60;
        // Test 3: 3 x 3 = 9
        mc = 4'd3;  mp = 4'd3;  start = 1; #10; start = 0; #60;
        // Test 4: 7 x 7 = 49
        mc = 4'd7;  mp = 4'd7;  start = 1; #10; start = 0; #60;
        // Test 5: 15 x 15 = 225
        mc = 4'd15; mp = 4'd15; start = 1; #10; start = 0; #60;
        // Test 6: 1 x 1 = 1
        mc = 4'd1;  mp = 4'd1;  start = 1; #10; start = 0; #60;
        // Test 7: 7 x 2 = 14
        mc = 4'd7;  mp = 4'd2;  start = 1; #10; start = 0; #60;

        $finish;
    end
endmodule