`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   01:52:00 01/06/2026
// Design Name:   CU
// Module Name:   D:/processor/tb_CU.v
// Project Name:  processor
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: CU
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module tb_CU;

	// Inputs
	reg clk;
	reg [4:0] cu_op;

	// Outputs
	wire reg_dst;
	wire jump;
	wire branch;
	wire memread;
	wire memwrite;
	wire memtoreg;
	wire regwrite;
	wire [4:0] alu_op;
	wire alusrc;

	// Instantiate the Unit Under Test (UUT)
	CU uut ( 
		.cu_op(cu_op), 
		.reg_dst(reg_dst), 
		.jump(jump), 
		.branch(branch), 
		.memread(memread), 
		.memwrite(memwrite), 
		.memtoreg(memtoreg), 
		.regwrite(regwrite), 
		.alu_op(alu_op), 
		.alusrc(alusrc)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		cu_op = 5'b00000;

		// Wait 100 ns for global reset to finish
		#100;
		cu_op = 5'b00000; //add
        
		// Add stimulus here
		//r-type
      #10 cu_op = 5'b01111; // vadd
      #10 cu_op = 5'b00001; // sll
      #10 cu_op = 5'b00010; // slr
      #10 cu_op = 5'b01101; // mul
      #10 cu_op = 5'b10000; // vmul
      #10 cu_op = 5'b01110; // mflo
      #10 cu_op = 5'b01100; // mfhi
      #10 cu_op = 5'b00011; // or
      #10 cu_op = 5'b00100; // and
		
		// Test I-Type Instructions
      #10 cu_op = 5'b00101; // addi
      #10 cu_op = 5'b10001; // vaddi
      #10 cu_op = 5'b00110; // li
      #10 cu_op = 5'b10010; // vli
      #10 cu_op = 5'b00111; // lw
      #10 cu_op = 5'b10011; // lw modified
      #10 cu_op = 5'b01000; // sw
		
		// Test J-Type Instructions
      #10 cu_op = 5'b01001; // J
      #10 cu_op = 5'b01010; // beqz
      #10 cu_op = 5'b01011; // beq
		
		//invalid opcode
		#10 cu_op = 5'b11111;
		
		
	end
   //always #5 clk = ~clk;
endmodule

