`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/06/2025 12:05:01 AM
// Design Name: 
// Module Name: ALU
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


module alu (
    input  wire [31:0] a,
    input  wire [31:0] b,
    input  wire [3:0]  alu_op,
    output reg  [31:0] result,
    output wire        zero
);
    assign zero = (result == 32'b0);
    
    always @(*) begin
        case (alu_op)
            4'b0000: result = a + b;                    // ADD
            4'b0001: result = a - b;                    // SUB
            4'b0010: result = a << b[4:0];              // SLL
            4'b0011: result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;  // SLT
            4'b0100: result = (a < b) ? 32'd1 : 32'd0;  // SLTU
            4'b0101: result = a ^ b;                    // XOR
            4'b0110: result = a >> b[4:0];              // SRL
            4'b0111: result = $signed(a) >>> b[4:0];    // SRA
            4'b1000: result = a | b;                    // OR
            4'b1001: result = a & b;                    // AND
            default: result = 32'b0;
        endcase
    end
endmodule