`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.06.2025 22:13:51
// Design Name: 
// Module Name: fir_filter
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
module fir_filter (input clk);
     wire signed [7:0] x_in;
     wire rst;
     reg signed [15:0] y_out;
    parameter signed [7:0] h0 = 8'sd1;  //h = [1, 2, 3])
    parameter signed [7:0] h1 = 8'sd2;
    parameter signed [7:0] h2 = 8'sd3;
    reg signed [7:0] x1, x2;  // Delay registers
     always @(posedge clk or posedge rst) begin
        if (rst) begin
            x1 <= 0;
            x2 <= 0;
            y_out <= 0;
        end else begin
            x1 <= x_in;
            x2 <= x1;
        y_out <= (h0 * x_in) + (h1 * x1) + (h2 * x2); //y = h0*x[n] + h1*x[n-1] + h2*x[n-2]
        end
end
   ila_0 your_instance_name (
	.clk(clk), // input wire clk
    .probe0(x_in), // input wire [7:0]  probe0  
	.probe1(y_out), // input wire [15:0]  probe1 
	.probe2(rst)); // input wire [0:0]  probe2
vio_0 my_vio (
  .clk(clk),                // input wire clk
  .probe_in0(y_out),    // input wire [15 : 0] probe_in0
  .probe_out0(rst),  // output wire [0 : 0] probe_out0
  .probe_out1(x_in));  // output wire [7 : 0] probe_out1 
endmodule