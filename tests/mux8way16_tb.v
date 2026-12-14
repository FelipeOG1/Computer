module Mux8Way16_tb;

  reg [15:0] a, b, c, d;
  reg [15:0] e, f, g, h;
  reg [2:0] sel;

  wire [15:0] out;

  Mux8Way16 mux1(
    .a(a), .b(b),
    .c(c), .d(d),
    .e(e), .f(f),
    .g(g), .h(h),
    .sel(sel),
    .out(out)
  );

  initial begin

    a = 16'hAAAA;
    b = 16'hBBBB;
    c = 16'hCCCC;
    d = 16'hDDDD;
    e = 16'hEEEE;
    f = 16'hFFFF;
    g = 16'h1234;
    h = 16'h5678;

    sel = 3'b000;
    #10;
    $display("sel=%b out=%h expected=%h", sel, out, a);

    sel = 3'b001;
    #10;
    $display("sel=%b out=%h expected=%h", sel, out, b);

    sel = 3'b010;
    #10;
    $display("sel=%b out=%h expected=%h", sel, out, c);

    sel = 3'b011;
    #10;
    $display("sel=%b out=%h expected=%h", sel, out, d);

    sel = 3'b100;
    #10;
    $display("sel=%b out=%h expected=%h", sel, out, e);

    sel = 3'b101;
    #10;
    $display("sel=%b out=%h expected=%h", sel, out, f);

    sel = 3'b110;
    #10;
    $display("sel=%b out=%h expected=%h", sel, out, g);

    sel = 3'b111;
    #10;
    $display("sel=%b out=%h expected=%h", sel, out, h);

    $finish;
  end

endmodule
