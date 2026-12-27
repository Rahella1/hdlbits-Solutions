module top_module ( output reg A, output reg B );

    // generate input patterns here
    initial begin
        A = 0;
        B = 0;
        #10 A = 1;   // t = 10
        #5  B = 1;   // t = 15
        #5  A = 0;   // t = 20
        #20 B = 0;   // t = 40
    end

endmodule