`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 14:19:57
// Design Name: 
// Module Name: ram_2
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


// 256 x 8-bit synchronous single-port RAM
// Attribute forces mapping onto physical BRAM tile
module ram_bram (
input clk,
input we,
input [7:0] addr,
input [7:0] din,
output reg [7:0] dout
);
// * Synthesis attribute - tells Vivado: use BRAM
// Valid values: "block" | "distributed" | "ultra" | "auto"
(* ram_style = "block" *)
reg [7:0] mem [0:255];
always @(posedge clk) begin
if (we)
mem[addr] <= din;
dout <= mem[addr];
end
endmodule
