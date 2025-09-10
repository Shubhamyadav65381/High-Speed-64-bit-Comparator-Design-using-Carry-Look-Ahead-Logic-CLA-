`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.04.2025 12:16:35
// Design Name: 
// Module Name: carry_look_ahead
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module carry_look_ahead (
    input  [63:0] A, B,
    input         Cin,
    output [63:0] Sum,
    output        Cout
);
    wire [63:0] p, g;
    reg  [64:0] carry;

    assign p = A ^ B;  // Propagation
    assign g = A & B;  // Generation

    integer i, j, k;
    reg temp_product;
    reg temp_sum;

    always @(*) begin
        carry[0] = Cin;

        for (i = 0; i < 64; i = i + 1) begin
            // Part 1: sum over g[k] * product of p[j] from k+1 to i
            temp_sum = 0;
            for (k = 0; k < i; k = k + 1) begin
                temp_product = 1;
                for (j = k + 1; j <= i; j = j + 1) begin
                    temp_product = temp_product & p[j];
                end
                temp_sum = temp_sum | (g[k] & temp_product);
            end

            // Part 2: c0 * product of p[0] to p[i]
            temp_product = 1;
            for (j = 0; j <= i; j = j + 1) begin
                temp_product = temp_product & p[j];
            end

            // Final carry computation
            carry[i + 1] = g[i] | temp_sum | (carry[0] & temp_product);
        end
    end

    assign Sum = p ^ carry[63:0];
    assign Cout = carry[64];

endmodule
