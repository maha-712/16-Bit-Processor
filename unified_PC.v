`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:01:16 01/05/2026 
// Design Name: 
// Module Name:    unified_PC 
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
module unified_PC(
input clk,
input reset,
input [7:0] pc_in,
output reg [7:0] pc_out);
always @(posedge clk or posedge reset)
begin 
	if (reset)
		pc_out <= 8'd0;
	else
		pc_out <= pc_in +1 ;
end

endmodule

