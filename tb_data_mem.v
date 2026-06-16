`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   04:36:52 01/06/2026
// Design Name:   data_mem
// Module Name:   D:/processor/tb_data_mem.v
// Project Name:  processor
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: data_mem
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module tb_data_mem;

	// Inputs
	reg clk;
	reg [31:0] address;
	reg [63:0] write_data;
	reg memwrite;
	reg memread;

	// Outputs
	wire [63:0] read_data;

	// Instantiate the Unit Under Test (UUT)
	data_mem uut (
		.clk(clk), 
		.address(address), 
		.write_data(write_data), 
		.memwrite(memwrite), 
		.memread(memread), 
		.read_data(read_data)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		address = 0;
		write_data = 0;
		memwrite = 0;
		memread = 0;

		// Wait 100 ns for global reset to finish
		#100;
		address = 0;
		write_data = 0;
		memwrite = 0;
		memread = 0;
        
		// Add stimulus here
		#100;
		address = 0;
		write_data = 64'd100;
		memwrite = 1;
		memread = 0;
		
		#100;
		address = 0;
		write_data = 0;
		memwrite = 0;
		memread = 1;
		
		#100;
		address = 8;
		write_data = 64'd200;
		memwrite = 1;
		memread = 0;
		
		#100;
		address = 0;
		write_data = 0;
		memwrite = 0;
		memread = 1;

	end
   always #5 clk = ~clk;
endmodule

