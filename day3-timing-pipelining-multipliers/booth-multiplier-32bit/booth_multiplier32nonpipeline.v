`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 14:32:22
// Design Name: 
// Module Name: booth_multiplier32nonpipeline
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


module booth_multiplier32(
    input  signed [31:0] multiplicand,
    input  signed [31:0] multiplier,
    output reg signed [63:0] product
);

integer i;

reg signed [63:0] partial;
reg signed [63:0] mcand_ext;
reg [2:0] booth_bits;
reg signed [2:0] mult_factor;

always @(*) begin

    product = 64'd0;
    mcand_ext = {{32{multiplicand[31]}}, multiplicand};

    for(i = 0; i < 16; i = i + 1) begin

        if(i == 0)
            booth_bits = {multiplier[1], multiplier[0], 1'b0};
        else
            booth_bits = {multiplier[2*i+1],
                          multiplier[2*i],
                          multiplier[2*i-1]};

        case(booth_bits)
            3'b000,
            3'b111:
                mult_factor = 0;

            3'b001,
            3'b010:
                mult_factor = 1;

            3'b011:
                mult_factor = 2;

            3'b100:
                mult_factor = -2;

            3'b101,
            3'b110:
                mult_factor = -1;

            default:
                mult_factor = 0;
        endcase

        case(mult_factor)

            0:
                partial = 64'd0;

            1:
                partial = mcand_ext;

            -1:
                partial = -mcand_ext;

            2:
                partial = mcand_ext <<< 1;

            -2:
                partial = -(mcand_ext <<< 1);

            default:
                partial = 64'd0;
        endcase

        product = product + (partial <<< (2*i));

    end
end

endmodule