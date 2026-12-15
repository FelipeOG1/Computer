
module HalfAdder_tb;

  reg a;
  reg b;
  wire sum;
  wire carry;

  HalfAdder dut(
    .a(a),
    .b(b),
    .sum(sum),
    .carry(carry)
  );

  initial begin
    a = 0;
    b = 0;
    #10;
    $display("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);

    a = 0;
    b = 1;
    #10;
    $display("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);

    a = 1;
    b = 0;
    #10;
    $display("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);

    a = 1;
    b = 1;
    #10;
    $display("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);

    $finish;
  end

endmodule

