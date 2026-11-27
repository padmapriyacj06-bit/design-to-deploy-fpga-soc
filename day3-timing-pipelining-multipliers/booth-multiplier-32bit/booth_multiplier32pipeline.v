module booth_multiplier32_pipe(
    input clk,
    input rst,

    input signed [31:0] multiplicand,
    input signed [31:0] multiplier,

    output reg signed [63:0] product
);

integer i;

reg signed [63:0] pp [0:15];

reg signed [63:0] stage1_sum0;
reg signed [63:0] stage1_sum1;
reg signed [63:0] stage1_sum2;
reg signed [63:0] stage1_sum3;

reg signed [63:0] stage2_sum0;
reg signed [63:0] stage2_sum1;

reg signed [63:0] mcand_ext;
reg [2:0] booth_bits;
reg signed [2:0] mult_factor;
reg signed [63:0] partial;

always @(*) begin

    mcand_ext = {{32{multiplicand[31]}}, multiplicand};

    for(i=0;i<16;i=i+1) begin

        if(i==0)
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

        pp[i] = partial <<< (2*i);

    end
end

always @(posedge clk or posedge rst) begin
    if(rst) begin
        stage1_sum0 <= 0;
        stage1_sum1 <= 0;
        stage1_sum2 <= 0;
        stage1_sum3 <= 0;
    end
    else begin
        stage1_sum0 <= pp[0]+pp[1]+pp[2]+pp[3];
        stage1_sum1 <= pp[4]+pp[5]+pp[6]+pp[7];
        stage1_sum2 <= pp[8]+pp[9]+pp[10]+pp[11];
        stage1_sum3 <= pp[12]+pp[13]+pp[14]+pp[15];
    end
end

always @(posedge clk or posedge rst) begin
    if(rst) begin
        stage2_sum0 <= 0;
        stage2_sum1 <= 0;
    end
    else begin
        stage2_sum0 <= stage1_sum0 + stage1_sum1;
        stage2_sum1 <= stage1_sum2 + stage1_sum3;
    end
end

always @(posedge clk or posedge rst) begin
    if(rst)
        product <= 0;
    else
        product <= stage2_sum0 + stage2_sum1;
end

endmodule