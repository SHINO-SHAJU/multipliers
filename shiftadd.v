`timescale 1ns / 1ps

module shiftAddMultiplier4Bit(
    output reg [7:0] prod,
    output reg       busy,
    input      [3:0] mc,
    input      [3:0] mp,
    input            clk,
    input            rst_n,
    input            start
);

    reg [3:0] A;
    reg [3:0] Q;
    reg       C;
    reg [2:0] count;

    // n-bit Adder
    wire [4:0] sum = {1'b0, A} + {1'b0, mc};

    // Combinational: compute next shifted values
    wire [8:0] shifted_add  = {1'b0, sum, Q} >> 1;  // add then shift
    wire [8:0] shifted_only = {1'b0, C, A, Q} >> 1; // shift only

    wire [3:0] A_next = Q[0] ? shifted_add[7:4]  : shifted_only[7:4];
    wire [3:0] Q_next = Q[0] ? shifted_add[3:0]  : shifted_only[3:0];
    wire       C_next = Q[0] ? shifted_add[8]    : shifted_only[8];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            A     <= 4'd0;
            Q     <= 4'd0;
            C     <= 1'b0;
            count <= 3'd0;
            prod  <= 8'd0;
            busy  <= 1'b0;
        end
        else begin
            if (start) begin
                A     <= 4'd0;
                Q     <= mp;
                C     <= 1'b0;
                count <= 3'd0;
                busy  <= 1'b1;
            end
            else if (busy) begin
                A <= A_next;
                Q <= Q_next;
                C <= C_next;

                count <= count + 3'd1;

                if (count == 3'd3) begin
                    prod  <= {A_next, Q_next};  // capture combinational result
                    busy  <= 1'b0;
                    count <= 3'd0;
                end
            end
        end
    end

endmodule
