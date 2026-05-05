`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/06/2025 11:29:52 PM
// Design Name: 
// Module Name: control_unit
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
module control_unit (
    input  wire [6:0] opcode,
    output reg        branch,
    output reg        mem_read,
    output reg  [1:0] mem_to_reg,
    output reg  [1:0] alu_op,
    output reg        mem_write,
    output reg        alu_src,
    output reg        reg_write,
    output reg        jump
);
    always @(*) begin
        case (opcode)
            7'b0110011: begin  // R-type
                branch     = 1'b0;
                mem_read   = 1'b0;
                mem_to_reg = 2'b0;
                alu_op     = 2'b10;
                mem_write  = 1'b0;
                alu_src    = 1'b0;
                reg_write  = 1'b1;
                jump       = 1'b0;
            end
            7'b0010011: begin  // I-type ALU
                branch     = 1'b0;
                mem_read   = 1'b0;
                mem_to_reg = 2'b0;
                alu_op     = 2'b10;
                mem_write  = 1'b0;
                alu_src    = 1'b1;
                reg_write  = 1'b1;
                jump       = 1'b0;
            end
            7'b0000011: begin  // Load
                branch     = 1'b0;
                mem_read   = 1'b1;
                mem_to_reg = 2'b01;
                alu_op     = 2'b00;
                mem_write  = 1'b0;
                alu_src    = 1'b1;
                reg_write  = 1'b1;
                jump       = 1'b0;
            end
            7'b0100011: begin  // Store
                branch     = 1'b0;
                mem_read   = 1'b0;
                mem_to_reg = 2'b0;
                alu_op     = 2'b00;
                mem_write  = 1'b1;
                alu_src    = 1'b1;
                reg_write  = 1'b0;
                jump       = 1'b0;
            end
            7'b1100011: begin  // Branch
                branch     = 1'b1;
                mem_read   = 1'b0;
                mem_to_reg = 2'b0;
                alu_op     = 2'b01;
                mem_write  = 1'b0;
                alu_src    = 1'b0;
                reg_write  = 1'b0;
                jump       = 1'b0;
            end
            7'b0110111: begin  // U-type (LUI)
                branch     = 1'b0;
                mem_read   = 1'b0;
                mem_to_reg = 2'b0;
                alu_op     = 2'b11; // Custom op: pass immediate to output
                mem_write  = 1'b0;
                alu_src    = 1'b1;
                reg_write  = 1'b1;
                jump       = 1'b0;
            end
            7'b0010111: begin  // U-type (AUIPC)
                branch     = 1'b0;
                mem_read   = 1'b0;
                mem_to_reg = 2'b0;
                alu_op     = 2'b00; // ALU adds PC + Immediate
                mem_write  = 1'b0;
                alu_src    = 1'b1;  // Note: Your datapath needs a MUX to feed PC into ALU_A
                reg_write  = 1'b1;
                jump       = 1'b0;
            end
            7'b1101111: begin  // J-type (JAL)
                jump       = 1'b1;
                branch     = 1'b0;
                mem_read   = 1'b0;
                mem_to_reg = 2'b10;  // PC+4
                alu_op     = 2'b00;
                mem_write  = 1'b0;
                alu_src    = 1'b0;
                reg_write  = 1'b1;
            end
            default: begin
                branch     = 1'b0;
                mem_read   = 1'b0;
                mem_to_reg = 2'b0;
                alu_op     = 2'b00;
                mem_write  = 1'b0;
                alu_src    = 1'b0;
                reg_write  = 1'b0;
                jump       = 1'b0;
            end
        endcase
    end
endmodule
