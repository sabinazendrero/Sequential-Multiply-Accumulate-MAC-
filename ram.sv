`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.10.2025 16:23:43
// Design Name: 
// Module Name: ram
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ram(
    input logic clk,
    input logic wren,
    input logic [3:0] wraddr,
    input logic [15:0] wrdata,
    input logic rden,
    input logic [3:0] rdaddr,
    output logic [15:0] rddata
    );

    logic [15:0] mem [15]; // Array - memory
    logic cont;
    
    initial begin 
        mem [0] = 3;
        mem [1] = 5;
        mem [2] = 6;
        mem [3] = 8;
        mem [4] = 2;
        mem [5] = 1;
        mem [6] = 4;
        mem [7] = 0;
        mem [8] = 7;
        mem [9] = 10;
        end

    always_ff@(posedge clk) begin // Writing port
        if(wren)
            mem[wraddr] <= wrdata;
    end

//    always_ff@(posedge clk) begin // Writing port
//        rddata <= rden ? mem[rdaddr] : 64'd0;
//    end
    assign rddata = rden ? mem[rdaddr] : 64'd0; // Combinational read port

endmodule
