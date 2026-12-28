module top_module();

    reg [1:0] in;   // driven by the testbench
    wire out;       // driven by the AND gate

    // instantiate the gate under test
    andgate uut (
        .in(in),
        .out(out)
    );

    initial begin
        in = 2'b00;        // t = 0
        #10 in = 2'b01;    // t = 10
        #10 in = 2'b10;    // t = 20
        #10 in = 2'b11;    // t = 30
    end

endmodule