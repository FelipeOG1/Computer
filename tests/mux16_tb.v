module Mux16_tb;

    reg [15:0] a;
    reg [15:0] b;
    reg sel;
    wire [15:0] out;

    Mux16 mux1(
        .a(a),
        .b(b),
        .sel(sel),
        .out(out)
    );

    initial begin
        a = 16'b0000000000000000;
        b = 16'b1111111111111111;
        sel = 0;
        #10;
        $display("sel=%b a=%b b=%b out=%b", sel, a, b, out);

        sel = 1;
        #10;
        $display("sel=%b a=%b b=%b out=%b", sel, a, b, out);

        a = 16'b1010101010101010;
        b = 16'b0101010101010101;
        sel = 0;
        #10;
        $display("sel=%b a=%b b=%b out=%b", sel, a, b, out);

        sel = 1;
        #10;
        $display("sel=%b a=%b b=%b out=%b", sel, a, b, out);

        a = 16'b1100110011001100;
        b = 16'b1111000011110000;
        sel = 0;
        #10;
        $display("sel=%b a=%b b=%b out=%b", sel, a, b, out);

        sel = 1;
        #10;
        $display("sel=%b a=%b b=%b out=%b", sel, a, b, out);

        $finish;
    end
endmodule
