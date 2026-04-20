`timescale 1ns / 1ps

module boothMultiplier4Bit(
    output reg [7:0] prod,
    output reg       busy,
    input      [3:0] mc,
    input      [3:0] mp,
    input            clk,
    input            rst_n,
    input            start
);

    reg [5:0] A;       // 6-bit accumulator
    reg [4:0] Q;       // 5-bit: holds mp with leading 0
    reg       Q_prev;
    reg [2:0] count;

    // Zero-pad mc to 6 bits
    wire [5:0] mc_ext = {2'b00, mc};

    reg [5:0] A_temp;

    // Combinational Booth add/subtract
    always @(*) begin
        if (Q[0] == 1'b0 && Q_prev == 1'b1)
            A_temp = A + mc_ext;         // add
        else if (Q[0] == 1'b1 && Q_prev == 1'b0)
            A_temp = A - mc_ext;         // subtract
        else
            A_temp = A;                  // no operation
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            A      <= 6'd0;
            Q      <= 5'd0;
            Q_prev <= 1'b0;
            count  <= 3'd0;
            prod   <= 8'd0;
            busy   <= 1'b0;
        end
        else begin

            if (start) begin
                A      <= 6'd0;
                Q      <= {1'b0, mp};    // zero-pad mp
                Q_prev <= 1'b0;
                count  <= 3'd0;
                busy   <= 1'b1;
            end

            else if (busy) begin
                // Arithmetic right shift of {A_temp, Q, Q_prev}
                A      <= {A_temp[5], A_temp[5:1]};
                Q      <= {A_temp[0], Q[4:1]};
                Q_prev <= Q[0];

                count <= count + 3'd1;

                if (count == 3'd4) begin   // 5 iterations for 5-bit Q
                    prod <= {A_temp[5], A_temp[5:1], A_temp[0], Q[4:1]};
                    busy <= 1'b0;
                end
            end

        end
    end

endmodule