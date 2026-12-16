module Dff_tb;

  reg a;
  reg clk = 0;
  wire out;

  Dff dff1(
    .a(a),
    .clk(clk),
    .out(out)
  );

  always #5 clk = ~clk;

  initial begin
    $monitor("time=%0t | clk=%b | a=%b | out=%b", $time, clk, a, out);

    a = 0;
    #10;

    a = 1;
    #10;

    a = 0;
    #10;

    a = 1;
    #10;

    a = 0;
    #10;

    $finish;
  end

endmodule
