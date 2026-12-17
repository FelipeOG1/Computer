
module Bit_tb;

  reg a;
  reg load;
  reg clk;
  wire out;

  Bit bit1(
    .a(a),
    .load(load),
    .clk(clk),
    .out(out)
  );

  initial begin
    clk = 0;
    a = 0;
    load = 0;

    // Wait for initial clock edge
    #10;

    // 1. Load 1
    a = 1;
    load = 1;
    #10;
    $display("a=%b load=%b out=%b expected=1", a, load, out);

    // 2. Hold 1, even when a changes to 0
    a = 0;
    load = 0;
    #10;
    $display("a=%b load=%b out=%b expected=1", a, load, out);

    // 3. Load 0
    load = 1;
    #10;
    $display("a=%b load=%b out=%b expected=0", a, load, out);

    // 4. Hold 0, even when a changes to 1
    a = 1;
    load = 0;
    #10;
    $display("a=%b load=%b out=%b expected=0", a, load, out);

    // 5. Load 1 again
    load = 1;
    #10;
    $display("a=%b load=%b out=%b expected=1", a, load, out);

    $finish;
  end

  always #5 clk = ~clk;

endmodule

