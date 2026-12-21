module register_file (
    input  wire       clk,
    input  wire       rst,
    input  wire       reg_write,
    input  wire [1:0] rd_addr,
    input  wire [1:0] rs_addr,
    input  wire [1:0] rt_addr,
    input  wire [7:0] wdata,
    output wire [7:0] rs_data,
    output wire [7:0] rt_data
);
    reg [7:0] regs [0:3];
    integer i;

    // Combinational reads
    assign rs_data = regs[rs_addr];
    assign rt_data = regs[rt_addr];

    // Synchronous write with active-high reset
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 4; i = i + 1)
                regs[i] <= 8'h00;
        end else if (reg_write) begin
            regs[rd_addr] <= wdata;
        end
    end
endmodule
