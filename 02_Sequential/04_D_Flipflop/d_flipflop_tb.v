module d_ff_tb;
    reg d,clk;
    wire q;

    d_ff DUT(.d(d),.clk(clk),.q(q));

    always #5 clk=~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,d_ff_tb);
        $monitor("D=%b CLK=%b | Q=%b",d,clk,q);

        clk=0;
        d=0; #10;
        d=1; #10;
        d=0; #10;
        d=1; #10;
        d=0; #10;

        $finish;
    end
endmodule
