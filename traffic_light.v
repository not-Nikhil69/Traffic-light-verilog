`timescale 1ns/1ps
module traffic_light(
    input clk,
    input reset,
    input emergency,
    output reg NS_R, NS_Y, NS_G,
    output reg EW_R, EW_Y, EW_G
);

    // States
    typedef enum reg [2:0] {
        NS_GREEN = 3'b000,
        NS_YELLOW = 3'b001,
        EW_GREEN = 3'b010,
        EW_YELLOW = 3'b011
    } state_t;

    state_t state, next_state;
    integer count;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= NS_GREEN;
            count <= 0;
        end else if (emergency) begin
            // Emergency: NS stays green, EW stays red
            state <= NS_GREEN;
            count <= 0;
        end else begin
            state <= next_state;
            if (count < 20)
                count <= count + 1;
            else
                count <= 0;
        end
    end

    always @(*) begin
        // Default lights OFF
        NS_R = 0; NS_Y = 0; NS_G = 0;
        EW_R = 0; EW_Y = 0; EW_G = 0;

        case(state)
            NS_GREEN: begin
                NS_G = 1; EW_R = 1;
                next_state = (count == 20) ? NS_YELLOW : NS_GREEN;
            end
            NS_YELLOW: begin
                NS_Y = 1; EW_R = 1;
                next_state = (count == 20) ? EW_GREEN : NS_YELLOW;
            end
            EW_GREEN: begin
                EW_G = 1; NS_R = 1;
                next_state = (count == 20) ? EW_YELLOW : EW_GREEN;
            end
            EW_YELLOW: begin
                EW_Y = 1; NS_R = 1;
                next_state = (count == 20) ? NS_GREEN : EW_YELLOW;
            end
            default: next_state = NS_GREEN;
        endcase
    end

endmodule
