`timescale 1ns/1ps

// 1. D Flip-Flop (Data)
module d_ff (
    input clk, rst, d,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;
    always @(posedge clk or posedge rst) begin
        if (rst) q <= 1'b0;
        else     q <= d;
    end
endmodule

// 2. T Flip-Flop (Toggle)
module t_ff (
    input clk, rst, t,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;
    always @(posedge clk or posedge rst) begin
        if (rst)     q <= 1'b0;
        else if (t)  q <= ~q;
        else         q <= q;
    end
endmodule

// 3. JK Flip-Flop
module jk_ff (
    input clk, rst, j, k,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;
    always @(posedge clk or posedge rst) begin
        if (rst) q <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q <= q;     // Hold
                2'b01: q <= 1'b0;  // Reset
                2'b10: q <= 1'b1;  // Set
                2'b11: q <= ~q;    // Toggle
            endcase
        end
    end
endmodule

// 4. SR Flip-Flop (Set-Reset)
module sr_ff (
    input clk, rst, s, r,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;
    always @(posedge clk or posedge rst) begin
        if (rst) q <= 1'b0;
        else begin
            case ({s, r})
                2'b00: q <= q;     // Hold
                2'b01: q <= 1'b0;  // Reset
                2'b10: q <= 1'b1;  // Set
                2'b11: q <= 1'bx;  // Invalid (X)
            endcase
        end
    end
endmodule
