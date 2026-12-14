module Mux4Way16_tb;

    reg [15:0] a;
    reg [15:0] b;
    reg [15:0] c;
    reg [15:0] d;
    reg [1:0] sel;

    wire [15:0] out;

    Mux4Way16 mux1(
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .sel(sel),
        .out(out)
    );

    initial begin

        a = 16'hAAAA;
        b = 16'hBBBB;
        c = 16'hCCCC;
        d = 16'hDDDD;

        sel = 2'b00;
        #10;
        $display("sel=%b out=%h expected=%h", sel, out, a);

        sel = 2'b01;
        #10;
        $display("sel=%b out=%h expected=%h", sel, out, b);

        sel = 2'b10;
        #10;
        $display("sel=%b out=%h expected=%h", sel, out, c);

        sel = 2'b11;
        #10;
        $display("sel=%b out=%h expected=%h", sel, out, d);

        $finish;
    end

endmodule
