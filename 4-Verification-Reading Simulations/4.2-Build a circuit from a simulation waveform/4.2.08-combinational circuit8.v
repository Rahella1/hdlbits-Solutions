module top_module (
    input clock,
    input a,
    output p,
    output q
);

    reg p_reg;
    reg q_reg;

    always @(*) begin
        if (clock)
            p_reg = a;
    end

    always @(negedge clock) begin
        q_reg <= a;
    end

    assign p = p_reg;
    assign q = q_reg;

endmodule