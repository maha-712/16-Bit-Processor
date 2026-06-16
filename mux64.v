`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    07:17:35 01/07/2026 
// Design Name: 
// Module Name:    mux64 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module mux64(
input op,
input [63:0] a,
input [63:0] b,
output [63:0] out
    );
	 
	assign out = (op == 1'b1) ? b : a;


endmodule
