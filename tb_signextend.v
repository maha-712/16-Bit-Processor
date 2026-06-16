`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   17:35:53 01/06/2026
// Design Name:   signextend
// Module Name:   D:/processor/tb_signextend.v
// Project Name:  processor
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: signextend
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module tb_signextend;

	// Inputs
	reg [8:0] imm;

	// Outputs
	wire [63:0] out;

	// Instantiate the Unit Under Test (UUT)
	signextend uut (
		.imm(imm), 
		.out(out)
	);

	initial begin
		// Initialize Inputs
		imm = 0;

		// Wait 100 ns for global reset to finish
		#100;
		imm = 9'b000110010;
        
		// Add stimulus here
		#100;
		imm = 9'b000110011;

	end
      
endmodule

