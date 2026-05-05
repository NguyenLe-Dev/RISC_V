`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/04/2025 09:53:53 PM
// Design Name: 
// Module Name: PC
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


module PC(
    input wire clk,
    input wire rst_n,
    input wire [31:0] imm,
    input wire take_branch,
    output reg [31:0] pc
    );
    wire [31:0] pc_plus_4 = pc + 32'd4;
    wire [31:0] pc_branch = pc + imm;
    wire [31:0] pc_next;
    assign pc_next = take_branch ? pc_branch : pc_plus_4;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            pc <= 32'h0;
        else
            pc <= pc_next;
    end
endmodule
