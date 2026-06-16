`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    06:01:30 01/06/2026 
// Design Name: 
// Module Name:    inst_decoder 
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
module inst_decoder( input [19:0] instr,
output [4:0] opcode,
output [2:0] rs,
output [2:0] rt,
output [2:0] rd,         
output [5:0] shamt,
output [8:0] imm,
output [6:0] constadd,
output [1:0] lane,
output [12:0] address);

assign opcode = instr[19:15];   //same for all
assign rd = instr[14:12];       //     "
assign rs = instr[11:9];        //     "
assign rt = instr[8:6];         //     "
assign shamt = instr[5:0];      //r shamt
assign imm = instr[8:0];        //i constant/address
assign constadd = instr[8:2];   //i modified constadd
assign lane = instr[1:0];       //i modified Lane
assign address = instr[14:2];   //j address



endmodule
