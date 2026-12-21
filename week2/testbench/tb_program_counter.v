`timescale 1ns/1ps
module tb_program_counter;
    reg        clk, rst;
    reg  [1:0] pc_sel;
    reg  [7:0] target_addr;
    wire [7:0] pc_out;
    integer    errors = 0;

    program_counter dut (
        .clk(clk), .rst(rst), .pc_sel(pc_sel),
        .target_addr(target_addr), .pc_out(pc_out)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_program_counter.vcd");
        $dumpvars(0, tb_program_counter);

        // Reset
        rst = 1; pc_sel = 2'b00; target_addr = 8'h00;
        #12;
        if (pc_out !== 8'h00) begin $display("FAIL: reset pc=%h", pc_out); errors = errors + 1; end

        // Sequential increment: 0 -> 1 -> 2
        rst = 0;
        @(posedge clk); #1;
        if (pc_out !== 8'h01) begin $display("FAIL: inc1 pc=%h", pc_out); errors = errors + 1; end
        @(posedge clk); #1;
        if (pc_out !== 8'h02) begin $display("FAIL: inc2 pc=%h", pc_out); errors = errors + 1; end

        // Jump to 0x06 (END)
        pc_sel = 2'b01; target_addr = 8'h06;
        @(posedge clk); #1;
        if (pc_out !== 8'h06) begin $display("FAIL: jmp pc=%h", pc_out); errors = errors + 1; end

        // Hold (HALT)
        pc_sel = 2'b10; target_addr = 8'h20;
        @(posedge clk); #1;
        if (pc_out !== 8'h06) begin $display("FAIL: halt pc=%h", pc_out); errors = errors + 1; end

        // Back to increment: 0x06 -> 0x07
        pc_sel = 2'b00;
        @(posedge clk); #1;
        if (pc_out !== 8'h07) begin $display("FAIL: inc_after_halt pc=%h", pc_out); errors = errors + 1; end

        if (errors == 0) $display("PASS: tb_program_counter (0 errors)");
        else             $display("FAIL: tb_program_counter (%0d errors)", errors);
        $finish;
    end
endmodule
