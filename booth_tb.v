`timescale 1ns / 1ps

module tb_boothMultiplier4Bit;

    reg [3:0] mc, mp;
    reg clk, rst_n, start;
    wire [7:0] prod;
    wire busy;

    // Instantiate DUT
    boothMultiplier4Bit uut (
        .prod(prod),
        .busy(busy),
        .mc(mc),
        .mp(mp),
        .clk(clk),
        .rst_n(rst_n),
        .start(start)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0;
        rst_n = 0;
        start = 0;

        #10 rst_n = 1;

        // Test case 1
        mc = 4'd3; mp = 4'd2; start = 1;
        #10 start = 0;

        // Wait for completion
        wait(busy == 0);

        // Test case 2
        #10;
        mc = 4'd5; mp = 4'd3; start = 1;
        #10 start = 0;

        wait(busy == 0);

        // End simulation
        #20 $finish;
    end

endmodule