// Тестовая плата для D-триггера

`timescale 1ns / 1ps

module tb_d_flip_flop;
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate the D flip-flop module
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize signals
        d = 0;
        rst_n = 0;

        // Wait for a bit, then release reset
        #15;
        rst_n = 1;

        // Apply test vectors
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;

        // End simulation
        #20 $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | D: %b, Q: %b", $time, d, q);
    end

endmodule