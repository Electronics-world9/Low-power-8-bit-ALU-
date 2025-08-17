`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/29/2025 11:37:43 AM
// Design Name: 
// Module Name: alu_8bit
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


module alu_8bit(
    input clk,
    input rst,
    input [7:0] A,
    input [7:0] B,
    input [3:0] opcode,
    output reg [7:0] result,
    output reg comp_flag
    );
    // Operation codes
    parameter ADD  = 4'b0000;
    parameter SUB  = 4'b0001;
    parameter MUL  = 4'b0010;
    parameter DIV  = 4'b0011;
    parameter AND  = 4'b0100;
    parameter OR   = 4'b0101;
    parameter XOR  = 4'b0110;
    parameter NOR  = 4'b0111;
    parameter NAND = 4'b1000;
    parameter XNOR = 4'b1001;
    parameter SHL  = 4'b1010;
    parameter SHR  = 4'b1011;
    parameter ROL  = 4'b1100;
    parameter ROR  = 4'b1101;
    parameter CMP  = 4'b1110;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result    <= 8'h00;
            comp_flag <= 1'b0;
        end else begin
            case (opcode)
                ADD:  result <= A + B;
                SUB:  result <= A - B;
                MUL:  result <= A * B;
                DIV:  result <= (B != 0) ? A / B : 8'hFF;
                AND:  result <= A & B;
                OR:   result <= A | B;
                XOR:  result <= A ^ B;
                NOR:  result <= ~(A | B);
                NAND: result <= ~(A & B);
                XNOR: result <= ~(A ^ B);
                SHL:  result <= A << 1;
                SHR:  result <= A >> 1;
                ROL:  result <= {A[6:0], A[7]};
                ROR:  result <= {A[0], A[7:1]};
                CMP:  begin
                    result    <= 8'h00;
                    comp_flag <= (A > B);
                end
                default: begin
                    result    <= 8'h00;
                    comp_flag <= 1'b0;
                end
            endcase
        end
    end
endmodule
