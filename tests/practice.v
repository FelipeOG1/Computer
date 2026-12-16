module practice;

  reg [15:0] a;
  reg [15:0] b;

  wire [15:0] out;

  Add16 o1(
    .a(a),
    .b(b),
    .out(out)
  );

  initial begin
    a = 20;
    b = -3;

    #10;

    $display("a   = %b", a);
    $display("b   = %b", b);
    $display("out = %b", out);

    $finish;
  end

endmodule
