
module data_memory (
    input wire clk,
    input wire mem_write,
    input wire mem_read,

    input wire [7:0] address,
    input wire [7:0] write_data,

    output wire [7:0] read_data
);

    reg [7:0] memory [0:255];

    initial begin
        $readmemh("data.hex", memory);
    end

    always @(posedge clk) begin
        if (mem_write)
            memory[address] <= write_data;
    end

    assign read_data = mem_read ? memory[address] : 8'b0;

endmodule

