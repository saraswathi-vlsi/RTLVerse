
module t_ff(
    input t,clk,
    output reg q,
  output qbar
    );
  initial q=0;
  assign qbar=~q;
    always@(posedge clk)begin
        q <= t ? ~q : q ;
    end
endmodule
