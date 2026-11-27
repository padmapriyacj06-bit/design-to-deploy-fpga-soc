`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 12:54:07
// Design Name: 
// Module Name: debouncer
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

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 08.06.2026 12:20:09
// Design Name:
// Module Name: debouncer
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


module debouncer(
    input clk,
    input btn,
    output reg out
);

reg sync0 = 0;
reg sync1 = 0;

always @(posedge clk)
begin
    sync0 <= btn;
    sync1 <= sync0;
end

reg [19:0] count = 0;

always @(posedge clk)
begin
    if(sync1 == out)
        count <= 0;
    else
    begin
        count <= count + 1;

        if(count == 20'd999999)
        begin
            out <= sync1;
            count <= 0;
        end
    end
end

endmodule

