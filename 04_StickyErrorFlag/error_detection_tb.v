module error_detector_tb;
    reg clk, rst, error;
    wire error_flag;
    error_detector DUT(
        .clk(clk),
        .rst(rst),
        .error(error),
        .error_flag(error_flag)
    );

    // Clock generation
    always #5 clk = ~clk;
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, error_detector_tb);

        $monitor("Time=%0t | rst=%b | error=%b | error_flag=%b",
                  $time, rst, error, error_flag);

        clk = 0;
        rst = 1;
        error = 0;
        #10 rst = 0;
        #10 error = 0;
        #10 error = 1;
        #10 error = 0;
        #20 error = 0;
        #10 rst = 1;
        #10 rst = 0;
        #10 $finish;

    end
endmodule
