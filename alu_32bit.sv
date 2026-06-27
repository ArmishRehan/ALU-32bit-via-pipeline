`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/27/2026 01:47:00 PM
// Design Name: 
// Module Name: ALU_32bit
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

module alu_32(
    input clk,
    input reset,

    input [31:0] a,
    input [31:0] b,
    input [2:0] sel, //select lines 3 bit

    output reg [31:0] result
);

reg [31:0] a_reg;
reg [31:0] b_reg;
reg [2:0] sel_reg;

always @(posedge clk)
begin
    if(reset)
    begin
        a_reg <= 0;
        b_reg <= 0;
        sel_reg <= 0;
        
    end
    else
    begin
        a_reg <= a;
        b_reg <= b;
        sel_reg <= sel;
    end
end


always @(posedge clk)
begin
    if(reset)
        result <= 0;
    else
    begin
        case(sel_reg)

            3'b000: result <= a_reg + b_reg;

            3'b001: result <= a_reg - b_reg;

            3'b010: result <= a_reg & b_reg;

            3'b011: result <= a_reg | b_reg;

            3'b100: result <= a_reg ^ b_reg;

            3'b101: result <= ~a_reg;

            3'b110: result <= a_reg << 1;

            3'b111: result <= a_reg >> 1;

            default: result <= 0;

        endcase
    end
end

endmodule