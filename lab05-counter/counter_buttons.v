module counter_buttons (
    input clk,
    input btn_up,
    input btn_down,
    output reg [7:0] count
);

    // We remember what the button was before, so holding a button
    // doesn't count as pressing it again and again
    reg prev_up;
    reg prev_down;

    initial begin
        count = 0;
        prev_up = 0;
        prev_down = 0;
    end

    always @(posedge clk) begin
        if (btn_up && btn_down)
            count <= 0;
        else if (btn_up && !prev_up)
            count <= count + 1;
        else if (btn_down && !prev_down)
            count <= count - 1;

        prev_up <= btn_up;
        prev_down <= btn_down;
    end

endmodule
