module Xor(
  input wire a,
  input wire b,
  output wire out
);

  wire notA;
  wire notB;
  wire and1;
  wire and2;

  Not n1(
    .a(a),
    .out(notA)
  );

  Not n2(
    .a(b),
    .out(notB)
  );

  And a1(
    .a(a),
    .b(notB),
    .out(and1)
  );

  And a2(
    .a(notA),
    .b(b),
    .out(and2)
  );

  Or o1(
    .a(and1),
    .b(and2),
    .out(out)
  );

endmodule
