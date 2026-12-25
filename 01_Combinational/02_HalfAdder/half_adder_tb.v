module half_adder_tb(

    );
    reg a,b;
    wire sum,carry_out;
    half_adder uut(
        .a(a),
        .b(b),
        .sum(sum),
        .carry_out(carry_out)
    );
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0, half_adder_tb);
        $monitor("a=%b b=%b sum=%b carry=%b",a,b,sum,carry_out);
        a=0; b=0; #10;
        a=0; b=1; #10;
        a=1; b=0; #10;
        a=1; b=1; #10;

        $finish;
    end
endmodule
