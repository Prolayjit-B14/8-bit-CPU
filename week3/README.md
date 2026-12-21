# 8-bit Mini CPU — Week 3: Control Unit & Full CPU Integration

This week wires all five Week 2 datapath blocks together with a combinational Control Unit (`control_unit.v`) and a registered 1-bit Zero Flag (`Z`) inside the top-level single-cycle processor (`cpu_top.v`). The integrated CPU runs `add_1_to_10.asm` from `memory/program.hex` and finishes with `R0 = 55 (0x37)`.

## 1. Overview
- **New RTL modules:** `rtl/control_unit.v` (combinational opcode decoder) and `rtl/cpu_top.v` (top-level single-cycle CPU).
- **Flag register:** 1-bit `z_flag_reg` updates on `posedge clk` whenever `flag_we == 1` (`ADD`, `ADDI`, `SUB`, `AND`, `OR`).
- **Writeback MUX (`wb_sel`):** Selects between `ALU result` (`00`), `DMEM read data` (`01`), `8-bit immediate` (`10`), and `rs_data` for `MOV` (`11`).
- **Test program:** Executes `memory/program.hex` (`add_1_to_10.asm`) until `halted == 1`.

## 2. Folder Structure

```text
week3/
├── README.md
├── rtl/
│   ├── program_counter.v         # From Week 2
│   ├── instruction_memory.v      # From Week 2 ($readmemh)
│   ├── register_file.v           # From Week 2
│   ├── alu.v                     # From Week 2
│   ├── data_memory.v             # From Week 2
│   ├── control_unit.v            # NEW: Combinational decoder
│   └── cpu_top.v                 # NEW: Top-level single-cycle CPU
├── testbench/
│   └── tb_cpu_top.v              # NEW: End-to-end simulation & assertions
├── memory/
│   └── program.hex               # 7-word 16-bit add_1_to_10 machine code
├── simulation/
│   └── cpu_top.vcd               # VCD waveform dump
└── screenshots/
    └── cpu_top_wave.png          # GTKWave / EPWave trace
```

## 3. Control Unit Truth Table (`rtl/control_unit.v`)

Decodes `opcode = instr[15:12]` and the registered Zero Flag (`z_flag_reg`):

| Opcode | Instruction | `pc_sel` | `reg_write` | `alu_src` | `alu_op` | `flag_we` | `mem_write` | `wb_sel` | `use_rd_as_rs` | `halted` |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `4'h0` | `LOADI RD, Imm` | `00` | `1` | `0` | `00` | `0` | `0` | `10` | `0` | `0` |
| `4'h1` | `LOAD RD, Addr` | `00` | `1` | `0` | `00` | `0` | `0` | `01` | `0` | `0` |
| `4'h2` | `STORE RS, Addr` | `00` | `0` | `0` | `00` | `0` | `1` | `00` | `1` | `0` |
| `4'h3` | `MOV RD, RS` | `00` | `1` | `0` | `00` | `0` | `0` | `11` | `0` | `0` |
| `4'h4` | `ADD RD, RS, RT` | `00` | `1` | `0` | `00` | `1` | `0` | `00` | `0` | `0` |
| `4'h5` | `ADDI RD, Imm` | `00` | `1` | `1` | `00` | `1` | `0` | `00` | `1` | `0` |
| `4'h6` | `SUB RD, RS, RT` | `00` | `1` | `0` | `01` | `1` | `0` | `00` | `0` | `0` |
| `4'h7` | `AND RD, RS, RT` | `00` | `1` | `0` | `10` | `1` | `0` | `00` | `0` | `0` |
| `4'h8` | `OR RD, RS, RT` | `00` | `1` | `0` | `11` | `1` | `0` | `00` | `0` | `0` |
| `4'h9` | `JMP Addr` | `01` | `0` | `0` | `00` | `0` | `0` | `00` | `0` | `0` |
| `4'hA` | `JZ Addr` | `01` if `Z=1`, else `00` | `0` | `0` | `00` | `0` | `0` | `00` | `0` | `0` |
| `4'hB` | `HALT` | `10` | `0` | `0` | `00` | `0` | `0` | `00` | `0` | `1` |

*`pc_sel`: `00` = `PC + 1`, `01` = jump target (`instr[11:4]`), `10` = hold (`HALT`).*

## 4. Test Program Trace (`memory/program.hex`)

| Addr | Assembly | 16-bit Hex | Operation |
| :---: | :--- | :---: | :--- |
| `0x00` | `LOADI R0, 0` | `0000` | Initialize accumulator `R0 = 0` |
| `0x01` | `LOADI R1, 10` | `0428` | Initialize loop counter `R1 = 10` |
| `0x02` | `ADD R0, R0, R1` | `4040` | `R0 = R0 + R1` |
| `0x03` | `ADDI R1, 255` | `57FC` | Decrement `R1` mod 256 (`-1`), update `Z` |
| `0x04` | `JZ END` (`0x06`) | `A060` | Exit loop when `Z == 1` |
| `0x05` | `JMP LOOP` (`0x02`) | `9020` | Repeat loop |
| `0x06` | `HALT` | `B000` | Stop execution (`R0 = 55 / 0x37`) |

## 5. How to Run (Icarus Verilog & GTKWave)
Run from inside `week3/`:

```bash
mkdir -p simulation
iverilog -o cpu.out rtl/*.v testbench/tb_cpu_top.v && vvp cpu.out
gtkwave simulation/cpu_top.vcd &
```

*(In EDA Playground, paste all 7 RTL modules into `design.sv`, `tb_cpu_top.v` into `testbench.sv`, add `program.hex` as an extra tab with `HEX_FILE = "program.hex"`, and enable **Open EPWave after run**.)*

## 6. Verification Results & Waveform

![CPU Top-Level Simulation Waveform](screenshots/cpu_top_wave.png)

- **Key signals traced:** `clk`, `rst`, `pc_out[7:0]`, `instr_out[15:0]`, `r0_out[7:0]`, `r1_out[7:0]`, `z_flag_out`, and `halted`.
- **Expected final state:** `PC = 0x06` (`INSTR = 0xB000`), `R0 = 55 (0x37)`, `R1 = 0 (0x00)`, `Z = 1`, `halted = 1`.
- **Console check:** `PASS: add_1_to_10 completed ... (R0 = 55 / 0x37)`

## 7. Review Status
- **Score:** **100/100 (Approved)** — `control_unit.v`, `cpu_top.v`, `tb_cpu_top.v`, and waveform traces verified.

## 8. Navigation
[← Week 2](../week2/README.md) · [Repository Root](../README.md) · [Next: Week 4 →](../week4/README.md)
