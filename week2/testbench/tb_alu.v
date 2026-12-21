`timescale 1ns/1ps
module tb_alu;
    reg  [7:0] a, b;
    reg  [1:0] alu_op;
    wire [7:0] result;
    wire       z_flag;
    integer    errors = 0;

    alu dut (
        .a(a), .b(b), .alu_op(alu_op),
        .result(result), .z_flag(z_flag)
    );

    task check;
        input [7:0] in_a, in_b;
        input [1:0] op;
        input [7:0] exp_res;
        input       exp_z;
        begin
            a = in_a; b = in_b; alu_op = op; #10;
            if (result !== exp_res || z_flag !== exp_z) begin
                $display("FAIL: op=%b a=%h b=%h got=%h(z=%b) exp=%h(z=%b)",
                         op, in_a, in_b, result, z_flag, exp_res, exp_z);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("tb_alu.vcd");
        $dumpvars(0, tb_alu);

        check(8'd10, 8'd5,   2'b00, 8'd15, 1'b0); // ADD
        check(8'd1,  8'd255, 2'b00, 8'd0,  1'b1); // ADDI R1, 255 wraparound (Z=1)
        check(8'd7,  8'd7,   2'b01, 8'd0,  1'b1); // SUB -> 0 (Z=1)
        check(8'd10, 8'd3,   2'b01, 8'd7,  1'b0); // SUB -> 7 (Z=0)
        check(8'hF0, 8'h3C,  2'b10, 8'h30, 1'b0); // AND
        check(8'hF0, 8'h0F,  2'b10, 8'h00, 1'b1); // AND -> 0 (Z=1)
        check(8'hF0, 8'h0F,  2'b11, 8'hFF, 1'b0); // OR
        check(8'h00, 8'h00,  2'b11, 8'h00, 1'b1); // OR -> 0 (Z=1)

        if (errors == 0) $display("PASS: tb_alu (0 errors)");
        else             $display("FAIL: tb_alu (%0d errors)", errors);
        $finish;
    end
endmodule
