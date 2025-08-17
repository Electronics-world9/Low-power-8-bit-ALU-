`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/29/2025 11:46:19 AM
// Design Name: 
// Module Name: alu_8bit_tb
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


module alu_8bit_tb();

    // Inputs
    reg clk;
    reg rst;
    reg [7:0] A;
    reg [7:0] B;
    reg [3:0] opcode;

    // Outputs
    wire [7:0] result;
    wire comp_flag;

    // Instantiate ALU
    alu_8bit uut (
        .clk(clk),
        .rst(rst),
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .comp_flag(comp_flag)
    );

    // Clock generation (100MHz)
    always #5 clk = ~clk;

    initial begin
        // Initialize waveform dump for Vivado
        $dumpfile("waveform.vcd");
        $dumpvars(0, alu_8bit);
        
        // Initialize inputs
        clk = 0;
        rst = 1;
        A = 0;
        B = 0;
        opcode = 0;

        // Reset sequence
        #20 rst = 0;

        // Test cases
        test_case(8'd10, 8'd5,  4'b0000); // ADD
        test_case(8'd10, 8'd5,  4'b0001); // SUB
        test_case(8'd3,  8'd4,  4'b0010); // MUL
        test_case(8'd20, 8'd5,  4'b0011); // DIV
        test_case(8'd0,  8'd0,  4'b0011); // DIV by zero
        test_case(8'd12, 8'd5,  4'b0100); // AND
        test_case(8'd12, 8'd5,  4'b0101); // OR
        test_case(8'd12, 8'd5,  4'b0110); // XOR
        test_case(8'd12, 8'd5,  4'b0111); // NOR
        test_case(8'd12, 8'd5,  4'b1000); // NAND
        test_case(8'd12, 8'd5,  4'b1001); // XNOR
        test_case(8'd8,  8'd0,  4'b1010); // SHL
        test_case(8'd8,  8'd0,  4'b1011); // SHR
        test_case(8'b10110011, 8'd0, 4'b1100); // ROL
        test_case(8'b10110011, 8'd0, 4'b1101); // ROR
        test_case(8'd15, 8'd5,  4'b1110); // CMP (A > B)
        test_case(8'd5,  8'd15, 4'b1110); // CMP (A < B)

        #50 $finish;
    end

    task test_case(input [7:0] tA, tB, input [3:0] tOp);
        begin
            @(negedge clk);
            A = tA;
            B = tB;
            opcode = tOp;
            #30; // Wait for 3 clock cycles
            $monitor("[%0t] OP: %4b | A=%0d B=%0d | RESULT=%0d | FLAG=%b",
                    $time, opcode, A, B, result, comp_flag);
        end
    endtask

endmodule
