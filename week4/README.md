# 8-bit Mini CPU — Week 4: Two-Pass Python Assembler & Demo

![Week](https://img.shields.io/badge/Week-4-blue)
![Phase](https://img.shields.io/badge/Phase-Assembler%20%26%20Demo-informational)
![Tools](https://img.shields.io/badge/Tools-Python%20%7C%20Icarus%20Verilog%20%7C%20GTKWave-success)

A two-pass Python assembler (`assembler.py`) that compiles custom `.asm` programs with symbolic labels into 16-bit `$readmemh`-compatible `.hex` files, demonstrated across three programs running on the 8-bit single-cycle Harvard Mini CPU.

---

## 1. Overview
Week 4 completes the hardware-software toolchain for the **8-bit Mini CPU**. `assembler.py` parses assembly source code, builds a symbol table for labels in Pass 1, encodes R/I/M/J-type 16-bit machine words in Pass 2, and writes `.hex` files loaded directly into `instruction_memory.v` via `$readmemh`.

---

## 2. Directory Structure

```text
week4/
├── README.md
├── assembler.py
├── programs/
│   ├── add_1_to_10.asm
│   ├── multiply.asm
│   └── max_of_two.asm
├── memory/
│   ├── add_1_to_10.hex
│   ├── multiply.hex
│   └── max_of_two.hex
├── rtl/
├── testbench/tb_cpu_top.v
├── simulation/*.vcd
└── screenshots/*.png
```

---

## 3. How to Run / Verify

```bash
# Assemble
python3 assembler.py programs/add_1_to_10.asm memory/add_1_to_10.hex
python3 assembler.py programs/multiply.asm    memory/multiply.hex
python3 assembler.py programs/max_of_two.asm  memory/max_of_two.hex

# Simulate
iverilog -o sim.out -Ptb_cpu_top.HEX_FILE=\"memory/multiply.hex\" rtl/*.v testbench/tb_cpu_top.v && vvp sim.out
```

---

## 4. Verification Results

| Program | File | Expected Final `R0` | Status |
| :--- | :--- | :---: | :---: |
| Sum `1..10` | `programs/add_1_to_10.asm` | `55 (0x37)` | PASS |
| Multiply `6 × 7` | `programs/multiply.asm` | `42 (0x2A)` | PASS |
| Logic & Memory Check | `programs/max_of_two.asm` | `99 (0x63)` | PASS |

---

## 5. Waveforms & Demo Video
* **Multiply (`6 × 7 = 42`) Waveform:** ![Multiply Waveform](screenshots/multiply_wave.png)
* **Logic & Memory Check Waveform:** ![Logic & Memory Waveform](screenshots/max_of_two_wave.png)
* **Demo Video:** *(paste your YouTube unlisted / Google Drive link here)*

---

## 6. Navigation
[← Week 3](../week3/README.md) · [Repository Root](../README.md)
