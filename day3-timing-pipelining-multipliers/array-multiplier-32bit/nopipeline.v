`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 13:53:38
// Design Name: 
// Module Name: nopipeline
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


`timescale 1ns/1ps

module array_multiplier32(
    input  [31:0] a,
    input  [31:0] b,
    output [63:0] p
);

integer i;

reg [63:0] sum;

always @(*) begin
    sum = 64'd0;

    for(i=0;i<32;i=i+1)
    begin
        if(b[i])
            sum = sum + ({32'd0,a} << i);
    end
end

assign p = sum;

endmodule