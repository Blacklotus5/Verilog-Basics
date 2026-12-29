`timescale 1ns/1ps

// Full Adder Module
module fa_logic(X, Y, Cin, Cout, Sum);
    output Cout, Sum;
    input X, Y, Cin;

    assign Sum = X ^ Y ^ Cin;
    assign Cout = (X & Y) | (X & Cin) | (Y & Cin);
endmodule

// 4-bit Ripple Carry Adder
module fa_4bit(S, Co, A, B, Ci);
    output [3:0] S;
    output Co;
    input [3:0] A, B;
    input Ci;

    wire [3:1] C; // Internal carry wires

    // Port order: (X, Y, Cin, Cout, Sum)
    fa_logic FA0 (A[0], B[0], Ci,   C[1], S[0]);
    fa_logic FA1 (A[1], B[1], C[1], C[2], S[1]);
    fa_logic FA2 (A[2], B[2], C[2], C[3], S[2]);
    fa_logic FA3 (A[3], B[3], C[3], Co,   S[3]);
endmodule
