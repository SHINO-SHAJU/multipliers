`timescale 1ns / 1ps

module baugh_wooley(
    input clk,
    input reset,
    input  [3:0] a,
    input  [3:0] b,
    output reg [7:0] p
);

    // Internal wires (combinational result)
    wire [7:0] p_comb;

    wire [3:0] row0 = a & {4{b[0]}};
    wire [3:0] row1 = a & {4{b[1]}};
    wire [3:0] row2 = a & {4{b[2]}};
    wire [3:0] row3 = a & {4{b[3]}};

    wire [3:0] s1, c1;
    assign p_comb[0] = row0[0];
    
    half_adder ha1_0 (row0[1], row1[0], s1[0], c1[0]);
    full_adder fa1_1 (row0[2], row1[1], c1[0], s1[1], c1[1]);
    full_adder fa1_2 (row0[3], row1[2], c1[1], s1[2], c1[2]);
    half_adder ha1_3 (row1[3], c1[2], s1[3], c1[3]);
    
    wire [3:0] s2, c2;
    assign p_comb[1] = s1[0];
    
    half_adder ha2_0 (s1[1], row2[0], s2[0], c2[0]);
    full_adder fa2_1 (s1[2], row2[1], c2[0], s2[1], c2[1]);
    full_adder fa2_2 (s1[3], row2[2], c2[1], s2[2], c2[2]);
    full_adder fa2_3 (c1[3], row2[3], c2[2], s2[3], c2[3]);

    wire [3:0] s3, c3;
    assign p_comb[2] = s2[0];
    
    half_adder ha3_0 (s2[1], row3[0], s3[0], c3[0]);
    full_adder fa3_1 (s2[2], row3[1], c3[0], s3[1], c3[1]);
    full_adder fa3_2 (s2[3], row3[2], c3[1], s3[2], c3[2]);
    full_adder fa3_3 (c2[3], row3[3], c3[2], s3[3], c3[3]);

    assign p_comb[3] = s3[0];
    assign p_comb[4] = s3[1];
    assign p_comb[5] = s3[2];
    assign p_comb[6] = s3[3];
    assign p_comb[7] = c3[3];

    // Sequential block (clock + reset)
    always @(posedge clk or posedge reset) begin
        if (reset)
            p <= 8'b0;
        else
            p <= p_comb;
    end

endmodule


// Half Adder
module half_adder(input a, b, output s, c);
    assign s = a ^ b;
    assign c = a & b;
endmodule


// Full Adder (needed but missing in your code)
module full_adder(input a, b, cin, output sum, cout);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
