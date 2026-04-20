`timescale 1ns / 1ps
module wallace (
    input  wire       clk,   
    input  wire       rst_n, 
    input  wire [3:0] A,     
    input  wire [3:0] B,     
    output reg  [7:0] prod 
);

    wire [3:0] p0, p1, p2, p3;

    wire s11, s12, s13, s14, s15;
    wire c11, c12, c13, c14, c15;
    
    wire s22, s23, s24, s25, s26;
    wire c22, c23, c24, c25, c26;
    
    wire s32, s33, s34, s35, s36, s37;
    wire c32, c33, c34, c35, c36, c37;

    assign p0 = A & {4{B[0]}};
    assign p1 = A & {4{B[1]}};
    assign p2 = A & {4{B[2]}};
    assign p3 = A & {4{B[3]}};

    half_adder ha11 (p0[1], p1[0], s11, c11);
    full_adder fa12 (p0[2], p1[1], p2[0], s12, c12);
    full_adder fa13 (p0[3], p1[2], p2[1], s13, c13);
    full_adder fa14 (p1[3], p2[2], p3[1], s14, c14);
    half_adder ha15 (p2[3], p3[2], s15, c15);

    half_adder ha22 (c11, s12, s22, c22);
    full_adder fa23 (p3[0], c12, s13, s23, c23);
    full_adder fa24 (c13, p2[2], s14, s24, c24); 
    full_adder fa25 (c14, c24, s15, s25, c25);
    full_adder fa26 (c15, c25, p3[3], s26, c26);

    half_adder ha32 (c22, s23, s32, c32);
    half_adder ha34 (c23, s24, s34, c34);
    half_adder ha35 (c34, s25, s35, c35);
    half_adder ha36 (c35, s26, s36, c36);
    half_adder ha37 (c36, c26, s37, c37);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prod <= 8'h00;
        end else begin
            prod[0] <= p0[0];
            prod[1] <= s11;
            prod[2] <= s22;
            prod[3] <= s32;
            prod[4] <= s34;
            prod[5] <= s35;
            prod[6] <= s36;
            prod[7] <= s37;
        end
    end

endmodule

module half_adder(
    input  wire a, b,
    output wire sum, carry
);
    assign sum   = a ^ b;
    assign carry = a & b;
endmodule

module full_adder(
    input  wire a, b, cin,
    output wire sum, cout
);
    wire s1, c1, c2;
    assign s1    = a ^ b;
    assign c1    = a & b;
    assign sum   = s1 ^ cin;
    assign c2    = s1 & cin;
    assign cout  = c1 | c2;
endmodule
