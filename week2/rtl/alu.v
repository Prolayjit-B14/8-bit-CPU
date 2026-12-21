module alu (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [1:0] alu_op,   // 00: ADD, 01: SUB, 10: AND, 11: OR
    output reg  [7:0] result,
    output wire       z_flag
);
    always @(*) begin
        case (alu_op)
            2'b00:   result = a + b;
            2'b01:   result = a - b;
            2'b10:   result = a & b;
            2'b11:   result = a | b;
            default: result = 8'h00;
        endcase
    end

    assign z_flag = (result == 8'h00);
endmodule
