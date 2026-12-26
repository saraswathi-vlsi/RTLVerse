module mux4to1_tb;

    reg i0,i1,i2,i3;
    reg [1:0] select;
    wire y;

    // DUT instantiation
    mux4to1 DUT (
        .i0(i0),
        .i1(i1),
        .i2(i2),
        .i3(i3),
        .select(select),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,mux4to1_tb);

        $monitor("select=%b i0=%b i1=%b i2=%b i3=%b y=%b",
                  select,i0,i1,i2,i3,y);

        i0=0; i1=1; i2=0; i3=1;

        select=2'b00; #10;
        select=2'b01; #10;
        select=2'b10; #10;
        select=2'b11; #10;

        $finish;
    end

endmodule
