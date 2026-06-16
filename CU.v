`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:43:42 01/05/2026 
// Design Name: 
// Module Name:    CU 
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
module CU(
input [4:0] cu_op,
output reg reg_dst,
output reg jump,
output reg branch,
output reg memread,
output reg memwrite,
output reg memtoreg,
output reg regwrite,
output reg [4:0] alu_op,
output reg alusrc);

always @(*)
begin 
	reg_dst = 0; jump = 0; branch = 0; memread = 0;
	memwrite = 0; memtoreg = 0; regwrite = 0; alusrc = 0;
	alu_op = 5'b00000;
	case (cu_op)
		5'b00000: begin    //add
			reg_dst = 1;
			regwrite = 1; 
			alu_op = 5'b00000;
		end 
		5'b01111: begin    //vadd
			reg_dst = 1;
			regwrite = 1;
			alu_op = 5'b01111;
		end
		
		5'b00001: begin    //sll
			reg_dst = 1;
			regwrite = 1;
			alu_op = 5'b00001;
		end
		
		5'b00010: begin    //slr
		   reg_dst = 1;
			regwrite = 1;
			alu_op = 5'b00010;
		end
		
		5'b01101: begin    //mul
			alu_op = 5'b01101;
		end
		
		5'b10000: begin    //vmul
			reg_dst = 1;
			regwrite = 1;
			alu_op = 5'b10000;
		end
		
		5'b01110: begin    //mflo
			reg_dst = 1;
			regwrite = 1;
			alu_op = 5'b01110;
		end
		
		5'b01100: begin    //mfhi
			reg_dst = 1;
			regwrite = 1;
			alu_op = 5'b01100;
		end
		
		5'b00011: begin    //or
			reg_dst = 1;
			regwrite = 1;
			alu_op = 5'b00011;
		end
		
		5'b00100: begin    //and
			reg_dst = 1;
			regwrite = 1;
			alu_op = 5'b00100;
		end
		
		5'b00101: begin    //addi
		   regwrite = 1;
			alusrc = 1;
			alu_op = 5'b00101;			
		end
		
		5'b10001: begin    //vaddi
		   regwrite = 1;
			alusrc = 1;
			alu_op = 5'b10001;
		end
		
		5'b00110: begin    //li
		   regwrite = 1;
			alusrc = 1;
			alu_op = 5'b00110;
		end
		
		5'b10010: begin    //vli
		   regwrite = 1;
			alusrc = 1;
			alu_op = 5'b10010;
		end
		
		5'b00111: begin    //lw
		   regwrite = 1;
			memtoreg = 1;
			memread = 1;
			alusrc = 1;
			alu_op = 5'b00111;
		end
		
		5'b10011: begin     //lw modified
		   regwrite = 1;
			memtoreg = 1;
			memread = 1;
			alusrc = 1;
			alu_op = 5'b10011;
		end
		
		5'b01000: begin    //sw
		   memwrite = 1;
			alusrc = 1;
			alu_op = 5'b01000;
		end
		
		5'b01001: begin    //J
			jump = 1;
			alu_op = 5'b01001;
		end
		
		5'b01010: begin    //beqz
			branch = 1;
			alu_op = 5'b01010;
		end
		
		5'b01011: begin    //beq
			branch = 1;
			alu_op = 5'b01011;
		end
		
		
	endcase

end
endmodule
