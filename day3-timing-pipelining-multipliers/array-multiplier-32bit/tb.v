`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 13:55:29
// Design Name: 
// Module Name: tb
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

module tb_array_multiplier32;

reg clk;
reg rst;

reg [31:0] a;
reg [31:0] b;

wire [63:0] p_np;
wire [63:0] p_pipe;

reg [63:0] expected;

integer i;

array_multiplier32 dut_np(
    .a(a),
    .b(b),
    .p(p_np)
);

array_multiplier32_pipe dut_pipe(
    .clk(clk),
    .rst(rst),
    .a(a),
    .b(b),
    .p(p_pipe)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;

    a = 0;
    b = 0;

    #20;
    rst = 0;

    //-----------------------------------
    // Corner Cases
    //-----------------------------------

    a = 0;
    b = 0;
    #20;

    a = 32'hFFFFFFFF;
    b = 1;
    #20;

    a = 1;
    b = 32'hFFFFFFFF;
    #20;

    a = 32'hFFFFFFFF;
    b = 32'hFFFFFFFF;
    #20;

    //-----------------------------------
    // Random Testing
    //-----------------------------------

    for(i=0;i<100;i=i+1)
    begin

        a = $random;
        b = $random;

        expected = a * b;

        #10;

        if(p_np !== expected)
        begin
            $display("NONPIPE FAIL");
            $display("a=%h b=%h",a,b);
        end

        #30;

    end

    //-----------------------------------
    // Pipeline Fill
    //-----------------------------------

    a = 10;
    b = 11;
    @(posedge clk);

    a = 20;
    b = 21;
    @(posedge clk);

    a = 30;
    b = 31;
    @(posedge clk);

    a = 40;
    b = 41;
    @(posedge clk);

    //-----------------------------------
    // Pipeline Drain
    //-----------------------------------

    a = 0;
    b = 0;

    repeat(10)
        @(posedge clk);

    $finish;

end

initial begin

    $monitor(
    "T=%0t A=%h B=%h NP=%h PIPE=%h",
    $time,a,b,p_np,p_pipe);

end

endmodule