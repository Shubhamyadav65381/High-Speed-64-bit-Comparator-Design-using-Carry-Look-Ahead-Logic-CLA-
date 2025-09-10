`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.04.2025 12:20:35
// Design Name: 
// Module Name: comparator_test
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


module comparator_test;
    reg [63:0] A, B;
    reg Cin;
    wire is_lesser, is_greater, is_equal;

    comparator DUT(A, B, Cin, is_lesser, is_greater, is_equal);

    initial begin
    $dumpvars(0,comparator_test);
        $monitor($time, " A=%d, B=%d, greater=%b, lesser=%b, equal=%b", A, B, is_greater, is_lesser, is_equal);

           A = 64'b100; B = 64'b1000000000;  
        #5 A = 64'b110;  B = 64'b101;  
        #5 A = 64'b111;  B = 64'b111;  
        #5 $finish;
    end
endmodule
