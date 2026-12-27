module sr_latch_behavioural_tb;

    reg s,r;
    wire q,qbar;

    sr_latch_behavioural DUT(
        .s(s),
        .r(r),
        .q(q),
        .qbar(qbar)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,sr_latch_behavioural_tb);

        $monitor("S=%b R=%b | Q=%b Qbar=%b",s,r,q,qbar);

        s=0; r=1; #10;  // Reset
        s=0; r=0; #10;  // Hold
        s=1; r=0; #10;  // Set
        s=0; r=0; #10;  // Hold
        s=1; r=1; #10;  // Invalid

        $finish;
    end

endmodule
