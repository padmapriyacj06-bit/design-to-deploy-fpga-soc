`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 08.06.2026 12:18:49
// Design Name:
// Module Name: counter_switch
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


module counter_switch(
    input clk,
    input [3:0] sw,
    output [3:0] led
);

reg [15:0] counter = 16'd0;
reg [26:0] divider = 27'd0;

wire enable;
wire direction;
wire fast;
wire reset;

assign enable    = sw[0];
assign direction = sw[1];
assign fast      = sw[2];
assign reset     = sw[3];

always @(posedge clk)
begin
    if(reset)
    begin
        counter <= 16'd0;
        divider <= 27'd0;
    end
    else
    begin
        divider <= divider + 1;

        if(enable)
        begin
            if((fast && divider == 27'd12_499_999) ||
               (!fast && divider == 27'd62_499_999))
            begin
                divider <= 27'd0;

                if(direction)
                    counter <= counter - 1;
                else
                    counter <= counter + 1;
            end
        end
    end
end

assign led = counter[3:0];

endmodule
