module Mux(
  input wire a,
  input wire b,
  input wire sel,
  output wire out
);
//if sel 0 out a else out b
  wire notsel;
  wire and1;
  wire and2;
  
  Not nsel(
    .a(sel),
    .out(notsel)
  );
  
  And a1(
    .a(a),
    .b(notsel),
    .out(and1)
  );
  
  And a2(
    .a(b),
    .b(sel),
    .out(and2)
  );
  
  Or o1(
    .a(and1),
    .b(and2),
    .out(out)
  );

endmodule


