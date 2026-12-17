module Dmux(
  input wire in,
  input wire sel,
  output wire a,
  output wire b
);

  wire notsel;
  
  Not n1(
   .a(sel),
   .out(notsel)
  );

  And a1(
    .a(in),
    .b(notsel),
    .out(a)
  );
  
  And a2(
    .a(in),
    .b(sel),
    .out(b)
  );
  
endmodule;
