`timescale 1ns/1ps

module tb_instruction_memory;

reg [7:0] address;
    wire [15:0] instruction;

instruction_memory uut (
        .address(address),
        .instruction(instruction)
    );

initial begin
        $dumpfile("instruction_memory.vcd");
        $dumpvars(0, tb_instruction_memory);

address = 0;
        #10;
        $display("Address 0: %h", instruction);

address = 1;
        #10;
        $display("Address 1: %h", instruction);

address = 2;
        #10;
        $display("Address 2: %h", instruction);

if (instruction == 16'h4040)
            $display("INSTRUCTION MEMORY: PASS");
        else
            $display("INSTRUCTION MEMORY: FAIL");

$finish;
    end

endmodule
