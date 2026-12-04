module tb;

  logic clk;
  logic enter_in;
  logic [3:0] data_in;
  logic [3:0] data_out;

  pattern_checker uut (
    .clk(clk),
    .enter_in(enter_in),
    .data_in(data_in),
    .data_out(data_out)
  );

  always #5 clk = ~clk;

  task press(input [3:0] val);
    begin
      data_in = val;
      enter_in = 1;
      #10;
      enter_in = 0;
      #10;
    end
  endtask

  initial begin
    clk = 0;
    enter_in = 0;
    data_in = 0;

    press(4'd2);
    press(4'd5);
    press(4'd0);
    press(4'd1);
    press(4'd0);

    #20;
    $finish;
  end

endmodule
