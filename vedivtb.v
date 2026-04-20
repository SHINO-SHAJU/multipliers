`timescale 1ns/1ps

module tb_vedic_4bit;
       reg clk;
    reg rst;
    reg [3:0] A, B;

        wire [7:0] P;


    vedic_4bit uut (
        .clk(clk),
        .rst(rst),
        .A(A),
        .B(B),
        .P(P)
    );

       initial clk = 0;
    always #5 clk = ~clk;

       initial begin
        // Initialize signals
        A = 0; B = 0;
        rst = 1;

        // 3. Reset Sequence
        #15 rst = 0; // Release reset after 1.5 clock cycles

         A = 4'd10; B = 4'd15; 
 A = 4'd15; B = 4'd15;  
A = 4'd10; B = 4'd10; 
 A = 4'd15; B = 4'd7;  
A = 4'd0;  B = 4'd10;  
A = 4'd15; B = 4'd8;  
               $finish;
    end

   
endmodule
