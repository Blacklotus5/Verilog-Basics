`timescale 1ns/1ps

module Traffic_tb;
	reg clk;
	reg reset;
	reg T1, T2, T3, T4;

	wire [2:0] L1, L2, L3, L4;

	localparam RED = 3'b100;
	localparam ORANGE = 3'b010;
	localparam GREEN = 3'b001;

	Traffic dut (
		.clk(clk),
		.reset(reset),
		.T1(T1),
		.T2(T2),
		.T3(T3),
		.T4(T4),
		.L1(L1),
		.L2(L2),
		.L3(L3),
		.L4(L4)
	);

	always #5 clk = ~clk;

	task check_lights;
		input [2:0] expected_L1;
		input [2:0] expected_L2;
		input [2:0] expected_L3;
		input [2:0] expected_L4;
		begin
			#1;
			if ({L1, L2, L3, L4} !==
				{expected_L1, expected_L2, expected_L3, expected_L4}) begin
				$display("FAIL at %0t: L1=%b L2=%b L3=%b L4=%b",
						 $time, L1, L2, L3, L4);
				$display("Expected: L1=%b L2=%b L3=%b L4=%b",
						 expected_L1, expected_L2, expected_L3, expected_L4);
				$fatal(1);
			end
		end
	endtask

	task wait_cycles;
		input integer count;
		integer cycle;
		begin
			for (cycle = 0; cycle < count; cycle = cycle + 1) begin
				@(posedge clk);
				#1;
			end
		end
	endtask

	initial begin
		$dumpfile("Traffic.vcd");
		$dumpvars(0, Traffic_tb);

		clk = 0;
		reset = 1;
		T1 = 1;
		T2 = 1;
		T3 = 1;
		T4 = 1;

		#1;
		check_lights(GREEN, RED, RED, RED);
		@(negedge clk);
		reset = 0;

		// Road 1: 55 seconds green, then 5 seconds orange.
		wait_cycles(55);
		check_lights(GREEN, RED, RED, RED);
		wait_cycles(1);
		check_lights(ORANGE, RED, RED, RED);
		wait_cycles(5);
		check_lights(ORANGE, RED, RED, RED);
		wait_cycles(1);

		// Road 2.
		check_lights(RED, GREEN, RED, RED);
		wait_cycles(55);
		check_lights(RED, GREEN, RED, RED);
		wait_cycles(1);
		check_lights(RED, ORANGE, RED, RED);
		wait_cycles(5);
		check_lights(RED, ORANGE, RED, RED);
		wait_cycles(1);

		// Road 3.
		check_lights(RED, RED, GREEN, RED);
		wait_cycles(55);
		check_lights(RED, RED, GREEN, RED);
		wait_cycles(1);
		check_lights(RED, RED, ORANGE, RED);
		wait_cycles(5);
		check_lights(RED, RED, ORANGE, RED);
		wait_cycles(1);

		// Road 4.
		check_lights(RED, RED, RED, GREEN);
		wait_cycles(55);
		check_lights(RED, RED, RED, GREEN);
		wait_cycles(1);
		check_lights(RED, RED, RED, ORANGE);
		wait_cycles(5);
		check_lights(RED, RED, RED, ORANGE);
		wait_cycles(1);
		check_lights(GREEN, RED, RED, RED);

		$display("All traffic-light tests passed.");
		$finish;
	end
endmodule
