
`timescale 1ns/1ps

module tb_register_file;

    reg clk, reset, reg_write;
    reg [1:0] read_addr1, read_addr2, write_addr;
    reg [7:0] write_data;

    wire [7:0] read_data1, read_data2;

    register_file uut (
        .clk(clk),
        .reset(reset),
        .reg_write(reg_write),
        .read_addr1(read_addr1),
        .read_addr2(read_addr2),
        .write_addr(write_addr),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("register_file.vcd");
        $dumpvars(0, tb_register_file);

        clk = 0;
        reset = 1;
        reg_write = 0;
        read_addr1 = 0;
        read_addr2 = 0;
        write_addr = 0;
        write_data = 0;

        #10 reset = 0;

        write_addr = 2'b00;
        write_data = 8'd25;
        reg_write = 1;
        #10;

        write_addr = 2'b01;
        write_data = 8'd15;
        #10;

        reg_write = 0;
        read_addr1 = 2'b00;
        read_addr2 = 2'b01;
        #2;

        if (read_data1 == 25 && read_data2 == 15)
            $display("REGISTER FILE: PASS");
        else
            $display("REGISTER FILE: FAIL");

        $finish;
    end

endmodule

