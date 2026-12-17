
`timescale 1ns/1ps

module dob_fsm (
    input  wire clk,
    input  wire rst,
    input  wire din,
    output reg  detected
);

    // Target sequence: 101011100
    // October = 1010
    // Day 28  = 11100

    reg [3:0] state;

    localparam S0 = 4'd0; // No match
    localparam S1 = 4'd1; // 1
    localparam S2 = 4'd2; // 10
    localparam S3 = 4'd3; // 101
    localparam S4 = 4'd4; // 1010
    localparam S5 = 4'd5; // 10101
    localparam S6 = 4'd6; // 101011
    localparam S7 = 4'd7; // 1010111
    localparam S8 = 4'd8; // 10101110

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state    <= S0;
            detected <= 1'b0;
        end
        else begin
            detected <= 1'b0;

            case (state)

                S0: begin
                    if (din)
                        state <= S1;
                    else
                        state <= S0;
                end

                S1: begin
                    if (din)
                        state <= S1;
                    else
                        state <= S2;
                end

                S2: begin
                    if (din)
                        state <= S3;
                    else
                        state <= S0;
                end

                S3: begin
                    if (din)
                        state <= S1;
                    else
                        state <= S4;
                end

                S4: begin
                    if (din)
                        state <= S5;
                    else
                        state <= S0;
                end

                S5: begin
                    if (din)
                        state <= S6;
                    else
                        state <= S4;
                end

                S6: begin
                    if (din)
                        state <= S7;
                    else
                        state <= S2;
                end

                S7: begin
                    if (din)
                        state <= S1;
                    else
                        state <= S8;
                end

                S8: begin
                    if (din) begin
                        state <= S3;
                    end
                    else begin
                        detected <= 1'b1;
                        state <= S0;
                    end
                end

                default: state <= S0;

            endcase
        end
    end

endmodule
