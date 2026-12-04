module de0_nano_soc_baseline(
    input CLOCK_50,
    input [1:0] KEY,
    input [3:0] SW,
    output reg [7:0] LED
);

  wire [11:0] data = 12'b101101011001;
  reg [3:0] bit_index = 4'd0;
  reg [25:0] counter = 26'd0;

  // change FREQ to change how fast the bits are shown
  localparam CLOCK_FREQ = 50_000_000;
  localparam FREQ = 27;
  localparam DELAY = CLOCK_FREQ / FREQ;

  always @(posedge CLOCK_50 or negedge KEY[0]) begin
    if (!KEY[0]) begin
      bit_index <= 4'd0;
      counter <= 26'd0;
    end else begin

      if (counter == DELAY - 1) begin
        counter <= 26'd0;

        if (bit_index == 4'd11)
          bit_index <= 4'd0;
        else
          bit_index <= bit_index + 4'd1;

      end else begin
        counter <= counter + 26'd1;
      end
    end
  end

  always @(*) begin
    LED = 8'b00000000;
    LED[0] = data[bit_index];
  end

endmodule
