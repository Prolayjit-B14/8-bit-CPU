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
