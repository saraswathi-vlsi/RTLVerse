module decoder3to8(
    input [2:0] D,
    output reg [7:0] Y
);

    always @(*) begin
        Y = 8'b00000001 << D;
    end

endmodule
