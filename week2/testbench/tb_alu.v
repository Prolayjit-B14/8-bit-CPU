`timescale 1ns/1ps

module tb_alu;

reg [7:0] operand_a, operand_b;
    reg [2:0] alu_control;

wire [7:0] result;
    wire zero;

alu uut (
        .operand_a(operand_a),
        .operand_b(operand_b),
        .alu_control(alu_control),
        .result(result),
        .zero(zero)
    );

initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);

operand_a = 8'd20;
        operand_b = 8'd10;

alu_control = 3'b000;
        #10;
        if (result == 30)
            $display("ADD: PASS");
        else
            $display("ADD: FAIL");

alu_control = 3'b001;
        #10;
        if (result == 10)
            $display("SUB: PASS");
        else
            $display("SUB: FAIL");

alu_control = 3'b010;
        #10;
        if (result == 8'd0)
            $display("AND: PASS");
        else
            $display("AND: FAIL");

alu_control = 3'b011;
        #10;
        if (result == 8'd30)
            $display("OR: PASS");
        else
            $display("OR: FAIL");

operand_a = 8'd10;
        operand_b = 8'd10;
        alu_control = 3'b001;
        #10;

if (zero)
            $display("ZERO FLAG: PASS");
        else
            $display("ZERO FLAG: FAIL");

$finish;
    end

endmodule
