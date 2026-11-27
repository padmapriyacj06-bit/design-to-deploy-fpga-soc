`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 15:35:39
// Design Name: 
// Module Name: pipelined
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
// Same logic - retiming attribute lets Vivado
// move registers across combinatorial boundaries
(* retiming_forward = 1 *)
(* retiming_backward = 1 *)
module pipeline_retime (
input clk,
input [7:0] a, b, c, d, e,
output reg [9:0] result
);
reg [9:0] stage1_out;
always @(posedge clk)
stage1_out <= (a + b) + (c + d) + e;
always @(posedge clk)
result <= stage1_out + 10'd1;
endmodule
