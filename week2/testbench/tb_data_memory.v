
`timescale 1ns/1ps

module tb_data_memory;

    reg clk, mem_write, mem_read;
    reg [7:0] address, write_data;

    wire [7:0] read_data;

    data_memory uut (
        .clk(clk),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .address(address),
        .write_data(write_data),
        .read_data(read_data)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("data_memory.vcd");
        $dumpvars(0, tb_data_memory);

        clk = 0;
        mem_write = 0;
        mem_read = 0;
        address = 0;
        write_data = 0;

        #10;

        address = 8'd10;
        write_data = 8'd55;
        mem_write = 1;

        #10;
        mem_write = 0;
        mem_read = 1;

        #2;

        if (read_data == 55)
            $display("DATA MEMORY: PASS");
        else
            $display("DATA MEMORY: FAIL");

        $finish;
    end

endmodule


