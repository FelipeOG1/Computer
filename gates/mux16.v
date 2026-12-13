module Mux16(
  input wire [15:0] a,
  input wire [15:0] b,
  input wire sel,
  output wire [15:0] out
);

  wire notsel;
  wire [15:0] and1;
  wire [15:0] and2;

  Not nsel(
    .a(sel),
    .out(notsel)
  );

  And16 a1(
    .a(a),
    .b({16{notsel}}),
    .out(and1)
  );

  And16 a2(
    .a(b),
    .b({16{sel}}),
    .out(and2)
  );

  Or16 o1(
    .a(and1),
    .b(and2),
    .out(out)
  );

endmodule
