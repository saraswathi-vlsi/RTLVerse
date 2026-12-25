module logic_gates(
    input a,
    input b,
    output out_and,
    output out_or,
    output out_xor,
    output out_not
);
    assign out_and = a & b ;
    assign out_or = a | b ;
    assign out_xor = a ^ b ;
    assign out_not = ~ a ;
  
endmodule
