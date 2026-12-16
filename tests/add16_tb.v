module Add16_tb;

    reg [15:0] a;
    reg [15:0] b;
    wire [15:0] out;

    reg [16:0] expected;
    integer i;

    Add16 dut(
        .a(a),
        .b(b),
        .out(out)
    );

    task check;
        begin
            expected = {1'b0, a} + {1'b0, b};
            #10;

            if (out !== expected[15:0]) begin
                $display("FAIL: a=%h b=%h out=%h expected=%h",
                         a, b, out, expected[15:0]);
            end
            else begin
                $display("PASS: a=%h b=%h out=%h",
                         a, b, out);
            end
        end
    endtask

    initial begin

        // Basic tests
        a = 16'h0000; b = 16'h0000; check();
        a = 16'h0001; b = 16'h0001; check();
        a = 16'h0005; b = 16'h0003; check();

        // Carry propagation
        a = 16'h000F; b = 16'h0001; check();
        a = 16'h00FF; b = 16'h0001; check();
        a = 16'h0FFF; b = 16'h0001; check();
        a = 16'h7FFF; b = 16'h0001; check();

        // Overflow (16-bit result)
        a = 16'hFFFF; b = 16'h0001; check();
        a = 16'hFFFF; b = 16'hFFFF; check();

        // Alternating bits
        a = 16'hAAAA; b = 16'h5555; check();
        a = 16'hAAAA; b = 16'hAAAA; check();

        // Random tests
        for (i = 0; i < 100; i = i + 1) begin
            a = $random;
            b = $random;
            check();
        end

        $display("All tests completed.");
        $finish;
    end

endmodule

