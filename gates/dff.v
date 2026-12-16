module Dff(
  input wire a,
  input wire clk,
  output reg out
);
  // <= nonblocking assignment so out = a at the next cycle. 
  // if out = a would set a as soon as the clock so no sequential logic would work
  
  always @(posedge clk) begin
    out <= a;
  end
  
endmodule
