`timescale 1ns/1ps

module array_multiplier32_pipe(
    input clk,
    input rst,

    input  [31:0] a,
    input  [31:0] b,

    output reg [63:0] p
);

integer i;

reg [63:0] sum1;
reg [63:0] sum2;

reg [31:0] a_r1;
reg [31:0] b_r1;

reg [63:0] sum1_r;
reg [63:0] sum2_r;

always @(posedge clk)
begin
    if(rst)
    begin
        a_r1 <= 0;
        b_r1 <= 0;
    end
    else
    begin
        a_r1 <= a;
        b_r1 <= b;
    end
end

always @(posedge clk)
begin

    sum1 = 0;

    for(i=0;i<16;i=i+1)
    begin
        if(b_r1[i])
            sum1 = sum1 + ({32'd0,a_r1} << i);
    end

    sum1_r <= sum1;

end

always @(posedge clk)
begin

    sum2 = 0;

    for(i=16;i<32;i=i+1)
    begin
        if(b_r1[i])
            sum2 = sum2 + ({32'd0,a_r1} << i);
    end

    sum2_r <= sum2;

end

always @(posedge clk)
begin
    p <= sum1_r + sum2_r;
end

endmodule