`timescale 1ns / 1ps

module tb_baugh_wooley;

    reg clk;
    reg reset;
    reg [3:0] a, b;
    wire [7:0] p;

    // Instantiate DUT
    baugh_wooley uut (
        .clk(clk),
        .reset(reset),
        .a(a),
        .b(b),
        .p(p)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    // Task for checking results
    task check;
        input signed [3:0] ta, tb;
        reg   signed [7:0] expected;
        begin
            a = ta;
            b = tb;
            expected = ta * tb;

            @(posedge clk);  // wait 1 cycle (registered output)
            #1;

            if (p !== expected)
                $display("❌ ERROR: a=%0d b=%0d -> p=%0d (expected %0d)", ta, tb, p, expected);
            else
                $display("✅ PASS : a=%0d b=%0d -> p=%0d", ta, tb, p);
        end
    endtask

    initial begin
        // Initialize
        clk = 0;
        reset = 1;
        a = 0;
        b = 0;

        // Apply reset
        #12;
        reset = 0;

        // Test cases
        check(4'd3, 4'd2);
        check(4'd7, 4'd3);
        check(-4'd2, 4'd3);
        check(-4'd4, -4'd2);
        check(4'd0, 4'd5);
        check(4'd1, -4'd8);

        // Random tests
        repeat (10) begin
            check($random, $random);
        end

        #20;
        $display("Simulation Finished");
        $finish;
    end

endmodule
