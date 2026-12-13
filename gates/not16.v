
module Not16(
  input wire [15:0] a,
  output wire [15:0] out 
);

  assign out = ~a; 

endmodule
