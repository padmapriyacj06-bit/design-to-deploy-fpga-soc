`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 15:13:30
// Design Name: 
// Module Name: dsp_1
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


// Same MAC - now mapped to DSP48E1 slices
module mac_dsp (
input clk, rst,
input signed [15:0] a, b,
input valid_in,
output reg signed [47:0] acc,
output reg valid_out
);
// * Map multiply + accumulate onto DSP48E1 hard block
(* use_dsp = "yes" *)
reg signed [31:0] product;
always @(posedge clk) begin
if (rst) begin
product <= 32'd0;
acc <= 48'd0;
valid_out <= 1'b0;
end else begin
product <= a * b;
acc <= acc + product;
valid_out <= valid_in;
end
end
endmodule
