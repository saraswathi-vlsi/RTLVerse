
module decoder3to8_tb;

    reg [2:0] D;
    wire [7:0] Y;

    // DUT Instantiation
    decoder3to8 DUT (
        .D(D),
        .Y(Y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, decoder3to8_tb);

        $monitor("D=%b Y=%b", D, Y);

        D = 3'd0; #10;
        D = 3'd1; #10;
        D = 3'd2; #10;
        D = 3'd3; #10;
        D = 3'd4; #10;
        D = 3'd5; #10;
        D = 3'd6; #10;
        D = 3'd7; #10;

        $finish;
    end

endmodule

