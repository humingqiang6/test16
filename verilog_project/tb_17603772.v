module tb_d_flip_flop;
    reg clk;
    reg reset;
    reg d;
    wire q;

    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    initial begin
        $dumpfile("tb_d_flip_flop.vcd");
        $dumpvars(0, tb_d_flip_flop);
        clk = 0;
        reset = 1;
        d = 0;
        #10 reset = 0;
        #5 d = 1;
        #10 d = 0;
        #5 d = 1;
        #10 $finish;
    end

    always #5 clk = ~clk;

endmodule
