module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input x,
    input y,
    output f,
    output g
);

    parameter A       = 3'd0,
              B       = 3'd1,
              S_WAIT  = 3'd2,
              S_1     = 3'd3,
              S_10    = 3'd4,
              G_CHK1  = 3'd5,
              G_CHK2  = 3'd6,
              G_PERM  = 3'd7,
              G0_PERM = 4'd8;

    reg [3:0] state, next_state;

    // State table (combinational next-state logic)
    always @(*) begin
        case (state)
            A:       next_state = B;
            B:       next_state = S_WAIT;
            S_WAIT:  next_state = x ? S_1 : S_WAIT;
            S_1:     next_state = x ? S_1 : S_10;
            S_10:    next_state = x ? G_CHK1 : S_WAIT;
            G_CHK1:  next_state = y ? G_PERM : G_CHK2;
            G_CHK2:  next_state = y ? G_PERM : G0_PERM;
            G_PERM:  next_state = G_PERM;
            G0_PERM: next_state = G0_PERM;
            default: next_state = A;
        endcase
    end

    // State flip-flops (active-low synchronous reset)
    always @(posedge clk) begin
        if (!resetn)
            state <= A;
        else
            state <= next_state;
    end

    // Moore outputs
    assign f = (state == B);
    assign g = (state == G_CHK1) || (state == G_CHK2) || (state == G_PERM);

endmodule