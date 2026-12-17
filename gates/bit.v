module Bit(
  input wire a,
  input wire load,
  input wire clk,
  output wire out
);

  wire mux_out;
  
  Mux m1(
    .a(out),
    .b(a),
    .sel(load),
    .out(mux_out)
  );

  Dff dff1(
    .a(mux_out),
    .clk(clk),
    .out(out)
  );
  

endmodule
