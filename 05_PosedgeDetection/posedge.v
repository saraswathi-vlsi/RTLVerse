module posedge_detector(
    input clk,
    input rst,
    input start,
    output pos_start
);
    reg start_f;
    always @(posedge clk) begin
        if (rst)
            start_f <= 1'b0;
        else
            start_f <= start;
    end
    assign pos_start = start & !start_f;
endmodule
