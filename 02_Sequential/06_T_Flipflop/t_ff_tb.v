module t_ff_tb;
    reg t,clk;
    wire q,qbar;

  t_ff DUT(.t(t),.clk(clk),.q(q),.qbar(qbar));

    always #5 clk=~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,t_ff_tb);
      $monitor("T=%b CLK=%b | Q=%b Qbar=%b",t,clk,q,qbar);

        clk=0;
        t=0; #10;
        t=1; #10;
        t=0; #10;
        t=1; #10;
        t=1; #10;
        t=0; #10;

        $finish;
    end
endmodule
