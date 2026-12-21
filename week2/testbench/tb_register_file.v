`timescale 1ns/1ps
module tb_register_file;
    reg        clk, rst, reg_write;
    reg  [1:0] rd_addr, rs_addr, rt_addr;
    reg  [7:0] wdata;
    wire [7:0] rs_data, rt_data;
    integer    errors = 0;

    register_file dut (
        .clk(clk), .rst(rst), .reg_write(reg_write),
        .rd_addr(rd_addr), .rs_addr(rs_addr), .rt_addr(rt_addr),
        .wdata(wdata), .rs_data(rs_data), .rt_data(rt_data)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_register_file.vcd");
        $dumpvars(0, tb_register_file);

        // Reset clears R0-R3
        rst = 1; reg_write = 0; rd_addr = 0; rs_addr = 0; rt_addr = 1; wdata = 0;
        #12;
        if (rs_data !== 8'h00 || rt_data !== 8'h00) begin
            $display("FAIL: reset not zero"); errors = errors + 1;
        end

        // Write R0 = 0x37 (55), R1 = 0x0A (10)
        rst = 0; reg_write = 1;
        rd_addr = 2'd0; wdata = 8'h37; @(posedge clk); #1;
        rd_addr = 2'd1; wdata = 8'h0A; @(posedge clk); #1;

        // Write disabled should not overwrite R0
        reg_write = 0;
        rd_addr = 2'd0; wdata = 8'hFF; @(posedge clk); #1;

        // Simultaneous read of R0 and R1
        rs_addr = 2'd0; rt_addr = 2'd1; #5;
        if (rs_data !== 8'h37 || rt_data !== 8'h0A) begin
            $display("FAIL: R0=%h (exp 37), R1=%h (exp 0A)", rs_data, rt_data);
            errors = errors + 1;
        end

        // Write R2 = 0x55, R3 = 0xAA and read back
        reg_write = 1;
        rd_addr = 2'd2; wdata = 8'h55; @(posedge clk); #1;
        rd_addr = 2'd3; wdata = 8'hAA; @(posedge clk); #1;
        reg_write = 0;
        rs_addr = 2'd2; rt_addr = 2'd3; #5;
        if (rs_data !== 8'h55 || rt_data !== 8'hAA) begin
            $display("FAIL: R2=%h (exp 55), R3=%h (exp AA)", rs_data, rt_data);
            errors = errors + 1;
        end

        if (errors == 0) $display("PASS: tb_register_file (0 errors)");
        else             $display("FAIL: tb_register_file (%0d errors)", errors);
        $finish;
    end
endmodule
