module HalfAdder(
  input wire a,
  input wire b,
  output wire sum,
  output wire carry
);

  And a1(
    .a(a),
    .b(b),
    .out(carry)
  );
  
  Xor x1(
    .a(a),
    .b(b),
    .out(sum)
  );

endmodule

