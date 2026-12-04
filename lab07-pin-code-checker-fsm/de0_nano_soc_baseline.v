module de0_nano_soc_baseline(
    input        CLOCK_50,
    input  [1:0] KEY,
    input  [3:0] SW,
    output [7:0] LED
);

    pattern_checker_fsm uut (
        .clk(CLOCK_50),
        .enter_in(KEY[0]),    // active-low button
        .data_in(SW[3:0]),    // 4-bit switch input
        .data_out(LED[3:0])   // first 4 LEDs
    );

    assign LED[7:4] = 4'b0000;

endmodule
