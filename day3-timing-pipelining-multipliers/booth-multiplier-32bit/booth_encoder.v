module booth_encoder(
    input  [2:0] booth_bits,
    output reg signed [2:0] mult
);

always @(*) begin
    case(booth_bits)
        3'b000: mult = 0;
        3'b001: mult = 1;
        3'b010: mult = 1;
        3'b011: mult = 2;
        3'b100: mult = -2;
        3'b101: mult = -1;
        3'b110: mult = -1;
        3'b111: mult = 0;
        default: mult = 0;
    endcase
end

endmodule