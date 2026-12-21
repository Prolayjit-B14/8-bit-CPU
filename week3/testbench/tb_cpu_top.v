module cpu_top #(
    parameter HEX_FILE = "memory/program.hex"
) (
    input  wire        clk,
    input  wire        rst,
    output wire [7:0]  pc_out,
    output wire [15:0] instr_out,
    output wire        z_flag_out,
    output wire        halted,
    output wire [7:0]  r0_out,
    output wire [7:0]  r1_out
);
    wire [15:0] instr;
    wire [3:0]  opcode  = instr[15:12];
    wire [1:0]  rd_addr = instr[11:10];
    wire [1:0]  rs_field = instr[9:8];
    wire [1:0]  rt_addr = instr[7:6];
    wire [7:0]  imm8    = instr[9:2];
    wire [7:0]  j_addr  = instr[11:4];

    // Control signals
    wire [1:0] pc_sel, alu_op, wb_sel;
    wire       reg_write, alu_src, flag_we, mem_write, use_rd_as_rs;

    // Datapath wires
    wire [7:0] rs_data, rt_data, alu_b, alu_result, dmem_rdata;
    wire       alu_z;
    reg  [7:0] wb_data;
    reg        z_flag_reg;

    wire [1:0] rs_addr = use_rd_as_rs ? rd_addr : rs_field;

    // Registered Zero Flag
    always @(posedge clk or posedge rst) begin
        if (rst)
            z_flag_reg <= 1'b0;
        else if (flag_we)
            z_flag_reg <= alu_z;
    end

    // Writeback MUX
    always @(*) begin
        case (wb_sel)
            2'b00:   wb_data = alu_result;
            2'b01:   wb_data = dmem_rdata;
            2'b10:   wb_data = imm8;
            2'b11:   wb_data = rs_data;
            default: wb_data = 8'h00;
        endcase
    end

    assign alu_b      = alu_src ? imm8 : rt_data;
    assign instr_out  = instr;
    assign z_flag_out = z_flag_reg;

    // Expose R0 and R1 for easy waveform/testbench inspection
    assign r0_out = u_rf.regs[0];
    assign r1_out = u_rf.regs[1];

    program_counter u_pc (
        .clk(clk), .rst(rst), .pc_sel(pc_sel),
        .target_addr(j_addr), .pc_out(pc_out)
    );

    instruction_memory #(.HEX_FILE(HEX_FILE)) u_imem (
        .addr(pc_out), .instr(instr)
    );

    control_unit u_cu (
        .opcode(opcode), .z_flag_reg(z_flag_reg),
        .pc_sel(pc_sel), .reg_write(reg_write),
        .alu_src(alu_src), .alu_op(alu_op),
        .flag_we(flag_we), .mem_write(mem_write),
        .wb_sel(wb_sel), .use_rd_as_rs(use_rd_as_rs),
        .halted(halted)
    );

    register_file u_rf (
        .clk(clk), .rst(rst), .reg_write(reg_write),
        .rd_addr(rd_addr), .rs_addr(rs_addr), .rt_addr(rt_addr),
        .wdata(wb_data), .rs_data(rs_data), .rt_data(rt_data)
    );

    alu u_alu (
        .a(rs_data), .b(alu_b), .alu_op(alu_op),
        .result(alu_result), .z_flag(alu_z)
    );

    data_memory u_dmem (
        .clk(clk), .mem_write(mem_write),
        .addr(imm8), .wdata(rs_data), .rdata(dmem_rdata)
    );
endmodule
