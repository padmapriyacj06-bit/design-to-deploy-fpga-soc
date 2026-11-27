`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 15:24:46
// Design Name: 
// Module Name: unsynthesised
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

// Unbalanced 3-stage adder chain.
// Stage 1: long combinatorial path (4 additions)
// Stage 2: register here - too late, critical path
// Stage 3: short output path
module pipeline_noretime (
input clk,
input [7:0] a, b, c, d, e,
output reg [9:0] result
);
reg [9:0] stage1_out;
// Stage 1: four sequential additions - long path
always @(posedge clk)
stage1_out <= (a + b) + (c + d) + e; // 4 adds before register
// Stage 2: register, then trivial logic
always @(posedge clk)
result <= stage1_out + 10'd1; // only 1 add here
endmodule