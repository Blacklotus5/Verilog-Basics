`timescale 1ns/1ps

// Full Adder Module
module full_adder(sum, cout, a, b, cin);
    input a, b, cin;
    output sum, cout;

    wire c1, c2, c3;

    // Sum = a XOR b XOR cin
    xor (c1, a, b);
    xor (sum, c1, cin);

    // Carry-out logic
    and (c2, a, b);
    and (c3, c1, cin);
    or  (cout, c2, c3);
endmodule
