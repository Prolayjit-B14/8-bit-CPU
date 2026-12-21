
module program_counter (
    input wire clk,
    input wire reset,
    input wire enable,
    input wire jump,
    input wire [7:0] jump_address,

    output reg [7:0] pc
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            pc <= 8'b0;

        else if (jump)
            pc <= jump_address;

        else if (enable)
            pc <= pc + 1'b1;
    end

endmodule

