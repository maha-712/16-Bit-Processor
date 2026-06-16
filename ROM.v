`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:56:39 01/06/2026 
// Design Name: 
// Module Name:    ROM 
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
module ROM(
    input  [7:0]  pc,
    output [19:0] out
);

    // 256 x 20-bit Instruction ROM
    reg [19:0] ROM [0:255];

    integer i;

    initial begin
        // Initialize all locations to zero
        for (i = 0; i < 256; i = i + 1)
            ROM[i] = 20'b0;

        // Program instructions
        ROM[0]  = 20'b00000_001_010_100_000010;    //add
        ROM[1]  = 20'b01111_001_010_100_000000;    //vadd
        ROM[2]  = 20'b00001_001_010_100_100000;    //sll
        ROM[3]  = 20'b00010_001_010_100_000000;    //slr
        ROM[4]  = 20'b01101_001_010_100_000000;    //mul
        ROM[5]  = 20'b10000_001_010_100_000000;    //vmul
        ROM[6]  = 20'b01110_001_010_100_000000;    //mflo
        ROM[7]  = 20'b01100_001_010_100_000000;    //mfhi
        ROM[8]  = 20'b00011_001_010_100_000000;    //or
        ROM[9]  = 20'b00100_001_010_100_000000;    //and
        ROM[10] = 20'b00101_001_010_000001010;      //addi 
        ROM[11] = 20'b10001_001_010_000001010;      //vaddi
        ROM[12] = 20'b00110_001_010_000001010;      //li
        ROM[13] = 20'b10010_001_010_000001010;      //vli
        ROM[14] = 20'b00111_001_010_000001010;      //lw
        ROM[15] = 20'b01000_001_010_000001010;      //sw
        ROM[16] = 20'b10011_001_010_0000000_00;     //lw_modified
        ROM[17] = 20'b01001_0000000000000_00;       //j
        ROM[18] = 20'b01010_1111000000000_00;       //beqz
        ROM[19] = 20'b01011_0001111000000_00;       //beq
        ROM[20] = 20'b00000000000000000000;
        ROM[21] = 20'b00111000000001111000;
        ROM[22] = 20'b00000001110000011100;
        ROM[23] = 20'b00000000000000000000;
        ROM[24] = 20'b00000000111100000000;
        ROM[25] = 20'b00000111000110000000;
    end

    // Combinational read
    assign out = ROM[pc];


endmodule
