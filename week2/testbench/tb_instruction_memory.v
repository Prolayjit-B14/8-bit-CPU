`timescale 1ns/1ps
module tb_instruction_memory;
    reg  [7:0]  addr;
    wire [15:0] instr;
    integer     errors = 0;

    instruction_memory #(.HEX_FILE("program.hex")) dut (
        .addr(addr), .instr(instr)
    );

    task check;
        input [7:0]  a;
        input [15:0] expected;
        begin
            addr = a; #5;
            if (instr !== expected) begin
                $display("FAIL: addr=%h got=%h exp=%h", a, instr, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("tb_instruction_memory.vcd");
        $dumpvars(0, tb_instruction_memory);

        check(8'h00, 16'h0000); // LOADI R0, 0
        check(8'h01, 16'h0428); // LOADI R1, 10
        check(8'h02, 16'h4040); // ADD R0, R0, R1
        check(8'h03, 16'h57FC); // ADDI R1, 255
        check(8'h04, 16'hA060); // JZ END (0x06)
        check(8'h05, 16'h9020); // JMP LOOP (0x02)
        check(8'h06, 16'hB000); // HALT
        check(8'h07, 16'h0000); // Unprogrammed address

        if (errors == 0) $display("PASS: tb_instruction_memory (0 errors)");
        else             $display("FAIL: tb_instruction_memory (%0d errors)", errors);
        $finish;
    end
endmodule
