`timescale 1ns/1ps

// Custom digital circuit

module custom(A, B, C, D, Z);
    input A, B, C, D;
    output Z;
    wire E, F, G, H, J;

    // Logic Design
    and #5 (G, A, B, C);
    or  #5 (E, G, D);
    nor #5 (H, B, C);
    nand #5 (F, A, H);
    not #2 (J, F);
    xor #5 (Z, E, J);

endmodule
