module tb;

    logic clk;
    logic enter_in;
    logic [3:0] data_in;
    logic [3:0] data_out;

    pattern_checker_fsm uut (
        .clk(clk),
        .enter_in(enter_in),
        .data_in(data_in),
        .data_out(data_out)
    );

    // clock: 10 time units period
    always #5 clk = ~clk;

    // simulate one active-low button press
    task press(input [3:0] val);
        begin
            data_in = val;

            enter_in = 1'b1;  // idle
            #20;

            enter_in = 1'b0;  // press
            #20;

            enter_in = 1'b1;  // release
            #40;
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        clk = 1'b0;
        enter_in = 1'b1;      // not pressed
        data_in = 4'b0000;

        // wrong sequence examples
        press(4'b0011);
        press(4'b0010);

        // correct sequence: 0000 -> 0001 -> 0000
        press(4'b0000);
        press(4'b0001);
        press(4'b0000);

        #100;
        $finish;
    end

endmodule
