module sr_ff_tb;
    reg s,r,clk;
    wire q,qbar;
    sr_ff DUT(.s(s),.r(r),.clk(clk),.q(q),.qbar(qbar));
    always #5 clk=~clk;
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,sr_ff_tb);
        $monitor("S=%b R=%b CLK=%b | Q=%b Qbar=%b",s,r,clk,q,qbar);

        clk=0;
        s=0;r=0; #10;
        s=0;r=1; #10;
        s=1;r=0; #10;
        s=1;r=1; #10;
        s=0;r=0; #10;

        $finish;
    end
endmodule
