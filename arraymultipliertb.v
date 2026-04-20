`timescale 1ns/1ps

module tb_ee;

    // Inputs
    reg clk;
    reg rst;
    reg [3:0] a;
    reg [3:0] b;

    // Output
    wire [7:0] z;

    // Instantiate the multiplier
    ee uut (
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .z(z)
    );

    // 1. Clock Generation: 10ns period (100MHz)
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        rst = 1;
        a = 0;
        b = 0;

        // 2. Reset Sequence
        #15 rst = 0; // Release reset after 15ns

        // 3. Test Cases (Ensure inputs stay within 4-bit range: 0-15)
        #10 a = 4'd10; b = 4'd10; // Expected: 100
        #10 a = 4'd15; b = 4'd6;  // Expected: 90
        #10 a = 4'd12; b = 4'd7;  // Expected: 84
        #10 a = 4'd8;  b = 4'd8;  // Expected: 64
        #10 a = 4'd15; b = 4'd11; // Expected: 165

        // Wait a few cycles to see the last result
        #20;
        
        $display("Simulation Finished");
        $finish;
    end

    // Optional: Monitor changes in the console
    initial begin
        $monitor("Time=%0t | rst=%b | a=%d | b=%d | z=%d", $time, rst, a, b, z);
    end

endmodule