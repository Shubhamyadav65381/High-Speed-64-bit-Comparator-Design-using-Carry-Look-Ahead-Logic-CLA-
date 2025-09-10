`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.04.2025 12:18:45
// Design Name: 
// Module Name: comparator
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

module comparator(A, B, Cin, is_lesser, is_greater, is_equal);
    input [63:0] A, B;
    input Cin;
    output reg is_lesser, is_greater, is_equal;
    wire [63:0]B_inverted;
    wire [63:0] Sum;
    wire Cout;
    assign B_inverted = ~B+1;
    carry_look_ahead G1(A[63:0], B_inverted[63:0], 1'b0, Sum[63:0], Cout);

    always @(*)
    begin
        is_lesser = 0;
        is_greater = 0;
        is_equal = 0;

        if (Sum == 64'b0)
            is_equal = 1;
        else if (Cout == 1'b0)  // Negative result means A < B
            is_lesser = 1;
        else
            is_greater = 1;
    end

endmodule
