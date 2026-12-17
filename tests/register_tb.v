
module Register_tb;

  reg clk;
  reg [15:0] a;
  reg load;
  wire [15:0] out;

  Register reg1(
    .clk(clk),
    .a(a),
    .load(load),
    .out(out)
  );

  always #5 clk = ~clk;

  initial begin
    clk = 0;
    a = 16'h0000;
    load = 0;

    // 1. Load 0x1234
    a = 16'h1234;
    load = 1;
    #10;
    $display("a=%h load=%b out=%h expected=1234", a, load, out);

    // 2. Hold 0x1234
    a = 16'hFFFF;
    load = 0;
    #10;
    $display("a=%h load=%b out=%h expected=1234", a, load, out);

    // 3. Load 0xABCD
    a = 16'hABCD;
    load = 1;
    #10;
    $display("a=%h load=%b out=%h expected=ABCD", a, load, out);

    // 4. Hold 0xABCD
    a = 16'h0000;
    load = 0;
    #10;
    $display("a=%h load=%b out=%h expected=ABCD", a, load, out);

    // 5. Load all zeros
    a = 16'h0000;
    load = 1;
    #10;
    $display("a=%h load=%b out=%h expected=0000", a, load, out);

    // 6. Load all ones
    a = 16'hFFFF;
    load = 1;
    #10;
    $display("a=%h load=%b out=%h expected=FFFF", a, load, out);

    $finish;
  end

endmodule

