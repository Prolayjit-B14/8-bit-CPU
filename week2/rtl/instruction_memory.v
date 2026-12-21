
module instruction_memory (
    input wire [7:0] address,
    output wire [15:0] instruction
);

    reg [15:0] memory [0:255];

    initial begin
        $readmemh("program.hex", memory);
    end

    assign instruction = memory[address];

endmodule

