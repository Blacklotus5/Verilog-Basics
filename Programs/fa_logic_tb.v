`timescale 1ns/1ps

module fa_logic_tb;
    // Testbench signals
    reg X, Y, Cin;
    wire Sum, Cout;
    
    // Instantiate DUT
    fa_logic dut (
        .Sum(Sum),
        .Cout(Cout),
        .X(X),
        .Y(Y),
        .Cin(Cin)
    );
    
    // Generate test vectors
    initial begin
        $dumpfile("fa_logic.vcd");
        $dumpvars(0, fa_logic_tb);
        
        // Apply test cases
        X = 0; Y = 0; Cin = 0;
        #60;
        X = 0; Y = 0; Cin = 1;
        #60;
        X = 0; Y = 1; Cin = 0;
        #60;
        X = 0; Y = 1; Cin = 1;
        #60;
        X = 1; Y = 0; Cin = 0;
        #60;
        X = 1; Y = 0; Cin = 1;
        #60;
        X = 1; Y = 1; Cin = 0;
        #60;
        X = 1; Y = 1; Cin = 1;
        #60;
        $finish;
    end
endmodule
