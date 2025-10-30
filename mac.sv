`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Laura Sabina Bañuelos Zendrero
// 
// Create Date: 30.10.2025 11:05:04
// Design Name: 
// Module Name: mac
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


module mac(
    input logic clk,
    input logic arst_n,
    input logic [15:0] random_data,   
    output logic [15:0] acumulator
    );
    
    // READ RAM ----------------------
    logic rden;
    logic [3:0] count;
    logic [15:0] data;
    
    // WRITE RAM ---------------------
    logic wren;
    logic [3:0] wraddr;
    logic [15:0] wrdata;
    
    //STATE RESGISTERS----------------
    logic [15:0] A;
    logic [15:0] B;
    logic [2:0] state;
        
    // STATES--------------------------
    localparam S0_extractA = 3'b000;
    localparam S1_extractB = 3'b001;
    localparam S3_add_save = 3'b010;
    localparam S4_write = 3'b011;
    localparam S5_done = 3'b100;
    localparam S6_write_mem = 3'b101;
    
    ram ram(.rdaddr(count),.clk(clk),.rddata(data),.rden(rden),.wren(wren),.wraddr(wraddr),.wrdata(wrdata));
    
    
    always@(posedge clk, negedge arst_n) begin
        if(!arst_n) begin
            count <= 0; acumulator <= 16'b0; state <= S6_write_mem; A <= 16'b0; B <= 16'b0; 
            rden <= 1'b1; wren <= 1'b0;
        end else begin 
            
            case (state)
                
                S0_extractA: begin
                    wren <= 1'b0;
                    rden <= 1'b1;
                    A <= data; 
                    count <= count + 1;
                    state <= S1_extractB;
                end
                
                S1_extractB: begin
                    B <= data; 
                    count <= count + 1;
                    state <= S3_add_save;
                end
                
                S3_add_save: begin
                    acumulator <= (A*B) + acumulator;
                    state <= count == 10 ? S4_write : S0_extractA;
                end
                
                S4_write: begin
                    rden <= 1'b1;
                    wren <= 1'b1;
                    wraddr <= count;
                    wrdata <= acumulator;
                    state <= S5_done;
                end
                
                S5_done: begin
                    wren <= 1'b0;
                    state <= S5_done;
                end
                
                S6_write_mem: begin
                    rden <= 1'b1;
                    wren <= 1'b1;
                    wraddr <= count;
                    wrdata <= random_data;
                    count <= count == 10 ? 0 : count +1;
                    state <= count == 10 ? S0_extractA : S6_write_mem;
                    
                end
                
                
            endcase
        end
    
   end     
endmodule
