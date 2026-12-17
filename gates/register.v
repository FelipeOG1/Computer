module Register(
  input wire clk,
  input wire [15:0] a,
  input wire load,
  output wire [15:0] out
);
  wire[15:0] mux_out;
  
  Mux16 mux1(
    .a(out),
    .b(a),
    .sel(load),
    .out(mux_out)
  );
  
  generate
    for (genvar i = 0; i < 16; i = i + 1) begin : DFFS
      
      Dff dff1(
        .a(mux_out[i]),
        .clk(clk),
        .out(out[i])
      );
    end
  endgenerate

endmodule



