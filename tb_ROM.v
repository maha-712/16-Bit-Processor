`timescale 1ns / 1ps

module tb_ROM;

    // Inputs
    reg [7:0] pc;

    // Outputs
    wire [19:0] out;

    // Instantiate the ROM
    ROM uut (
        .pc(pc),
        .out(out)
    );

    initial begin
        // Initialize
        pc = 0;


        // Step through first few instructions
        #10 pc = 1;
        #10 pc = 2;
        #10 pc = 3;
        #10 pc = 4;
        #10 pc = 5;
        #10 pc = 6;
        #10 pc = 7;
        #10 pc = 8;
        #10 pc = 9;
        #10 pc = 10;
        #10 pc = 11;
        #10 pc = 12;
        #10 pc = 13;
        #10 pc = 14;
        #10 pc = 15;

        // Jumping to a random location 
        #10 pc = 25;
        #10 pc = 100;

        
       
    end
	 
endmodule
