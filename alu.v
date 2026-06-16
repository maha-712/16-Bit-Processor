`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:30:07 01/06/2026 
// Design Name: 
// Module Name:    alu 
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

module alu(
    input [4:0] alu_op,
    input [63:0] rs,
    input [63:0] rt_mux_out, // Input from your Mux (selects between RT reg or Sign-Ext Constant)
    input [5:0] shamt,       // Shift amount for R-type 
    input [6:0] i_mod_const, // Dedicated 7-bit constant for I-Modified 
    input [1:0] lane_id,     // Dedicated 2-bit lane select for I-Modified 
    output reg [63:0] alu_out,    // Result or calculated Address
    output reg [63:0] lo,
    output reg [63:0] hi,
    output reg zero          // Status flag for branching 
);

    reg [127:0] temp_mul;

    always @(*) begin
        // Default values to prevent latches
        alu_out = 64'b0;
        lo = 64'b0;
        hi = 64'b0;
        zero = (rs == rt_mux_out); 

        case(alu_op)
            // R-TYPE & STANDARD I-TYPE (Using rt_mux_out)
            5'b00000: alu_out[15:0] = rs[15:0] + rt_mux_out[15:0]; // add 
            5'b00101: alu_out[15:0] = rs[15:0] + rt_mux_out[15:0]; // addi 
            5'b00001: alu_out = rs << shamt;                       // sll 
            5'b00010: alu_out = rs >> shamt;                       // slr 
            5'b00011: alu_out = rs | rt_mux_out;                   // or 
            5'b00100: alu_out = rs & rt_mux_out;                   // and 
            5'b00110: alu_out[15:0] = rt_mux_out[15:0];            // li 
            
            // Memory Address Calculation (Standard I-type)
            5'b00111, 5'b01000: alu_out = rs + rt_mux_out;         // lw/sw address 

            // SIMD OPERATIONS (4 lanes x 16-bits) 
            5'b01111, 5'b10001: begin // vadd and vaddi 
                alu_out[15:0]  = rs[15:0]  + rt_mux_out[15:0];
                alu_out[31:16] = rs[31:16] + rt_mux_out[15:0]; 
                alu_out[47:32] = rs[47:32] + rt_mux_out[15:0];
                alu_out[63:48] = rs[63:48] + rt_mux_out[15:0];
            end

            5'b01101: begin // mul (LSB 16-bit) 
                temp_mul = rs[15:0] * rt_mux_out[15:0];
                lo = temp_mul[63:0];
                hi = temp_mul[127:64];
                alu_out = lo;
            end

				// I-MODIFIED (Lane Select) 
            5'b10011: begin // lw modified: lw Rd, constant(Rs), LaneID
                case(lane_id) 
                    2'b00: begin
                        alu_out[15:0]=rs[15:0]+{ 8'b00000000, i_mod_const}; 
                    end
                    2'b01: begin
                        alu_out[31:16]=rs[15:0]+{ 8'b00000000, i_mod_const}; 
                    end
                    2'b10: begin
                        alu_out[47:32]=rs[15:0]+{ 8'b00000000, i_mod_const};
                    end
                    2'b11: begin
                        alu_out[63:48]=rs[15:0]+{ 8'b00000000, i_mod_const};
                    end
						  default: begin
								alu_out = 64'b0; 
						  end
						  
                endcase
            end

            // J-TYPE
            5'b01001, 5'b01010, 5'b01011: alu_out = rs + rt_mux_out; 

            // Special Purpose Registers 
            5'b01100: alu_out = hi; // mfhi
            5'b01110: alu_out = lo; // mflo

            default: alu_out = 64'b0;
        endcase
    end
endmodule