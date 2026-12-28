module posedge_detector_tb;
    reg clk, rst, start;
    wire pos_start;

    posedge_detector DUT(
        .clk(clk),
        .rst(rst),
        .start(start),
        .pos_start(pos_start)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, posedge_detector_tb);
        $monitor("Time=%0t | clk=%b | rst=%b | start=%b | pos_start=%b", $time, clk, rst, start, pos_start);

        clk = 0;
        rst = 1;
        start = 0;
        #10 rst = 0;
        #10 start = 1;
        #30 start = 0;
        #10 start = 1;
        #10 start = 0;
        #10 $finish;
    end
endmodule
