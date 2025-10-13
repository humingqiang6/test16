`timescale 1ns/1ps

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
        $display("Starting simulation...");

        // Инициализация
        clk = 0;
        reset = 1;
        d = 0;
        #10;

        // Сброс
        @(posedge clk);
        $display("Time: %0t, Reset=1, D=%b, Q=%b", $time, d, q);

        // Снятие сброса
        reset = 0;
        d = 1;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        // Переключение D на 0
        d = 0;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        // Переключение D на 1
        d = 1;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        // Сброс во время работы
        reset = 1;
        d = 0;
        @(posedge clk);
        $display("Time: %0t, Reset=1, D=%b, Q=%b", $time, d, q);

        // Снятие сброса, D=0
        reset = 0;
        d = 0;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        // Завершение
        #10;
        $display("Simulation finished.");
        $finish;
    end

    always #5 clk = ~clk; // Тактовый сигнал 100MHz (10ns период / 2)

endmodule