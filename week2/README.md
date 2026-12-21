# 8-bit Mini CPU — Week 2: Datapath Blocks & Unit Testing

![Week](https://img.shields.io/badge/Week-2-blue)
![Phase](https://img.shields.io/badge/Phase-RTL%20%26%20Unit%20Tests-informational)
![Simulator](https://img.shields.io/badge/Simulator-Icarus%20Verilog%20%7C%20GTKWave-success)

Standalone Verilog HDL implementations and self-checking unit testbenches for all five datapath blocks, plus 16-bit `.hex` instruction memory loading via `$readmemh`.

---

## 1. Overview
Week 2 implements the five core datapath modules specified in Week 1 and verifies each module independently using self-checking Verilog testbenches and waveform captures.

---

## 2. Directory Structure

```text
week2/
├── README.md
├── rtl/
│   ├── program_counter.v
│   ├── instruction_memory.v
│   ├── register_file.v
│   ├── alu.v
│   └── data_memory.v
├── testbench/
│   ├── tb_program_counter.v
│   ├── tb_instruction_memory.v
│   ├── tb_register_file.v
│   ├── tb_alu.v
│   └── tb_data_memory.v
├── memory/
│   └── program.hex
├── simulation/
│   └── *.vcd
└── screenshots/
    ├── program_counter_test.png
    ├── instruction_memory_test.png
    ├── register_file_test.png
    ├── alu_test.png
    └── data_memory_test.png
```

---

## 3. Deliverables & Key Specs

| Block | RTL File | Testbench | Key Verification Checks | Result |
| :--- | :--- | :--- | :--- | :---: |
| **Program Counter** | `rtl/program_counter.v` | `testbench/tb_program_counter.v` | Reset, `PC + 1`, jump (`0x06`), `HALT` hold | PASS |
| **Instruction Memory** | `rtl/instruction_memory.v` | `testbench/tb_instruction_memory.v` | `$readmemh` load of 16-bit `memory/program.hex` | PASS |
| **Register File** | `rtl/register_file.v` | `testbench/tb_register_file.v` | Reset, write-enable gating, dual-port reads | PASS |
| **ALU** | `rtl/alu.v` | `testbench/tb_alu.v` | `ADD`, `ADDI` wraparound, `SUB`, `AND`, `OR`, `Z` flag | PASS |
| **Data Memory** | `rtl/data_memory.v` | `testbench/tb_data_memory.v` | Zero init, sync write, write-enable gating, async read | PASS |

---

## 4. How to Run / Verify
Run from inside `week2/`:

```bash
mkdir -p simulation
iverilog -o tb_pc.out   rtl/program_counter.v    testbench/tb_program_counter.v    && vvp tb_pc.out
iverilog -o tb_imem.out rtl/instruction_memory.v testbench/tb_instruction_memory.v && vvp tb_imem.out
iverilog -o tb_reg.out  rtl/register_file.v      testbench/tb_register_file.v      && vvp tb_reg.out
iverilog -o tb_alu.out  rtl/alu.v                testbench/tb_alu.v                && vvp tb_alu.out
iverilog -o tb_dmem.out rtl/data_memory.v        testbench/tb_data_memory.v        && vvp tb_dmem.out
```

---

## 5. Verification Results / Waveforms
* **Program Counter:** ![Program Counter](screenshots/program_counter_test.png)
* **Instruction Memory:** ![Instruction Memory](screenshots/instruction_memory_test.png)
* **Register File:** ![Register File](screenshots/register_file_test.png)
* **ALU:** ![ALU](screenshots/alu_test.png)
* **Data Memory:** ![Data Memory](screenshots/data_memory_test.png)

---

## 6. Navigation
[← Week 1](../week1/README.md) · [Repository Root](../README.md) · [Next: Week 3 →](../week3/README.md)
