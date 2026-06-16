`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   23:33:47 01/06/2026
// Design Name:   unified_PC
// Module Name:   D:/processor/tb_unified_PC.v
// Project Name:  processor
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: unified_PC
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module tb_unified_PC;

	// Inputs
	reg clk;
	reg reset;
	reg [7:0] pc_in;

	// Outputs
	wire [7:0] pc_out;

	// Instantiate the Unit Under Test (UUT)
	unified_PC uut (
		.clk(clk), 
		.reset(reset), 
		.pc_in(pc_in), 
		.pc_out(pc_out)
	);
	
	

	initial begin
		// Initialize Inputs
		clk = 0;
		reset = 0;
		pc_in = 0;

		// Wait 100 ns for global reset to finish
		#100;
      reset = 1;        
      pc_in = 8'd0; 
		// Add stimulus here
		#100;
		reset = 0;
		
      
		#100;

 		pc_in = 8'd5;
      #100;
      pc_in = 8'd10;


	end
	always #5 clk = ~clk;
endmodule




