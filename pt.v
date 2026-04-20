`timescale 1ns/1ps

module pipmul_tb();

    reg clk;
    reg rst_n;
    reg [3:0] a;
    reg [3:0] b;

    wire [7:0] product;

    pip_mul uut (
        .clk(clk),
        .rst_n(rst_n),
        .a(a),
        .b(b),
        .product(product)
    );
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst_n = 0;
        a = 0;
        b = 0;

        #20 rst_n = 1;

        @(posedge clk);
        a = 4'd3; b = 4'd2;

        @(posedge clk);
        a = 4'd15; b = 4'd15;

        @(posedge clk);
        a = 4'd5; b = 4'd5;


        $display("Simulation Finished");
        $finish;
    end

    initial begin
        $monitor("Time=%0t | Input: A=%d B=%d | Output: Product=%d", 
                 $time, a, b, product);
    end

endmodule