module pattern_checker_fsm(
    input  logic clk,            // 50 MHz clock
    input  logic enter_in,       // KEY[0], active-low pushbutton
    input  logic [3:0] data_in,  // SW[3:0]
    output logic [3:0] data_out  // LED[3:0]
);

    typedef enum logic [1:0] {
        S0,   // nothing matched yet
        S1,   // saw 0000
        S2,   // saw 0000, then 0001
        S3    // saw 0000, then 0001, then 0000
    } state_t;

    state_t state = S0;
    state_t next_state;

    // button synchronizer
    logic btn_sync_0 = 1'b1;
    logic btn_sync_1 = 1'b1;
    logic btn_prev   = 1'b1;

    // one-clock pulse on button press
    logic enter_pulse;

    always_ff @(posedge clk) begin
        btn_sync_0 <= enter_in;
        btn_sync_1 <= btn_sync_0;
        btn_prev   <= btn_sync_1;
    end

    // active-low press detect: 1 -> 0
    assign enter_pulse = btn_prev & ~btn_sync_1;

    // state register
    always_ff @(posedge clk) begin
        if (enter_pulse)
            state <= next_state;
    end

    // next-state logic
    always_comb begin
        next_state = state;

        case (state)
            S0: begin
                if (data_in == 4'b0000)
                    next_state = S1;
                else
                    next_state = S0;
            end

            S1: begin
                if (data_in == 4'b0001)
                    next_state = S2;
                else if (data_in == 4'b0000)
                    next_state = S1;
                else
                    next_state = S0;
            end

            S2: begin
                if (data_in == 4'b0000)
                    next_state = S3;
                else
                    next_state = S0;
            end

            S3: begin
                next_state = S0;
            end

            default: begin
                next_state = S0;
            end
        endcase
    end

    // Moore output logic
    always_comb begin
        case (state)
            S3:      data_out = 4'b1111;
            default: data_out = 4'b0000;
        endcase
    end

endmodule
