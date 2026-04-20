`timescale 1ns / 1ps

module tb_multiplier_8bit;

    // Inputs
    reg clk;
    reg rst;
    reg [3:0] x;
    reg [3:0] y;

    // Output
    wire [7:0] out;

    // Instantiate the multiplier
    multiplier_8bit uut (
        .clk(clk),    // Added clock port
        .rst(rst),    // Added reset port
        .x(x), 
        .y(y), 
        .out(out)
    );

    // 1. Clock Generation (100MHz - 10ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    // 2. Stimulus Block
    initial begin
        // Initialize inputs
        x = 0; y = 0;
        rst = 1;              
                     #15 rst = 0;  
               x = 4'd2;  y = 4'd3;   

       x = 4'd7;  y = 4'd8;          
 x = 4'd14; y = 4'd12;  
         x = 4'd5;  y = 4'd9;         
   x = 4'd15; y = 4'd15; 
                      $finish;
    end
      
endmodule