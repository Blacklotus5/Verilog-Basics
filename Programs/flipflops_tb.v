`timescale 1ns/1ps

module flipflops_tb;
    reg clk, rst;
    reg d, t, j, k, s, r;

    // Outputs
    wire q_d, q_d_bar;
    wire q_t, q_t_bar;
    wire q_jk, q_jk_bar;
    wire q_sr, q_sr_bar;

    // Instantiate all 4 DUTs
    d_ff  u_d  (.clk(clk), .rst(rst), .d(d), .q(q_d), .q_bar(q_d_bar));
    t_ff  u_t  (.clk(clk), .rst(rst), .t(t), .q(q_t), .q_bar(q_t_bar));
    jk_ff u_jk (.clk(clk), .rst(rst), .j(j), .k(k), .q(q_jk), .q_bar(q_jk_bar));
    sr_ff u_sr (.clk(clk), .rst(rst), .s(s), .r(r), .q(q_sr), .q_bar(q_sr_bar));

    // 10ns Clock Generation (50MHz)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("flipflops.vcd");
        $dumpvars(0, flipflops_tb);

        // Initialize Signals
        clk = 0; rst = 1;
        d = 0; t = 0; j = 0; k = 0; s = 0; r = 0;
        #12;
        rst = 0; // Release Reset

        // Test D-FF & T-FF
        #10 d = 1; t = 1;
        #10 d = 0; t = 1;
        #10 d = 1; t = 0;

        // Test JK-FF Operations
        #10 j = 1; k = 0; // Set
        #10 j = 0; k = 1; // Reset
        #10 j = 1; k = 1; // Toggle
        #10 j = 0; k = 0; // Hold

        // Test SR-FF Operations
        #10 s = 1; r = 0; // Set
        #10 s = 0; r = 1; // Reset
        #10 s = 0; r = 0; // Hold

        #20 $finish;
    end
endmodule
