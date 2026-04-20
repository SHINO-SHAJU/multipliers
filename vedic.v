`timescale 1ns/1ps

module vedic_4bit (
    input clk,             // Added Clock
    input rst,             // Added Reset
    input  [3:0] A,
    input  [3:0] B,
    output reg [7:0] P     // Changed to reg
);

    // Internal registers for inputs to improve timing
    reg [3:0] a_reg, b_reg;
    
    // Internal wires for the combinational Vedic logic
    wire [7:0] p_comb; 
    
    // --- Combinational Vedic Logic Stage ---
    wire pp00 = a_reg[0] & b_reg[0]; wire pp01 = a_reg[0] & b_reg[1]; wire pp02 = a_reg[0] & b_reg[2]; wire pp03 = a_reg[0] & b_reg[3];
    wire pp10 = a_reg[1] & b_reg[0]; wire pp11 = a_reg[1] & b_reg[1]; wire pp12 = a_reg[1] & b_reg[2]; wire pp13 = a_reg[1] & b_reg[3];
    wire pp20 = a_reg[2] & b_reg[0]; wire pp21 = a_reg[2] & b_reg[1]; wire pp22 = a_reg[2] & b_reg[2]; wire pp23 = a_reg[2] & b_reg[3];
    wire pp30 = a_reg[3] & b_reg[0]; wire pp31 = a_reg[3] & b_reg[1]; wire pp32 = a_reg[3] & b_reg[2]; wire pp33 = a_reg[3] & b_reg[3];

    assign p_comb[0] = pp00;

    wire c1;
    half_adder HA1 (.a(pp01), .b(pp10), .sum(p_comb[1]), .carry(c1));

    wire s2a, c2a, c2b;
    half_adder HA2 (.a(pp02), .b(pp11), .sum(s2a), .carry(c2a));
    full_adder FA2 (.a(s2a), .b(pp20), .cin(c1), .sum(p_comb[2]), .cout(c2b));

    wire s3a, s3b, c3a, c3b, c3c;
    half_adder HA3  (.a(pp03), .b(pp12), .sum(s3a), .carry(c3a));
    full_adder FA3a (.a(s3a), .b(pp21), .cin(pp30), .sum(s3b), .cout(c3b));
    full_adder FA3b (.a(s3b), .b(c2a), .cin(c2b), .sum(p_comb[3]), .cout(c3c));

    wire s4a, s4b, c4a, c4b, c4c;
    full_adder FA4a (.a(pp13), .b(pp22), .cin(pp31), .sum(s4a), .cout(c4a));
    full_adder FA4b (.a(s4a), .b(c3a), .cin(c3b), .sum(s4b), .cout(c4b));
    full_adder FA4c (.a(s4b), .b(c3c), .cin(1'b0), .sum(p_comb[4]), .cout(c4c));
    
    wire s5a, s5b, c5a, c5b, c5c;
    half_adder HA5  (.a(pp23), .b(pp32), .sum(s5a), .carry(c5a));
    full_adder FA5a (.a(s5a), .b(c4a), .cin(c4b), .sum(s5b), .cout(c5b));
    full_adder FA5b (.a(s5b), .b(c4c), .cin(1'b0), .sum(p_comb[5]), .cout(c5c));

    wire s6a, c6a, c6b;
    full_adder FA6a (.a(pp33), .b(c5a), .cin(c5b), .sum(s6a), .cout(c6a));
    full_adder FA6b (.a(s6a), .b(c5c), .cin(1'b0), .sum(p_comb[6]), .cout(c6b));

    assign p_comb[7] = c6a | c6b; 

    // --- Sequential Logic ---
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg <= 4'b0;
            b_reg <= 4'b0;
            P     <= 8'b0;
        end else begin
            a_reg <= A;      // Capture inputs
            b_reg <= B;
            P     <= p_comb; // Capture computed product
        end
    end

endmodule

// Adders remain combinational
module half_adder (input a, b, output sum, carry);
    assign sum = a ^ b;
    assign carry = a & b;
endmodule

module full_adder (input a, b, cin, output sum, cout);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule