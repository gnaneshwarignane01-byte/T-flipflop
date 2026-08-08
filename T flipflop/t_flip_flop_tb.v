`timescale 1ns/1ps

module t_flip_flop_tb;

    reg clk;
    reg reset;
    reg t;
    wire q;

    t_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .t(t),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | Reset=%b | T=%b | Q=%b",
                 $time, reset, t, q);

        clk = 0;
        reset = 1;
        t = 0;

        #10 reset = 0;

        // No change
        t = 0; #10;

        // Toggle
        t = 1; #10;

        // Toggle
        t = 1; #10;

        // No change
        t = 0; #10;

        // Toggle
        t = 1; #10;

        reset = 1;
        #10;

        $finish;
    end

endmodule