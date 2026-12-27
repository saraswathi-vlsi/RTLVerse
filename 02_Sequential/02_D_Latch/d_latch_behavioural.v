module d_latch_behavioral(
    input d,
    input en,
    output reg q,
    output qbar
    );
    assign qbar = ~q ;
    always@(d | en)begin
        case(en)
            1'b0 : q = q ;
            1'b1 : q = d ;
        endcase
    end
endmodule
