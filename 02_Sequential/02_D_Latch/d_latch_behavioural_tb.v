module d_latch_tb;
    reg d, en;
    wire q, qbar;
    d_latch_behavioral DUT (
        .d(d),
        .en(en),
        .q(q),
        .qbar(qbar)
    );
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, d_latch_tb);
        $monitor("EN=%b D=%b Q=%b Qbar=%b", en, d, q, qbar);
        en = 0; d = 0;#10;
        en = 1; d = 0;#10;
        en = 1; d = 1;#10;
        en = 0; d = 0; #10;
        en = 0; d = 1; #10;
        en = 1; d = 0; #10;
        $finish;
    end
endmodule
