`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.10.2025 12:44:42
// Design Name: 
// Module Name: mac_testebench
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


module mac_testebench();
    logic clk;
    logic arst_n; 
    logic [15:0] random_data;  
    logic [15:0] acumulator;
    
    mac mac (.clk(clk),.arst_n(arst_n),.acumulator(acumulator),.random_data(random_data));
    
    initial begin
        clk = 1'b0;
    end
    
        always #5ns clk = ~clk; 
    
    initial begin
        arst_n = 1'b0;
        @(posedge clk);
        arst_n = 1'b1;
    
        
        repeat(10)begin 
        random_data= $urandom_range(0,10);
        @(posedge clk);
        end
        
    end
    
    
endmodule
