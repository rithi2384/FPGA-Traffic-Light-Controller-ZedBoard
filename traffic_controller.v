`timescale 1ns / 1ps
`default_nettype none

module traffic_light(
    input wire clk,
    input wire reset,
    output reg [2:0] lights
);

    reg [28:0] count;
    reg [1:0] state;

    localparam RED = 2'b00;
    localparam YELLOW = 2'b01;
    localparam GREEN = 2'b10;

    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
            state <= RED;
        end
        else begin
            case (state)

                RED: begin
                    if (count == 29'd499999999) begin
                        count <= 0;
                        state <= YELLOW;
                    end
                    else count <= count + 1'b1;
                end

                YELLOW: begin
                    if (count == 29'd199999999) begin
                        count <= 0;
                        state <= GREEN;
                    end
                    else count <= count + 1'b1;
                end

                GREEN: begin
                    if (count == 29'd499999999) begin
                        count <= 0;
                        state <= RED;
                    end
                    else count <= count + 1'b1;
                end

                default: begin
                    count <= 0;
                    state <= RED;
                end

            endcase
        end
    end

    always @(*) begin
        case (state)
            RED: lights = 3'b001;
            YELLOW: lights = 3'b010;
            GREEN: lights = 3'b100;
            default: lights = 3'b001;
        endcase
    end

endmodule

`default_nettype wire
