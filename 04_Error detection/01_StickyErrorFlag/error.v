module error_detector(
    input clk,
    input rst,
    input error,
    output reg error_flag
);

    always @(posedge clk) begin
        if (rst)
            error_flag <= 1'b0;
        else if (error == 1'b1)
            error_flag <= 1'b1;
        else
            error_flag <= error_flag;
    end

endmodule
