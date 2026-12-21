# 8-bit Mini CPU

![Track](https://img.shields.io/badge/Track-VLSI%20Intermediate-blue)
![Architecture](https://img.shields.io/badge/Architecture-Single--Cycle%20Harvard-informational)
![HDL](https://img.shields.io/badge/HDL-Verilog-orange)
![Tools](https://img.shields.io/badge/Tools-Python%20%7C%20Icarus%20Verilog%20%7C%20GTKWave-success)

A custom 8-bit single-cycle Harvard processor with a 12-instruction fixed 16-bit ISA, built from specification through synthesizable Verilog HDL, a two-pass Python assembler, and end-to-end simulation.

---

## 1. Overview
This project implements an 8-bit CPU from the instruction set architecture (ISA) level up to RTL simulation using **Icarus Verilog**, **GTKWave / EPWave**, and a custom **two-pass Python assembler**. Separate instruction memory (`IMEM`) and data memory (`DMEM`) allow fetch and data access within a single clock cycle without structural conflicts.

| Parameter | Specification |
| :--- | :--- |
| **Execution Model** | Single-cycle (combinational control) |
| **Memory Organization** | Harvard (`IMEM` ROM + `DMEM` RAM) |
| **Data Width** | 8 bits (`0–255` unsigned / `−128` to `+127` signed) |
| **Instruction Width** | 16 bits (fixed) |
| **Registers** | 4 × 8-bit (`R0`–`R3`) |
| **Program Counter (`PC`)** | 8 bits (`0x00`–`0xFF`) |
| **Instruction Memory (`IMEM`)** | 256 × 16-bit (loaded via `$readmemh`) |
| **Data Memory (`DMEM`)** | 256 × 8-bit (async read, sync write) |
| **Status Flag** | 1-bit Zero Flag (`Z`) |

---

## 2. Repository Structure

```text
.
├── README.md
├── week1/
│   ├── README.md
│   ├── diagrams/cpu_datapath.png
│   ├── docs/
│   │   ├── ISA_Design.md
│   │   ├── Instruction_Encoding.md
│   │   └── Datapath_Explanation.md
│   └── programs/add_1_to_10.asm
├── week2/
│   ├── README.md
│   ├── rtl/
│   ├── testbench/
│   ├── memory/program.hex
│   ├── simulation/*.vcd
│   └── screenshots/*.png
├── week3/
│   ├── README.md
│   ├── rtl/
│   ├── testbench/tb_cpu_top.v
│   ├── memory/program.hex
│   ├── simulation/cpu_top.vcd
│   └── screenshots/cpu_top_wave.png
└── week4/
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
    ├── testbench/tb_cpu_top.v
    ├── simulation/*.vcd
    └── screenshots/*.png
```

---

## 3. Milestone Roadmap

| Week | Title | Deliverable | Status | Link |
| :---: | :--- | :--- | :---: | :--- |
| **Week 1** | Design the Instruction Set | 12-instruction ISA, 16-bit encodings, datapath diagram, `add_1_to_10.asm` | Approved (`100/100`) | [`week1/`](week1/README.md) |
| **Week 2** | Datapath Blocks | 5 Verilog RTL blocks, self-checking unit tests, 16-bit `program.hex` | Approved (`95/100`) | [`week2/`](week2/README.md) |
| **Week 3** | Control Unit & First Program | `control_unit.v`, `cpu_top.v`, `tb_cpu_top.v` running `add_1_to_10` (`R0=55`) | Approved (`100/100`) | [`week3/`](week3/README.md) |
| **Week 4** | Assembler & Demo | Two-pass Python assembler (`assembler/assembler.py`), 3 assembled programs, waveforms & demo | Ready for Review | [`week4/`](week4/README.md) |

---

## 4. Assembled Programs (`week4/`)

All programs are written in custom assembly (`week4/programs/`) and compiled into 16-bit `$readmemh` machine code (`week4/memory/`) using `week4/assembler/assembler.py`:

| Program | Source File | Hex File | Halt `PC` | Expected Final `R0` | Status |
| :--- | :--- | :--- | :---: | :---: | :---: |
| **Sum `1..10`** | `week4/programs/add_1_to_10.asm` | `week4/memory/add_1_to_10.hex` | `0x06` | `55 (0x37)` | PASS |
| **Multiply `6 × 7`** | `week4/programs/multiply.asm` | `week4/memory/multiply.hex` | `0x08` | `42 (0x2A)` | PASS |
| **Logic & Memory Check** | `week4/programs/max_of_two.asm` | `week4/memory/max_of_two.hex` | `0x0A` | `99 (0x63)` | PASS |

---

## 5. Tools & Simulation Setup
- **Ubuntu / WSL:** `sudo apt install iverilog gtkwave yosys`
- **Windows:** OSS CAD Suite (`windows-x64`)
- **macOS:** `brew install icarus-verilog yosys`
- **Browser:** EDA Playground (Icarus Verilog + **Open EPWave after run**)
- **Assembler:** Python 3 (`week4/assembler/assembler.py`)

---

## 6. Verification Summary
- **Week 1:** ISA, encoding tables, datapath schematic, and hand-assembled `add_1_to_10.asm` approved (`100/100`).
- **Week 2:** All 5 standalone datapath unit testbenches pass with `0 errors` (`95/100`).
- **Week 3:** Top-level CPU executes `add_1_to_10.asm` from `memory/program.hex`, halting at `PC = 0x06` with `R0 = 55 (0x37)`, `R1 = 0`, `Z = 1`, `halted = 1` (`100/100`).
- **Week 4:** Two-pass Python assembler generates `.hex` images for `add_1_to_10`, `multiply` (`R0 = 42 / 0x2A`), and `max_of_two` (`R0 = 99 / 0x63`), verified in RTL simulation.

---

## 7. Quick Navigation
[Week 1: ISA Design](week1/README.md) · [Week 2: Datapath Blocks](week2/README.md) · [Week 3: Control Unit & CPU Top](week3/README.md) · [Week 4: Assembler & Demo](week4/README.md)
