`timescale 1ns/1ps
module tb_cpu_top;
    reg         clk, rst;
    wire [7:0]  pc_out, r0_out, r1_out;
    wire [15:0] instr_out;
    wire        z_flag_out, halted;
    integer     cycles = 0;

    cpu_top #(.HEX_FILE("memory/program.hex")) dut (
        .clk(clk), .rst(rst),
        .pc_out(pc_out), .instr_out(instr_out),
        .z_flag_out(z_flag_out), .halted(halted),
        .r0_out(r0_out), .r1_out(r1_out)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("simulation/cpu_top.vcd");
        $dumpvars(0, tb_cpu_top);

        rst = 1;
        #12;
        rst = 0;

        while (!halted && cycles < 60) begin
            $display("Cyc %02d | PC=%02h | INSTR=%04h | R0=%02d (0x%02h) | R1=%02d | Z=%b",
                     cycles, pc_out, instr_out, r0_out, r0_out, r1_out, z_flag_out);
            @(posedge clk); #1;
            cycles = cycles + 1;
        end

        $display("FINAL  | PC=%02h | INSTR=%04h | R0=%02d (0x%02h) | R1=%02d | Z=%b | halted=%b",
                 pc_out, instr_out, r0_out, r0_out, r1_out, z_flag_out, halted);

        if (halted && r0_out == 8'd55 && r1_out == 8'd0 && z_flag_out == 1'b1)
            $display("PASS: add_1_to_10 completed in %0d cycles (R0 = 55 / 0x37)", cycles);
        else
            $display("FAIL: Expected halted=1, R0=55, R1=0, Z=1");

        $finish;
    end
endmodule
