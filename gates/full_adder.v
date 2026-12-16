module FullAdder(
  input wire a,
  input wire b,
  input wire c,
  output wire sum,
  output wire carry
);

  wire s1;
  wire c1;
  wire c2;
  
  HalfAdder hf1(
    .a(a),
    .b(b),
    .sum(s1),
    .carry(c1)
  );

  HalfAdder hf2(
  .a(s1),
  .b(c),
  .sum(sum),
  .carry(c2)
  );

  Or o1(
    .a(c1),
    .b(c2),
    .out(carry)
  );

endmodule

