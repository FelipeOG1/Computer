module Nand(
  input wire a,
  input wire b,
  output wire out
);

  wire and1;

  And a1(
    .a(a),
    .b(b),
    .out(and1)
  );

  Not n1(
    .a(and1),
    .out(out)
  );

endmodule
