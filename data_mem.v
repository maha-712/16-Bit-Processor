`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    04:18:45 01/06/2026 
// Design Name: 
// Module Name:    data_mem 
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
module data_mem(input clk, 
input [7:0] address,
input [15:0] write_data,
input memwrite,
input memread,
output reg [15:0] read_data);

	reg [15:0] mem [255:0];

	integer i;
	initial begin
		for (i = 0; i < 256; i = i + 1)
			mem[i] = i;
	
	
   mem[0] = 16'b0000000000000000; 
   mem[1] = 16'b0000000000000001;
   mem[2] = 16'b0000000000000010;
	end
	
	always @(posedge clk)
	begin 
		if (memwrite)
			mem[address] <= write_data;
	end
	
	always @(*) 
	begin 
		if(memread)
			read_data = mem[address];
		else
			read_data = 16'b0;
	end

endmodule
