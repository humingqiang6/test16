// Testbench for a D Flip-Flop
// Assumes the D Flip-Flop module is named 'd_flipflop'

module d_flipflop_tb();

    // Declare signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module under test
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Generate clock signal (e.g., 10 time units period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5 time units
    end

    // Initial block to control inputs and run the test
    initial begin
        // Initialize signals
        reset = 1; // Assume active-high reset
        d = 0;
        #10; // Wait for a bit

        // Release reset and test
        reset = 0;
        #15;

        // Test sequence
        d = 1; // Set D to 1
        #10;
        d = 0; // Set D to 0
        #10;
        d = 1; // Set D to 1
        #10;
        d = 1; // Keep D at 1
        #10;
        d = 0; // Set D to 0
        #10;

        // Finish simulation
        $finish;
    end

endmodule