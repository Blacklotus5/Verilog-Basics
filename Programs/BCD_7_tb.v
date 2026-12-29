`timescale 1ns/1ps

module bcd_seven_tb;
    reg [3:0] bcd;
    wire [7:1] seven;

    bcd_seven dut (
        .bcd(bcd),
        .seven(seven)
    );

    initial begin
        $dumpfile("BCD_7.vcd");
        $dumpvars(0, bcd_seven_tb);

        for (integer i = 0; i < 16; i = i + 1) begin
            bcd = i;
            #10;
            $display("bcd=%0d -> seven=%7b", bcd, seven);
        end

        #10;
        $finish;
    end
endmodule
