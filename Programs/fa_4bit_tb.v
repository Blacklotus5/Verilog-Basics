`timescale 1ns/1ps

module fa_4bit_tb;
    reg [3:0] A, B;
    reg Ci;
    wire [3:0] S;
    wire Co;

    // Instantiate 4-bit adder
    fa_4bit dut (
        .S(S),
        .Co(Co),
        .A(A),
        .B(B),
        .Ci(Ci)
    );

    initial begin
        $dumpfile("fa_4bit.vcd");
        $dumpvars(0, fa_4bit_tb);

        // Case 1: 0 + 0 + 0 = 0 (Co=0, S=0)
        A = 4'b0000; B = 4'b0000; Ci = 0; #40;

        // Case 2: 5 + 3 + 0 = 8 (Co=0, S=8)
        A = 4'b0101; B = 4'b0011; Ci = 0; #40;

        // Case 3: 7 + 8 + 0 = 15 (Co=0, S=F) - Max value without carry-out
        A = 4'b0111; B = 4'b1000; Ci = 0; #40;

        // Case 4: Single LSB Carry Ripple (1 + 0 + 1 = 2)
        A = 4'b0001; B = 4'b0000; Ci = 1; #40;

        // Case 5: Carry Ripple Across All Bits (15 + 0 + 1 = 16 -> Co=1, S=0)
        A = 4'b1111; B = 4'b0000; Ci = 1; #40;

        // Case 6: 10 + 5 + 1 = 16 (Co=1, S=0)
        A = 4'b1010; B = 4'b0101; Ci = 1; #40;

        // Case 7: Alternating Bits (10 + 5 + 0 = 15 -> Co=0, S=F)
        A = 4'b1010; B = 4'b0101; Ci = 0; #40;

        // Case 8: Maximum Input Overflow (15 + 15 + 1 = 31 -> Co=1, S=F)
        A = 4'b1111; B = 4'b1111; Ci = 1; #40;

        $finish;
    end
endmodule
