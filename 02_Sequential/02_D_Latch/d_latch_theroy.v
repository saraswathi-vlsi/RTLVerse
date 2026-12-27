module d_latch_theory(
    input d,
    input en,
    output q,qbar
    );
    wire S,R;

    and(S,d,en);
    and(R,~d,en);

    nor(q,R,qbar);
    nor(qbar,S,q);
endmodule
