`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    05:12:17 01/06/2026 
// Design Name: 
// Module Name:    reg_file 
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
module reg_file( input clk, 
input regwrite, 
input [2:0] read_reg1, //rs
input [2:0] read_reg2, //rt
input [2:0] write_reg, //rd
input [63:0] write_data, 
output [63:0] read_data1, 
output [63:0] read_data2 );

	reg [63:0] registers [7:0];  
	
	integer i;

	initial begin
        for (i = 0; i < 8; i = i + 1) begin
            registers[i] = 64'b0;
        end

        
        registers[0] = 64'd23;    
        registers[1] = 64'd35;    
        registers[2] = 64'd5; 
				  
    end	
	
	

	always @(posedge clk) 
	begin 
		if (regwrite) 
		begin registers[write_reg] <= write_data; 
		end 
	end

assign read_data1 = registers[read_reg1]; 
assign read_data2 = registers[read_reg2];



endmodule
