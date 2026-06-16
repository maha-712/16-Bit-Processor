`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   05:23:06 01/06/2026
// Design Name:   reg_file
// Module Name:   D:/processor/tb_reg_file.v
// Project Name:  processor
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: reg_file
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module tb_reg_file;

	// Inputs
	reg clk;
	reg regwrite;
	reg [4:0] read_reg1;
	reg [4:0] read_reg2;
	reg [4:0] write_reg;
	reg [63:0] write_data;

	// Outputs
	wire [63:0] read_data1;
	wire [63:0] read_data2;

	// Instantiate the Unit Under Test (UUT)
	reg_file uut (
		.clk(clk), 
		.regwrite(regwrite), 
		.read_reg1(read_reg1), 
		.read_reg2(read_reg2), 
		.write_reg(write_reg), 
		.write_data(write_data), 
		.read_data1(read_data1), 
		.read_data2(read_data2)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		regwrite = 0;
		read_reg1 = 0;
		read_reg2 = 0;
		write_reg = 0;
		write_data = 0;

		// Wait 100 ns for global reset to finish
		#100;
		regwrite = 1;
		write_reg = 5;
		write_data = 123;
        
		// Add stimulus here
		#100;
		write_reg = 10;
		write_data = 67;
		
		#100;
		regwrite = 0;
		
		#100; 
		read_reg1 = 5;
		read_reg2 = 10;
		
		#100;
		regwrite = 1;
		write_reg = 0;
		write_data = 11;
		
		#100;
		regwrite = 0;
		read_reg1 = 0;
		

	end
   always #5 clk = ~clk;
endmodule

