module top_module();

    reg clk;
    reg in;
    reg [2:0] s;
    wire out;

    q7 uut (
        .clk(clk),
        .in(in),
        .s(s),
        .out(out)
    );

    // clock: toggles every 5 units (period 10)
    initial clk = 0;
    always #5 clk = ~clk;

    // inputs
    initial begin
        in = 0; s = 3'd2;          // t = 0
        #10 s = 3'd6;              // t = 10
        #10 s = 3'd2; in = 1;      // t = 20
        #10 s = 3'd7; in = 0;      // t = 30
        #10 s = 3'd0; in = 1;      // t = 40
        #30 in = 0;                // t = 70
    end

endmodule