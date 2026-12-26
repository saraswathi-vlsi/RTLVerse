
module demux1to4_tb;

    reg datain;
    reg [1:0] select;
    wire [3:0] y;

    // DUT Instantiation
    demux1to4 DUT (
        .datain(datain),
        .select(select),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, demux1to4_tb);

        $monitor("datain=%b select=%b y=%b", datain, select, y);

        datain = 0; select = 2'b00; #10;
        datain = 1; select = 2'b00; #10;
        datain = 1; select = 2'b01; #10;
        datain = 1; select = 2'b10; #10;
        datain = 1; select = 2'b11; #10;

        datain = 0; select = 2'b11; #10;

        $finish;
    end

endmodule


