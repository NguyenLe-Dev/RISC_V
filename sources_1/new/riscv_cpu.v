`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/07/2025 03:00:26 PM
// Design Name: 
// Module Name: riscv_cpu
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
module riscv_cpu (
    input  wire        clk,
    input  wire        rst_n,
    output wire [31:0] pc_out,
    output wire [31:0] instr_out,
    output wire [31:0] rd_data_out
);

    // Program Counter
    wire  [31:0] pc;
    wire [31:0] pc_next;
    
    // Instruction Memory
    wire [31:0] instr;
    
    // Register File
    wire [4:0]  rs1_addr, rs2_addr, rd_addr;
    wire [31:0] rs1_data, rs2_data, rd_data;
    wire        reg_write;
    
    // ALU
    wire [31:0] alu_a, alu_b, alu_result;
    wire [3:0]  alu_op;
    wire        alu_zero;
    
    // Immediate Generator
    wire [31:0] imm;
    
    // Control Signals
    wire        branch, mem_read, mem_write, jump;
    wire        alu_src, pc_src;
    wire [1:0]  alu_op_ctrl, mem_to_reg;
    
    // Data Memory
    wire [31:0] mem_data;

    // Program Counter Logic
    PC prog_counter (.clk(clk), .rst_n(rst_n), .imm(imm), .take_branch((branch & alu_zero)|jump), .pc(pc));
    assign pc_out = pc;
    assign instr_out = instr;

    // Instruction Memory
    instr_mem imem (
        .addr(pc),
        .instr(instr)
    );

    // Instruction Decode
    wire [6:0] opcode = instr[6:0];
    wire [2:0] funct3 = instr[14:12];
    wire [6:0] funct7 = instr[31:25];
    
    assign rs1_addr = instr[19:15];
    assign rs2_addr = instr[24:20];
    assign rd_addr  = instr[11:7];

    // Control Unit
    control_unit ctrl (
        .opcode(opcode),
        .branch(branch),
        .mem_read(mem_read),
        .mem_to_reg(mem_to_reg),
        .alu_op(alu_op_ctrl),
        .mem_write(mem_write),
        .alu_src(alu_src),
        .reg_write(reg_write),
        .jump(jump)
    );

    // Register File
    reg_file regs (
        .clk(clk),
        .rst_n(rst_n),
        .rs1_addr(rs1_addr),
        .rs2_addr(rs2_addr),
        .rd_addr(rd_addr),
        .rd_data(rd_data),
        .reg_write(reg_write),
        .rs1_data(rs1_data),
        .rs2_data(rs2_data)
    );

    // Immediate Generator
    imm_gen immgen (
        .instr(instr),
        .imm(imm)
    );

    // ALU Control
    alu_control alu_ctrl (
        .alu_op(alu_op_ctrl),
        .funct3(funct3),
        .funct7(funct7),
        .alu_ctrl(alu_op)
    );

    // ALU
    assign alu_a = rs1_data;
    assign alu_b = alu_src ? imm : rs2_data;
    
    alu alu_unit (
        .a(alu_a),
        .b(alu_b),
        .alu_op(alu_op),
        .result(alu_result),
        .zero(alu_zero)
    );

    // Data Memory
    data_mem dmem (
        .clk(clk),
        .addr(alu_result),
        .write_data(rs2_data),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .read_data(mem_data)
    );

    // Writeback
    assign rd_data = (mem_to_reg == 2'b01) ? mem_data : (mem_to_reg == 2'b10) ? (pc + 4) : alu_result; 
    assign rd_data_out = rd_data;
endmodule
