# 8-bit Mini CPU — Week 4: Two-Pass Python Assembler & Demo

![Week](https://img.shields.io/badge/Week-4-blue)
![Phase](https://img.shields.io/badge/Phase-Assembler%20%26%20Demo-informational)
![Tools](https://img.shields.io/badge/Tools-Python%20%7C%20Icarus%20Verilog%20%7C%20GTKWave-success)

A two-pass Python assembler (`assembler/assembler.py`) that compiles custom `.asm` programs with symbolic labels into 16-bit `$readmemh`-compatible `.hex` files, demonstrated across three programs running on the 8-bit single-cycle Harvard Mini CPU.

---

## 1. Overview
Week 4 completes the hardware-software toolchain for the **8-bit Mini CPU**. `assembler/assembler.py` parses assembly source code, builds a symbol table (`SYMTAB`) for labels in Pass 1, encodes R/I/M/J-type 16-bit machine words in Pass 2, and writes `.hex` files loaded directly into `instruction_memory.v` via `$readmemh`.

---

## 2. Directory Structure

```text
week4/
├── README.md
├── assembler/
│   └── assembler.py
├── programs/
│   ├── add_1_to_10.asm
│   ├── multiply.asm
│   └── max_of_two.asm
├── memory/
│   ├── add_1_to_10.hex
│   ├── multiply.hex
│   └── max_of_two.hex
├── rtl/
│   ├── program_counter.v
│   ├── instruction_memory.v
│   ├── register_file.v
│   ├── alu.v
│   ├── data_memory.v
│   ├── control_unit.v
│   └── cpu_top.v
├── testbench/
│   └── tb_cpu_top.v
├── simulation/
│   └── *.vcd
└── screenshots/
    ├── multiply_wave.png
    └── max_of_two_wave.png
```

---

## 3. Deliverables & Key Specs

| Component | File | Description |
| :--- | :--- | :--- |
| **Two-Pass Assembler** | `assembler/assembler.py` | Strips comments, resolves symbolic labels in Pass 1, outputs 4-digit 16-bit hex in Pass 2 |
| **Reference Program** | `programs/add_1_to_10.asm` → `memory/add_1_to_10.hex` | Sums `1..10` (`R0 = 55 / 0x37`, 7 instructions) |
| **Multiplication Program** | `programs/multiply.asm` → `memory/multiply.hex` | Computes `6 × 7` by repeated addition (`R0 = 42 / 0x2A`, `DMEM[0x10] = 42`, 9 instructions) |
| **Logic & Memory Program** | `programs/max_of_two.asm` → `memory/max_of_two.hex` | Verifies `OR`, `STORE`/`LOAD`, `SUB`, `JZ`, and `HALT` (`R0 = 99 / 0x63`, 11 instructions) |
| **Parameterized Testbench** | `testbench/tb_cpu_top.v` | Accepts `HEX_FILE` and `VCD_FILE` overrides for multi-program simulation |

---

## 4. How to Run / Verify
Run from inside `week4/`:

```bash
mkdir -p simulation screenshots

# 1. Assemble all three programs
python3 assembler/assembler.py programs/add_1_to_10.asm memory/add_1_to_10.hex
python3 assembler/assembler.py programs/multiply.asm    memory/multiply.hex
python3 assembler/assembler.py programs/max_of_two.asm  memory/max_of_two.hex

# 2. Simulate each program with Icarus Verilog
iverilog -o add.out -Ptb_cpu_top.HEX_FILE=\"memory/add_1_to_10.hex\" -Ptb_cpu_top.VCD_FILE=\"simulation/add_1_to_10.vcd\" rtl/*.v testbench/tb_cpu_top.v && vvp add.out
iverilog -o mul.out -Ptb_cpu_top.HEX_FILE=\"memory/multiply.hex\"    -Ptb_cpu_top.VCD_FILE=\"simulation/multiply.vcd\"    rtl/*.v testbench/tb_cpu_top.v && vvp mul.out
iverilog -o max.out -Ptb_cpu_top.HEX_FILE=\"memory/max_of_two.hex\"  -Ptb_cpu_top.VCD_FILE=\"simulation/max_of_two.vcd\"  rtl/*.v testbench/tb_cpu_top.v && vvp max.out
```

---

## 5. Verification Results

| Program | Hex File | Halt `PC` | Expected Final `R0` | Status |
| :--- | :--- | :---: | :---: | :---: |
| **Sum `1..10`** | `memory/add_1_to_10.hex` | `0x06` | `55 (0x37)` | PASS |
| **Multiply `6 × 7`** | `memory/multiply.hex` | `0x08` | `42 (0x2A)` | PASS |
| **Logic & Memory Check** | `memory/max_of_two.hex` | `0x0A` | `99 (0x63)` | PASS |

---

## 6. Waveforms & Demo Video
* **Multiply (`6 × 7 = 42`) Waveform:** ![Multiply Waveform](screenshots/multiply_wave.png)
* **Logic & Memory Check Waveform:** ![Logic & Memory Waveform](screenshots/max_of_two_wave.png)
* **Demo Video:** *(paste your YouTube unlisted / Google Drive link here)*

---

## 7. Navigation
[← Week 3](../week3/README.md) · [Repository Root](../README.md)
