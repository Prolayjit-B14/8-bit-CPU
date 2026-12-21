module program_counter (
    input  wire       clk,
    input  wire       rst,
    input  wire [1:0] pc_sel,       // 00: PC+1, 01: target_addr (JMP/JZ), 10: hold (HALT)
    input  wire [7:0] target_addr,
    output reg  [7:0] pc_out
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc_out <= 8'h00;
        end else begin
            case (pc_sel)
                2'b00:   pc_out <= pc_out + 8'd1;
                2'b01:   pc_out <= target_addr;
                2'b10:   pc_out <= pc_out;
                default: pc_out <= pc_out + 8'd1;
            endcase
        end
    end
endmodule
