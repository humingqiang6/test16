// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

// Define states for the traffic light controller
parameter NS_GREEN = 3'b000,
          NS_YELLOW = 3'b001,
          EW_RED_WAIT = 3'b010,
          EW_GREEN = 3'b011,
          EW_YELLOW = 3'b100,
          NS_RED_WAIT = 3'b101;

reg [2:0] current_state, next_state;

// Counter for timing delays
reg [23:0] counter;
parameter NS_GREEN_TIME = 25000000,  // 5 seconds at 50MHz clock
          YELLOW_TIME = 5000000,     // 1 second at 50MHz clock
          ALL_RED_TIME = 1000000;    // 0.2 seconds at 50MHz clock

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= NS_GREEN;
        counter <= 0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 0;
        end else begin
            counter <= counter + 1;
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        NS_GREEN: begin
            if (counter >= NS_GREEN_TIME)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
        end
        NS_YELLOW: begin
            if (counter >= YELLOW_TIME)
                next_state = EW_RED_WAIT;
            else
                next_state = NS_YELLOW;
        end
        EW_RED_WAIT: begin
            if (counter >= ALL_RED_TIME)
                next_state = EW_GREEN;
            else
                next_state = EW_RED_WAIT;
        end
        EW_GREEN: begin
            if (counter >= NS_GREEN_TIME)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
        end
        EW_YELLOW: begin
            if (counter >= YELLOW_TIME)
                next_state = NS_RED_WAIT;
            else
                next_state = EW_YELLOW;
        end
        NS_RED_WAIT: begin
            if (counter >= ALL_RED_TIME)
                next_state = NS_GREEN;
            else
                next_state = NS_RED_WAIT;
        end
        default: next_state = NS_GREEN;
    endcase
end

// Output logic - set light values based on current state
always @(*) begin
    case (current_state)
        NS_GREEN: begin
            ns_light = 3'b001;  // Green
            ew_light = 3'b100;  // Red
        end
        NS_YELLOW: begin
            ns_light = 3'b010;  // Yellow
            ew_light = 3'b100;  // Red
        end
        EW_RED_WAIT: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b100;  // Red
        end
        EW_GREEN: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b001;  // Green
        end
        EW_YELLOW: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b010;  // Yellow
        end
        NS_RED_WAIT: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b100;  // Red
        end
        default: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b100;  // Red
        end
    endcase
end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    initial begin
        clk = 0;
        reset = 1;
        #100;
        reset = 0;
    end
    
    always #10 clk = ~clk;  // 50MHz clock (assuming 10ns period)
    
    initial begin
        $monitor("Time: %0t | NS_Light: %b | EW_Light: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 (uut.current_state == uut.NS_GREEN) ? "NS_GREEN" :
                 (uut.current_state == uut.NS_YELLOW) ? "NS_YELLOW" :
                 (uut.current_state == uut.EW_RED_WAIT) ? "EW_RED_WAIT" :
                 (uut.current_state == uut.EW_GREEN) ? "EW_GREEN" :
                 (uut.current_state == uut.EW_YELLOW) ? "EW_YELLOW" :
                 "NS_RED_WAIT");
        
        #100000000;  // Run simulation for 100 million time units
        $finish;
    end
endmodule