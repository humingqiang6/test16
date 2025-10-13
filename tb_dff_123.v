// Testbench for D Flip-Flop
module tb_dff();
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop module (assuming its name is dff)
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Generate clock with 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5 time units
    end

    // Main test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        #10; // Wait for some time

        // Release reset
        reset = 0;
        #10;

        // Test different input values
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        #20;

        // End simulation
        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time: %0t, CLK: %b, RESET: %b, D: %b, Q: %b", $time, clk, reset, d, q);
    end

endmodule