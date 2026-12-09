module top_module (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output reg [3:0] q
);

    always @(posedge clk) begin
        if (shift_ena) begin
            // Shift in MSB first (data enters at LSB, shifting existing bits left)
            q <= {q[2:0], data};
        end
        else if (count_ena) begin
            // Decrement current value
            q <= q - 4'd1;
        end
    end

endmodule