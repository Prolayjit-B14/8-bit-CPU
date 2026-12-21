// ============================================================
// 8-bit Single-Cycle Harvard Mini CPU (Week 2 + Week 3 Combined)
// ============================================================

// 1. Program Counter (Week 2)
module program_counter (
    input  wire       clk,
    input  wire       rst,
    input  wire [1:0] pc_sel,       // 00: PC+1, 01: target_addr, 10: hold (HALT)
    input  wire [7:0] target_addr,
    output reg  [7:0] pc_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            pc_out <= 8'h00;
        else begin
            case (pc_sel)
                2'b00:   pc_out <= pc_out + 8'd1;
                2'b01:   pc_out <= target_addr;
                2'b10:   pc_out <= pc_out;
                default: pc_out <= pc_out + 8'd1;
            endcase
        end
    end
endmodule

// 2. Instruction Memory (Week 2)
module instruction_memory #(
    parameter HEX_FILE = "program.hex"
) (
    input  wire [7:0]  addr,
    output wire [15:0] instr
);
    reg [15:0] mem [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            mem[i] = 16'h0000;
        $readmemh(HEX_FILE, mem);
    end

    assign instr = mem[addr];
endmodule

// 3. Register File (Week 2)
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

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 4; i = i + 1)
                regs[i] <= 8'h00;
        end else if (reg_write) begin
            regs[rd_addr] <= wdata;
        end
    end

    assign rs_data = regs[rs_addr];
    assign rt_data = regs[rt_addr];
endmodule

// 4. ALU (Week 2)
module alu (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [1:0] alu_op,       // 00: ADD, 01: SUB, 10: AND, 11: OR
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

// 5. Data Memory (Week 2)
module data_memory (
    input  wire       clk,
    input  wire       mem_write,
    input  wire [7:0] addr,
    input  wire [7:0] wdata,
    output wire [7:0] rdata
);
    reg [7:0] mem [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            mem[i] = 8'h00;
    end

    always @(posedge clk) begin
        if (mem_write)
            mem[addr] <= wdata;
    end

    assign rdata = mem[addr];
endmodule

// 6. Control Unit (Week 3)
module control_unit (
    input  wire [3:0] opcode,
    input  wire       z_flag_reg,
    output reg  [1:0] pc_sel,
    output reg        reg_write,
    output reg        alu_src,
    output reg  [1:0] alu_op,
    output reg        flag_we,
    output reg        mem_write,
    output reg  [1:0] wb_sel,
    output reg        use_rd_as_rs,
    output reg        halted
);
    always @(*) begin
        pc_sel       = 2'b00;
        reg_write    = 1'b0;
        alu_src      = 1'b0;
        alu_op       = 2'b00;
        flag_we      = 1'b0;
        mem_write    = 1'b0;
        wb_sel       = 2'b00;
        use_rd_as_rs = 1'b0;
        halted       = 1'b0;

        case (opcode)
            4'h0: begin reg_write = 1'b1; wb_sel = 2'b10; end                                       // LOADI
            4'h1: begin reg_write = 1'b1; wb_sel = 2'b01; end                                       // LOAD
            4'h2: begin mem_write = 1'b1; use_rd_as_rs = 1'b1; end                                  // STORE
            4'h3: begin reg_write = 1'b1; wb_sel = 2'b11; end                                       // MOV
            4'h4: begin reg_write = 1'b1; alu_op = 2'b00; flag_we = 1'b1; wb_sel = 2'b00; end       // ADD
            4'h5: begin reg_write = 1'b1; alu_src = 1'b1; alu_op = 2'b00; flag_we = 1'b1; wb_sel = 2'b00; use_rd_as_rs = 1'b1; end // ADDI
            4'h6: begin reg_write = 1'b1; alu_op = 2'b01; flag_we = 1'b1; wb_sel = 2'b00; end       // SUB
            4'h7: begin reg_write = 1'b1; alu_op = 2'b10; flag_we = 1'b1; wb_sel = 2'b00; end       // AND
            4'h8: begin reg_write = 1'b1; alu_op = 2'b11; flag_we = 1'b1; wb_sel = 2'b00; end       // OR
            4'h9: begin pc_sel = 2'b01; end                                                         // JMP
            4'hA: begin if (z_flag_reg) pc_sel = 2'b01; end                                         // JZ
            4'hB: begin pc_sel = 2'b10; halted = 1'b1; end                                          // HALT
            default: pc_sel = 2'b00;
        endcase
    end
endmodule

// 7. Top-Level CPU (Week 3)
module cpu_top #(
    parameter HEX_FILE = "program.hex"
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
    wire [3:0]  opcode   = instr[15:12];
    wire [1:0]  rd_addr  = instr[11:10];
    wire [1:0]  rs_field = instr[9:8];
    wire [1:0]  rt_addr  = instr[7:6];
    wire [7:0]  imm8     = instr[9:2];
    wire [7:0]  j_addr   = instr[11:4];

    wire [1:0] pc_sel, alu_op, wb_sel;
    wire       reg_write, alu_src, flag_we, mem_write, use_rd_as_rs;
    wire [7:0] rs_data, rt_data, alu_b, alu_result, dmem_rdata;
    wire       alu_z;
    reg  [7:0] wb_data;
    reg        z_flag_reg;

    wire [1:0] rs_addr = use_rd_as_rs ? rd_addr : rs_field;

    always @(posedge clk or posedge rst) begin
        if (rst)
            z_flag_reg <= 1'b0;
        else if (flag_we)
            z_flag_reg <= alu_z;
    end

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
    assign r0_out     = u_rf.regs[0];
    assign r1_out     = u_rf.regs[1];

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
