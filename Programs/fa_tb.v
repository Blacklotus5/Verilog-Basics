`timescale 1ns/1ps

module full_adder_tb;
    // Testbench signals
    reg a, b, cin;
    wire sum, cout;

    // Instantiate the DUT
    full_adder dut (
        .sum(sum),
        .cout(cout),
        .a(a),
        .b(b),
        .cin(cin)
    );

    // Generate test vectors
    initial begin
        $dumpfile("fa.vcd");
        $dumpvars(0, full_adder_tb);

        // Apply test cases
        a = 0; b = 0; cin = 0;
        #120;
        a = 0; b = 0; cin = 1;
        #120;
        a = 0; b = 1; cin = 0;
        #120;
        a = 0; b = 1; cin = 1;
        #120;
        a = 1; b = 0; cin = 0;
        #120;
        a = 1; b = 0; cin = 1;
        #120;
        a = 1; b = 1; cin = 0;
        #120;
        a = 1; b = 1; cin = 1;
        #120;
        $finish;
    end
endmodule
