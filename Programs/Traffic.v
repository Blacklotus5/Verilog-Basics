module Traffic (
    input clk,
    input reset,
    input T1, T2, T3, T4, //sensors for status of the Traffic 1=Waiting, 0=No Waiting
    output reg [2:0] L1,
    output reg [2:0] L2,
    output reg [2:0] L3,
    output reg [2:0] L4

);

    // Encoding light parameters
    parameter RED = 3'b100; // Light States
    parameter ORANGE = 3'b010;
    parameter GREEN = 3'b001;

    // State parameters
    parameter S0 = 3'b000, S1 = 3'b001,
              S2 = 3'b010, S3 = 3'b011,
              S4 = 3'b100, S5 = 3'b101,
              S6 = 3'b110, S7 = 3'b111;

    reg [2:0] current_state, next_state;
    reg [5:0] timer; // 6-bit timer to count up to 55 Secs

    // Check if any other roads have cars waiting
    wire wait_R1 = T2 | T3 | T4;
    wire wait_R2 = T1 | T3 | T4;
    wire wait_R3 = T1 | T2 | T4;
    wire wait_R4 = T1 | T2 | T3;

    // Timer and state memory logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= S0;
            timer <= 0;
        end else begin
            if (current_state != next_state) begin
                timer <= 0; // Reset timer
                current_state <= next_state;
            end else begin
                timer <= timer +1; // increment timer
            end
        end
    end

    // next state logic
    always @(*) begin
        next_state = current_state; // default to hold state
        case (current_state)
        S0: if (timer >= 55 && wait_R1) next_state = S1;
        S1: if (timer >= 5) next_state = S2;
        S2: if (timer >= 55 && wait_R2) next_state = S3;
        S3: if (timer >= 5) next_state = S4;
        S4: if (timer >= 55 && wait_R3) next_state = S5;
        S5: if (timer >= 5) next_state = S6;
        S6: if (timer >= 55 && wait_R4) next_state = S7;
        S7: if (timer >= 5) next_state = S0;
        endcase
    end

    // output logic for lights
    always @(*) begin
        L1 = RED; L2 = RED; L3 = RED; L4 = RED; // default all red
        
        case (current_state)
            S0: L1 = GREEN; // Road 1 green
            S1: L1 = ORANGE; // Road 1 orange
            S2: L2 = GREEN; // Road 2 green
            S3: L2 = ORANGE; // Road 2 orange
            S4: L3 = GREEN; // Road 3 green
            S5: L3 = ORANGE; // Road 3 orange
            S6: L4 = GREEN; // Road 4 green
            S7: L4 = ORANGE; // Road 4 orange
        endcase
    end

endmodule







    