module pattern_checker (
  input  logic clk,
  input  logic enter_in,
  input  logic [3:0] data_in,
  output logic [3:0] data_out
);

  logic [3:0] d1, d2, d3;
  logic enter_prev;
  logic enter_pulse;

  initial begin
    d1 = 4'd0;
    d2 = 4'd0;
    d3 = 4'd0;
    enter_prev = 1'b0;
  end

  assign enter_pulse = (~enter_in) & (~enter_prev);

  always_ff @(posedge clk) begin
    enter_prev <= ~enter_in;

    if (enter_pulse) begin
      d1 <= d2;
      d2 <= d3;
      d3 <= data_in;
    end
  end

  always_comb begin
    if ((d1 == 4'd0) && (d2 == 4'd1) && (d3 == 4'd0))
      data_out = 4'b1111;
    else
      data_out = 4'b0000;
  end

endmodule
