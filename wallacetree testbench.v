`timescale 1ns / 1ps

module wallace_simple_tb;

    reg clk, rst_n;
    reg [3:0] A, B;
    wire [7:0] prod;

    wallace uut (clk, rst_n, A, B, prod);

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst_n = 0;
        A = 0; B = 0;
        #15 rst_n = 1; 

        @(negedge clk); A = 4'd3; B = 4'd5;
        @(negedge clk); $display("Result: %d x %d = %d", A, B, prod);

        @(negedge clk); A = 4'd12; B = 4'd2;
        @(negedge clk); $display("Result: %d x %d = %d", A, B, prod);

        @(negedge clk); A = 4'd15; B = 4'd15;
        @(negedge clk); $display("Result: %d x %d = %d", A, B, prod);

        #20 $finish;
    end

endmodule
