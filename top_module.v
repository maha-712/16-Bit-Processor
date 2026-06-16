`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:20:19 01/06/2026 
// Design Name: 
// Module Name:    top_module 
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
module top_module(input clk, input reset);

//pc wires
wire [7:0] pc_in;
wire [7:0] pc_out;
//inst_decoder wires
wire[19:0] instruction;
wire [4:0] opcode;
wire [2:0] rs;
wire [2:0] rt;
wire [2:0] rd;
wire [5:0] shamt;
wire [8:0] imm;
wire [6:0] constadd;
wire [1:0] lane;
wire [12:0] address;
//cu wires
wire reg_dst;
wire jump;
wire branch;
wire memread;
wire memwrite;
wire memtoreg;
wire regwrite;
wire [4:0] alu_op;
wire alusrc;
//mux1 wires
wire [2:0] out_mux_regdst;
//reg files wires
wire [63:0] read_data1;
wire [63:0] read_data2;
wire [63:0] rd_data;  //dummy wire for write data
//signextend wires
wire [63:0] out_signext;
//mux2 wires
wire [63:0] out_alusrc;
//alu wires
wire [63:0] alu_out;
wire [63:0] lo;
wire [63:0] hi;
wire zero;
//data_mem wires
wire [15:0] read_data;
//mux3 wires
wire [63:0] read_data_ext; 
assign read_data_ext = {48'b0, read_data};




unified_PC PC(
	.clk(clk),
	.reset(reset),
	.pc_in(pc_in),
	.pc_out(pc_out)
);

assign pc_in = (jump)           ? (pc_out + address[7:0]) : 
               (branch && zero) ? (pc_out + imm[7:0])     : 
               pc_out;
					

ROM INST_ROM(
	.pc(pc_out),
	.out(instruction)
);

inst_decoder DECODER(
	.instr(instruction),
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

CU INST_CU(
	.cu_op(opcode),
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

mux mux_regdst(
	.a(rt),
	.b(rd),
	.op(reg_dst),
	.out(out_mux_regdst)
);

reg_file inst_reg(
	.clk(clk),
	.regwrite(regwrite),
	.read_reg1(rs),
	.read_reg2(rt),
	.write_reg(out_mux_regdst),
	.write_data(rd_data),
	.read_data1(read_data1),
	.read_data2(read_data2)
);

signextend inst_signext(
	.imm(imm),
	.out(out_signext)
);

mux64 mux_alusrc(
	.op(alusrc),
	.a(read_data2),
	.b(out_signext),
	.out(out_alusrc)
);

alu inst_alu(
	.alu_op(alu_op),
	.rs(read_data1),
	.rt_mux_out(out_alusrc),
	.shamt(shamt),
	.i_mod_const(constadd),
	.lane_id(lane),
	.alu_out(alu_out),
	.lo(lo),
	.hi(hi),
	.zero(zero)
);

data_mem inst_datamem(
	.clk(clk),
	.address(alu_out[7:0]),
	.write_data(read_data2[15:0]),
	.memwrite(memwrite),
	.memread(memread),
	.read_data(read_data)
);
mux64 mux_memtoreg(
	.op(memtoreg),
	.a(alu_out),
	.b(read_data_ext),
	.out(rd_data)
);


endmodule
