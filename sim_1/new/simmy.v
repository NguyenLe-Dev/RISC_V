`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/07/2025 05:13:39 PM
// Design Name: 
// Module Name: simmy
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


module simmy(

    );
    reg         clk;
    reg         rst_n;
    wire [31:0] pc_out;
    wire [31:0] instr_out;
    wire [31:0] rd_data_out;
    // =========================================================================
    // DUT Instantiation
    // =========================================================================
    riscv_cpu dut (
        .clk(clk),
        .rst_n(rst_n),
        .pc_out(pc_out),
        .instr_out(instr_out),
        .rd_data_out(rd_data_out)
    );

    // Clock generation: 10ns period (100MHz)
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        rst_n = 0;

        // Wait some time, then release reset
        #20;
        rst_n = 1;
        // Let it run for a while
        #500;

        // Stop simulation
        $finish;
    end

endmodule
