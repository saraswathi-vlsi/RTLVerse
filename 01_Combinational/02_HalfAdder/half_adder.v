module half_adder(
    input a,
    input b,
    output sum,
    output carry_out
    );
    assign sum = a ^ b ;
    assign carry_out = a & b ;
    /* xor x1(sum,a,b);
    and a1(carry,a,b); */
endmodule
