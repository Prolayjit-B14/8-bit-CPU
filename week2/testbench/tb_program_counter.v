
`timescale 1ns/1ps

module tb_program_counter;

    reg clk, reset, enable, jump;
    reg [7:0] jump_address;

    wire [7:0] pc;

    program_counter uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .jump(jump),
        .jump_address(jump_address),
        .pc(pc)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("program_counter.vcd");
        $dumpvars(0, tb_program_counter);

        clk = 0;
        reset = 1;
        enable = 0;
        jump = 0;
        jump_address = 0;

        #10 reset = 0;

        enable = 1;
        #10;
        if (pc == 1)
            $display("PC INCREMENT 1: PASS");
        else
            $display("PC INCREMENT 1: FAIL");

        #10;
        if (pc == 2)
            $display("PC INCREMENT 2: PASS");
        else
            $display("PC INCREMENT 2: FAIL");

        enable = 0;
        jump = 1;
        jump_address = 8'd10;
        #10;

        if (pc == 10)
            $display("PC JUMP: PASS");
        else
            $display("PC JUMP: FAIL");

        $finish;
    end

endmodule

