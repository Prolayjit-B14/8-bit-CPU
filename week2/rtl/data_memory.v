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

    // Combinational read
    assign rdata = mem[addr];

    // Synchronous write
    always @(posedge clk) begin
        if (mem_write)
            mem[addr] <= wdata;
    end
endmodule
