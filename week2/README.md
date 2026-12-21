# 8-bit Mini CPU — Week 2: Datapath Blocks & Unit Testing

This week implements all five standalone datapath modules in Verilog HDL following the Week 1 specification, verifies each module independently with self-checking testbenches, and loads 16-bit machine code into instruction memory using `$readmemh`.

## 1. Overview & Hardware Specs
- **Data width:** 8 bits (`0–255` unsigned / `−128` to `+127` two's complement)
- **Instruction width:** 16 bits (fixed)
- **Registers:** 4 × 8-bit (`R0`–`R3`)
- **Program Counter (`PC`):** 8-bit (`0x00`–`0xFF`)
- **Instruction Memory (`IMEM`):** 256 × 16-bit ROM, combinational read, loaded via `$readmemh`
- **Data Memory (`DMEM`):** 256 × 8-bit RAM, combinational read, synchronous write on `posedge clk`
- **Status Flag:** 1-bit combinational `z_flag` driven by the ALU (`result == 8'h00`)

## 2. Folder Structure

```text
week2/
├── README.md
├── rtl/
│   ├── program_counter.v         # 8-bit PC (reset, PC+1, jump, hold)
│   ├── instruction_memory.v      # 256x16 ROM with $readmemh
│   ├── register_file.v           # 4x8 register bank (2R / 1W)
│   ├── alu.v                     # 8-bit ALU + Zero flag
│   └── data_memory.v             # 256x8 RAM (sync write / async read)
├── testbench/
│   ├── tb_program_counter.v
│   ├── tb_instruction_memory.v
│   ├── tb_register_file.v
│   ├── tb_alu.v
│   └── tb_data_memory.v
├── memory/
│   └── program.hex               # 7-word 16-bit add_1_to_10 machine code
├── simulation/
│   ├── program_counter.vcd
│   ├── instruction_memory.vcd
│   ├── register_file.vcd
│   ├── alu.vcd
│   └── data_memory.vcd
└── screenshots/
    ├── program_counter_test.png
    ├── instruction_memory_test.png
    ├── register_file_test.png
    ├── alu_test.png
    └── data_memory_test.png
```

## 3. RTL Module Summary

| Block | RTL File | Testbench | Key Behavior Verified | Result |
| :--- | :--- | :--- | :--- | :---: |
| **Program Counter** | [`rtl/program_counter.v`](rtl/program_counter.v) | [`testbench/tb_program_counter.v`](testbench/tb_program_counter.v) | Reset to `0x00`, `PC + 1`, jump (`0x06`), `HALT` hold | PASS |
| **Instruction Memory** | [`rtl/instruction_memory.v`](rtl/instruction_memory.v) | [`testbench/tb_instruction_memory.v`](testbench/tb_instruction_memory.v) | `$readmemh` load of `memory/program.hex` (`0x00`–`0x06`), `0x0000` default | PASS |
| **Register File** | [`rtl/register_file.v`](rtl/register_file.v) | [`testbench/tb_register_file.v`](testbench/tb_register_file.v) | Reset clear, write-enable gating, simultaneous dual-port reads (`rs`, `rt`) | PASS |
| **ALU** | [`rtl/alu.v`](rtl/alu.v) | [`testbench/tb_alu.v`](testbench/tb_alu.v) | `ADD`, `ADDI` wraparound (`1 + 255 = 0, Z = 1`), `SUB`, `AND`, `OR` | PASS |
| **Data Memory** | [`rtl/data_memory.v`](rtl/data_memory.v) | [`testbench/tb_data_memory.v`](testbench/tb_data_memory.v) | Zero initialization, sync write, write-enable gating, async read | PASS |

## 4. Memory Initialization (`memory/program.hex`)
16-bit machine code for `add_1_to_10.asm` loaded via `$readmemh`:

```text
0000
0428
4040
57FC
A060
9020
B000
```

## 5. How to Run (Icarus Verilog & GTKWave)
Run from inside `week2/`:

```bash
mkdir -p simulation

iverilog -o tb_pc.out   rtl/program_counter.v    testbench/tb_program_counter.v    && vvp tb_pc.out
iverilog -o tb_imem.out rtl/instruction_memory.v testbench/tb_instruction_memory.v && vvp tb_imem.out
iverilog -o tb_reg.out  rtl/register_file.v      testbench/tb_register_file.v      && vvp tb_reg.out
iverilog -o tb_alu.out  rtl/alu.v                testbench/tb_alu.v                && vvp tb_alu.out
iverilog -o tb_dmem.out rtl/data_memory.v        testbench/tb_data_memory.v        && vvp tb_dmem.out

# Open any waveform in GTKWave
gtkwave simulation/alu.vcd &
```

## 6. Verification Results & Waveforms
All five unit testbenches completed with `0 errors`.

- **Program Counter:** ![Program Counter Waveform](screenshots/program_counter_test.png)
- **Instruction Memory:** ![Instruction Memory Waveform](screenshots/instruction_memory_test.png)
- **Register File:** ![Register File Waveform](screenshots/register_file_test.png)
- **ALU:** ![ALU Waveform](screenshots/alu_test.png)
- **Data Memory:** ![Data Memory Waveform](screenshots/data_memory_test.png)

## 7. Notes & Review Feedback
- Initial review score: **95/100** (all RTL and unit tests approved; reminder to ensure `memory/program.hex` contains 4-digit 16-bit encodings instead of 2-digit byte values).

## 8. Navigation
[← Week 1](../week1/README.md) · [Repository Root](../README.md) · [Next: Week 3 →](../week3/README.md)
