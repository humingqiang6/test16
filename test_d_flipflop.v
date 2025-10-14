`timescale 1ns / 1ps

module test_d_flipflop;
    reg clk;
    reg d;
    wire q;

    // Instantiate the D flip-flop module
    d_flipflop uut (
        .clk(clk),
        .d(d),
        .q(q)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize inputs
        d = 0;
        #10;

        d = 1;
        #10;

        d = 0;
        #10;

        d = 1;
        #10;

        // Finish simulation
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t, D: %b, Q: %b", $time, d, q);
    end
endmodule