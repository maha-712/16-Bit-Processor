`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   04:12:56 01/07/2026
// Design Name:   alu
// Module Name:   D:/processor/tb_alu.v
// Project Name:  processor
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: alu
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module tb_alu;

	// Inputs
	reg [4:0] alu_op;
	reg [63:0] rs;
	reg [63:0] rt_mux_out;
	reg [5:0] shamt;
	reg [6:0] i_mod_const;
	reg [1:0] lane_id;

	// Outputs
	wire [63:0] alu_out;
	wire [63:0] lo;
	wire [63:0] hi;
	wire zero;

	// Instantiate the Unit Under Test (UUT)
	alu uut (
		.alu_op(alu_op), 
		.rs(rs), 
		.rt_mux_out(rt_mux_out), 
		.shamt(shamt), 
		.i_mod_const(i_mod_const), 
		.lane_id(lane_id), 
		.alu_out(alu_out), 
		.lo(lo), 
		.hi(hi), 
		.zero(zero)
	);

	initial begin
		// Initialize Inputs
		alu_op = 0;
		rs = 0;
		rt_mux_out = 0;
		shamt = 0;
		i_mod_const = 0;
		lane_id = 0;

		// Wait 100 ns for global reset to finish
		#10;
		// ADD
      alu_op = 5'b00000;
      rs = 10;
      rt_mux_out = 5;
      shamt = 0;
      i_mod_const = 0;
      lane_id = 0;
        
		// Add stimulus here
		#10;
		// SLL
      alu_op = 5'b00001;
      rs = 8;
      shamt = 2;
		
		#10;
       // AND
      alu_op = 5'b00100;
      rs = 12;
      rt_mux_out = 10;
	
		#10;

      // MUL
      alu_op = 5'b01101;
      rs = 6;
      rt_mux_out = 7;
		#10;

      // VADD
      alu_op = 5'b01111;
      rs = 64'h0001_0002_0003_0004;
		rt_mux_out = 5;

		#10;

      // I-MODIFIED LW (lane 2)
      alu_op = 5'b10011;
      rs = 16;
      i_mod_const = 4;
      lane_id = 2'b10;  
		
		

	end
      
endmodule

