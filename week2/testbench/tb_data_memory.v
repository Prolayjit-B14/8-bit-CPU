`timescale 1ns/1ps
module tb_data_memory;
    reg        clk, mem_write;
    reg  [7:0] addr, wdata;
    wire [7:0] rdata;
    integer    errors = 0;

    data_memory dut (
        .clk(clk), .mem_write(mem_write),
        .addr(addr), .wdata(wdata), .rdata(rdata)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_data_memory.vcd");
        $dumpvars(0, tb_data_memory);

        // Initial memory reads 0
        mem_write = 0; addr = 8'h10; wdata = 8'h00; #5;
        if (rdata !== 8'h00) begin $display("FAIL: init rdata=%h", rdata); errors = errors + 1; end

        // Write 0x37 (55) to address 0x10
        mem_write = 1; addr = 8'h10; wdata = 8'h37;
        @(posedge clk); #1;

        // Write 0xAA to address 0x20
        addr = 8'h20; wdata = 8'hAA;
        @(posedge clk); #1;

        // Write disabled should not overwrite 0x10
        mem_write = 0; addr = 8'h10; wdata = 8'hFF;
        @(posedge clk); #1;
        if (rdata !== 8'h37) begin $display("FAIL: addr 10 got=%h exp=37", rdata); errors = errors + 1; end

        // Read back 0x20
        addr = 8'h20; #5;
        if (rdata !== 8'hAA) begin $display("FAIL: addr 20 got=%h exp=AA", rdata); errors = errors + 1; end

        if (errors == 0) $display("PASS: tb_data_memory (0 errors)");
        else             $display("FAIL: tb_data_memory (%0d errors)", errors);
        $finish;
    end
endmodule
