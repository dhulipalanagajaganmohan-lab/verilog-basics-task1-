// Code your design here

`timescale 1ns/1ps

module dob_sipo (
    input  wire clk,
    input  wire rst,
    input  wire din,
    output reg  detected
);

    reg [8:0] shift_reg;

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            shift_reg <= 9'b000000000;
            detected  <= 1'b0;
        end

        else begin

            // Shift incoming serial data
            shift_reg <= {shift_reg[7:0], din};

            // Compare latest 9 bits with DOB
            if ({shift_reg[7:0], din} == 9'b101011100)
                detected <= 1'b1;
            else
                detected <= 1'b0;

        end
    end

endmodule
