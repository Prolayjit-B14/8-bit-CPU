module control_unit (
    input  wire [3:0] opcode,
    input  wire       z_flag_reg,
    output reg  [1:0] pc_sel,      // 00: PC+1, 01: target_addr, 10: hold (HALT)
    output reg        reg_write,   // 1: write R[rd]
    output reg        alu_src,     // 0: rt_data, 1: imm (for ADDI)
    output reg  [1:0] alu_op,      // 00: ADD, 01: SUB, 10: AND, 11: OR
    output reg        flag_we,     // 1: latch ALU z_flag into Z register
    output reg        mem_write,   // 1: write DMEM (STORE)
    output reg  [1:0] wb_sel,      // 00: ALU, 01: DMEM, 10: imm, 11: rs_data (MOV)
    output reg        use_rd_as_rs,// 1: ADDI reads R[rd] as ALU input A
    output reg        halted
);
    always @(*) begin
        // Safe defaults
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
            4'h0: begin // LOADI RD, Imm
                reg_write = 1'b1;
                wb_sel    = 2'b10;
            end
            4'h1: begin // LOAD RD, Addr
                reg_write = 1'b1;
                wb_sel    = 2'b01;
            end
            4'h2: begin // STORE RS, Addr  (reg field in [11:10] is source)
                mem_write    = 1'b1;
                use_rd_as_rs = 1'b1;
            end
            4'h3: begin // MOV RD, RS
                reg_write = 1'b1;
                wb_sel    = 2'b11;
            end
            4'h4: begin // ADD RD, RS, RT
                reg_write = 1'b1;
                alu_op    = 2'b00;
                flag_we   = 1'b1;
                wb_sel    = 2'b00;
            end
            4'h5: begin // ADDI RD, Imm
                reg_write    = 1'b1;
                alu_src      = 1'b1;
                alu_op       = 2'b00;
                flag_we      = 1'b1;
                wb_sel       = 2'b00;
                use_rd_as_rs = 1'b1;
            end
            4'h6: begin // SUB RD, RS, RT
                reg_write = 1'b1;
                alu_op    = 2'b01;
                flag_we   = 1'b1;
                wb_sel    = 2'b00;
            end
            4'h7: begin // AND RD, RS, RT
                reg_write = 1'b1;
                alu_op    = 2'b10;
                flag_we   = 1'b1;
                wb_sel    = 2'b00;
            end
            4'h8: begin // OR RD, RS, RT
                reg_write = 1'b1;
                alu_op    = 2'b11;
                flag_we   = 1'b1;
                wb_sel    = 2'b00;
            end
            4'h9: begin // JMP Addr
                pc_sel = 2'b01;
            end
            4'hA: begin // JZ Addr
                if (z_flag_reg)
                    pc_sel = 2'b01;
            end
            4'hB: begin // HALT
                pc_sel = 2'b10;
                halted = 1'b1;
            end
            default: begin
                pc_sel = 2'b00;
            end
        endcase
    end
endmodule
