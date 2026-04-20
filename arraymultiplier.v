module ee (
    input clk,            
    input rst,           
    input [3:0] a, b, 
    output reg [7:0] z    );

    wire [12:0] s, c;
    wire p[3:0][3:0];
    wire [7:0] product_comb;     
    genvar i, j;
    generate
        for(i=0; i<4; i=i+1) begin: row
            for(j=0; j<4; j=j+1) begin: col
                and pp(p[i][j], a[i], b[j]);
            end
        end
    endgenerate

    assign product_comb[0] = p[0][0];
    
    ha h0(p[1][0], p[0][1], s[0], c[0]);
    fa f0(p[2][0], p[1][1], c[0], s[1], c[1]);
    fa f1(p[3][0], p[2][1], c[1], s[2], c[2]);
    ha h1(p[3][1], c[2], s[3], c[3]);

    assign product_comb[1] = s[0];

    ha h2(p[0][2], s[1], s[4], c[4]);
    fa f2(p[1][2], s[2], c[4], s[5], c[5]);
    fa f3(p[2][2], s[3], c[5], s[6], c[6]);
    fa f4(p[3][2], c[3], c[6], s[7], c[7]);

    assign product_comb[2] = s[4];

    ha h3(p[0][3], s[5], s[8], c[8]);
    fa f5(p[1][3], s[6], c[8], s[9], c[9]);
    fa f6(p[2][3], s[7], c[9], s[10], c[10]);
    fa f7(p[3][3], c[7], c[10], s[11], c[11]);

    assign product_comb[3] = s[8];
    assign product_comb[4] = s[9];
    assign product_comb[5] = s[10];
    assign product_comb[6] = s[11];
    assign product_comb[7] = c[11];
   

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            z <= 8'b0;         
        end else begin
            z <= product_comb;  
        end
    end

endmodule

module ha(input a, b, output s, co);
    assign s  = a ^ b;
    assign co = a & b;
endmodule

module fa(input a, b, c, output s, cm);
    assign s  = a ^ b ^ c;
    assign cm = (a & b) | (b & c) | (c & a);
endmodule