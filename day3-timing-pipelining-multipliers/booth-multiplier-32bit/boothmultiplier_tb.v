`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 14:34:48
// Design Name: 
// Module Name: boothmultiplier_tb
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

module tb_booth32;

reg clk;
reg rst;

reg signed [31:0] a;
reg signed [31:0] b;

wire signed [63:0] product_np;
wire signed [63:0] product_pipe;

booth_multiplier32 DUT_NONPIPE(
    .multiplicand(a),
    .multiplier(b),
    .product(product_np)
);

booth_multiplier32_pipe DUT_PIPE(
    .clk(clk),
    .rst(rst),
    .multiplicand(a),
    .multiplier(b),
    .product(product_pipe)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;

    #20;
    rst = 0;

    a = 32'd25;
    b = 32'd12;

    #20;

    a = -32'd15;
    b = 32'd10;

    #20;

    a = -32'd30;
    b = -32'd20;

    #20;

    a = 32'h7FFFFFFF;
    b = 32'd2;

    #100;

    $finish;

end

initial begin

    $monitor("T=%0t A=%0d B=%0d NP=%0d PIPE=%0d",
             $time,a,b,product_np,product_pipe);

end

endmodule
