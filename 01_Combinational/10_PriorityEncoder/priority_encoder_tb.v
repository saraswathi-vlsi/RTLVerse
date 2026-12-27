module priority_encoder4to2_tb(
);
  reg [3:0]I;
  wire [1:0]Y;
priority_encoder4to2 DUT(
    .I(I),
    .Y(Y)
  );
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, priority_encoder4to2_tb);
    $monitor("Y=%b I=%b",Y,I);
    I=4'b1010; #10;
    I=4'b0111; #10;
    I=4'b0010; #10;
    I=4'b0001; #10;
    I=4'b0100; #10;
    I=4'b1011; #10;
    $finish;
  end
endmodule
