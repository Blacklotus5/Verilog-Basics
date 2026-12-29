module bcd_seven (bcd, seven);
input [3:0] bcd;
output [7:1] seven;
reg [7:1] seven;

always @(bcd)
begin
    case (bcd)
            4'd0: seven = 7'b1111110;
            4'd1: seven = 7'b0110000;
            4'd2: seven = 7'b1101101;
            4'd3: seven = 7'b1111001;
            4'd4: seven = 7'b0110011;
            4'd5: seven = 7'b1011011;
            4'd6: seven = 7'b1011111;
            4'd7: seven = 7'b1110000;
            4'd8: seven = 7'b1111111;
            4'd9: seven = 7'b1111011;
            default: seven = 7'b0000000;
        endcase
    end
endmodule
        