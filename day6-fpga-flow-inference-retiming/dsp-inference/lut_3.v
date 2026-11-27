`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 15:07:24
// Design Name: 
// Module Name: lut_3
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
// 16x16 pipelined MAC - forced onto LUTs for comparison
// accumulate: acc = acc + (a x b)
module mac_lut (
input clk, rst,
input signed [15:0] a, b,
input valid_in,
output reg signed [47:0] acc,
output reg valid_out
);
// * Force LUT-based arithmetic - no DSP slices
(* use_dsp = "no" *)
reg signed [31:0] product;
always @(posedge clk) begin
if (rst) begin
product <= 32'd0;
acc <= 48'd0;
valid_out <= 1'b0;
end else begin
product <= a * b; // stage 1
acc <= acc + product; // stage 2
valid_out <= valid_in;
end
end
endmodule