module FullAdder_tb;

  reg a;
  reg b;
  reg c;

  wire sum;
  wire carry;

  FullAdder dut(
    .a(a),
    .b(b),
    .c(c),
    .sum(sum),
    .carry(carry)
  );

  initial begin
    $dumpfile("FullAdder.vcd");
    $dumpvars(0, FullAdder_tb);

    a = 0; b = 0; c = 0; #10;
    $display("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);

    a = 0; b = 0; c = 1; #10;
    $display("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);

    a = 0; b = 1; c = 0; #10;
    $display("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);

    a = 0; b = 1; c = 1; #10;
    $display("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);

    a = 1; b = 0; c = 0; #10;
    $display("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);

    a = 1; b = 0; c = 1; #10;
    $display("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);

    a = 1; b = 1; c = 0; #10;
    $display("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);

    a = 1; b = 1; c = 1; #10;
    $display("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);

    $finish;
  end

endmodule

