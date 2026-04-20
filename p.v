`timescale 1ns / 1ps
module pip_mul(
    input  wire        clk,
    input  wire        rst_n,
    input  wire [3:0]  a,
    input  wire [3:0]  b,
    output reg  [7:0]  product
);

    reg [3:0] a_reg;
    reg [7:0] p0, p1, p2, p3;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a_reg <= 4'b0;
            p0 <= 8'b0;
            p1 <= 8'b0;
            p2 <= 8'b0;
            p3 <= 8'b0;
        end else begin

            p0 <= (a[0] ? {4'b0, b}       : 8'b0);
            p1 <= (a[1] ? {3'b0, b, 1'b0} : 8'b0);
            p2 <= (a[2] ? {2'b0, b, 2'b0} : 8'b0);
            p3 <= (a[3] ? {1'b0, b, 3'b0} : 8'b0);
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            product <= 8'b0;
        end else begin
            product <= p0 + p1 + p2 + p3;
        end
    end

endmodule
