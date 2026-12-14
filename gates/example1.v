 
module ex1(
  input wire [15:0] a,
  input wire [15:0] b,
  input wire [1:0] sel,
  output wire [15:0] out
);

  wire [15:0] andResult;
  wire [15:0] orResult;
  wire [15:0] xorResult;
  wire [15:0] nandResult;

  And16 andGate(
    .a(a),
    .b(b),
    .out(andResult)
  );

  Or16 orGate(
    .a(a),
    .b(b),
    .out(orResult)
  );

  Xor16 xorGate(
    .a(a),
    .b(b),
    .out(xorResult)
  );

  Nand16 nandGate(
    .a(a),
    .b(b),
    .out(nandResult)
  );

  Mux4Way16 mux(
    .a(andResult),
    .b(orResult),
    .c(xorResult),
    .d(nandResult),
    .sel(sel),
    .out(out)
  );

endmodule
 
