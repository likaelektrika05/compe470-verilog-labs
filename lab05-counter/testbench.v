`timescale 1ns/1ps

module tb;

    parameter DELAY = 10;

    reg clk;
    reg btn_up;
    reg btn_down;
    wire [7:0] count;

    counter_buttons uut (
        .clk(clk),
        .btn_up(btn_up),
        .btn_down(btn_down),
        .count(count)
    );

    // clock generator
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        clk = 0;
        btn_up = 0;
        btn_down = 0;
        #DELAY;

        btn_up = 1;      // press UP
        #DELAY;
        btn_up = 0;
        #DELAY;

        btn_up = 1;      // press UP
        #DELAY;
        btn_up = 0;
        #DELAY;

        btn_down = 1;    // press DOWN
        #DELAY;
        btn_down = 0;
        #DELAY;

        btn_up = 1;      // press BOTH -> reset to 0
        btn_down = 1;
        #DELAY;
        btn_up = 0;
        btn_down = 0;
        #DELAY;

        $finish;
    end

endmodule
