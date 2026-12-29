module tb;
    reg [31:0] A;
    reg [31:0] B;
    reg Ci;

    wire [31:0] S;
    wire Co;

    Adder32 dut (
        .A(A),
        .B(B),
        .Ci(Ci),
        .S(S),
        .Co(Co)
    );

    task check_case;
        input [31:0] a_val;
        input [31:0] b_val;
        input c_in;
        reg [32:0] expected;
        begin
            A = a_val;
            B = b_val;
            Ci = c_in;
            #1;
            expected = a_val + b_val + c_in;
            if ({Co, S} !== expected) begin
                $display("FAIL: A=%0d B=%0d Ci=%0d -> S=%0d Co=%0b expected=%0d", a_val, b_val, c_in, S, Co, expected);
                $fatal(1);
            end else begin
                $display("PASS: A=%0d B=%0d Ci=%0d -> S=%0d Co=%0b", a_val, b_val, c_in, S, Co);
            end
        end
    endtask

    initial begin
        $dumpfile("4bitadd.vcd");
        $dumpvars(0, tb);

        $display("Starting 32-bit adder testbench");

        check_case(32'd0, 32'd0, 1'b0);
        check_case(32'd1, 32'd2, 1'b0);
        check_case(32'd4294967295, 32'd1, 1'b0);
        check_case(32'd4294967295, 32'd4294967295, 1'b0);
        check_case(32'd2147483647, 32'd1, 1'b0);
        check_case(32'd2147483648, 32'd2147483648, 1'b0);
        check_case(32'd305419896, 32'd2863311530, 1'b1);
        check_case(32'h12345678, 32'h9ABCDEF0, 1'b1);

        $display("All tests passed.");
        $finish;
    end

endmodule
