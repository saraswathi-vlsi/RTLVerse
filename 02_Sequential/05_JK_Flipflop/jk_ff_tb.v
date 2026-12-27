module jk_ff_tb;
    reg j,k,clk;
    wire q,qbar;

  jk_ff DUT(.j(j),.k(k),.clk(clk),.q(q),.qbar(qbar));

    always #5 clk=~clk;

    initial begin
        $dumpfile("dump.vcd");
      $dumpvars(0,jk_ff_tb);
      $monitor("J=%b K=%b CLK=%b | Q=%b",j,k,clk,q);

        clk=0;
        j=0;k=0; #10;
        j=0;k=1;#10;
        j=1;k=0;#10;
        j=1;k=1;#10;

        $finish;
    end
endmodule
