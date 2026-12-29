`timescale 1ns/1ps

module custom_tb;

    // Testbench signals
    reg A, B, C, D;
    wire Z;

    // Instantiate the Unit Under Test (UUT)
    custom dut (
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .Z(Z)
    );

    initial begin
        // VCD dumping for GTKWave script compatibility
        $dumpfile("custom.vcd");
        $dumpvars(0, custom_tb);

        // Monitor output changes in console
        $monitor("Time = %0t ns | A=%b B=%b C=%b D=%b | Z=%b", $time, A, B, C, D, Z);

        // Initialize inputs
        A = 0; B = 0; C = 0; D = 0;
        #20;

        // Test vector 1
        A = 0; B = 1; C = 0; D = 0;
        #20;

        // Test vector 2
        A = 1; B = 0; C = 0; D = 0;
        #20;

        // Test vector 3
        A = 1; B = 1; C = 1; D = 0;
        #20;

        // Test vector 4
        A = 1; B = 1; C = 1; D = 1;
        #20;

        $finish;
    end

endmodule
