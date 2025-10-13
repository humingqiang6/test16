`timescale 1ns / 1ps

module tb_d_flip_flop;

    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Clock generation: 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5ns, making a 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        rst_n = 0;
        d = 0;
        #10; // Wait for a bit after reset assertion

        // Release reset
        rst_n = 1;
        #10;

        // Apply test vectors
        d = 1; #20;
        d = 0; #20;
        d = 1; #20;
        d = 0; #20;

        // Finish simulation
        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns, clk: %b, rst_n: %b, d: %b, q: %b", $time, clk, rst_n, d, q);
    end

endmodule