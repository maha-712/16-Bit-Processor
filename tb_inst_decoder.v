`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:54:57 01/06/2026
// Design Name:   inst_decoder
// Module Name:   D:/processor/tb_inst_decoder.v
// Project Name:  processor
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: inst_decoder
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module tb_inst_decoder;

	// Inputs
	reg [19:0] instr;

	// Outputs
	wire [4:0] opcode;
	wire [2:0] rs;
	wire [2:0] rt;
	wire [2:0] rd;
	wire [5:0] shamt;
	wire [8:0] imm;
	wire [6:0] constadd;
	wire [1:0] lane;
	wire [12:0] address;

	// Instantiate the Unit Under Test (UUT)
	inst_decoder uut (
		.instr(instr), 
		.opcode(opcode), 
		.rs(rs), 
		.rt(rt), 
		.rd(rd), 
		.shamt(shamt), 
		.imm(imm), 
		.constadd(constadd), 
		.lane(lane), 
		.address(address)
	);

	initial begin
		// Initialize Inputs
		instr = 0;

		// Wait 100 ns for global reset to finish
		#100;
      instr = 20'b00000_001_001_000_000010; 
		
		// Add stimulus here
      #100;
      instr = 20'b00100_001_000_011111111;
  

	end
      
endmodule

