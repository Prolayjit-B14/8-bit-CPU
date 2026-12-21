# 8-bit Mini CPU

![Track](https://img.shields.io/badge/Track-VLSI%20Intermediate-blue)
![Architecture](https://img.shields.io/badge/Architecture-Single--Cycle%20Harvard-informational)
![HDL](https://img.shields.io/badge/HDL-Verilog-orange)
![Simulator](https://img.shields.io/badge/Simulator-Icarus%20Verilog%20%7C%20GTKWave-success)

A custom 8-bit single-cycle Harvard processor with a 12-instruction fixed 16-bit ISA, built from specification through synthesizable Verilog HDL and end-to-end simulation.

---

## 1. Overview
This project implements an 8-bit CPU from the instruction set architecture (ISA) level up to RTL simulation using **Icarus Verilog** and **GTKWave / EPWave**. Separate instruction memory (`IMEM`) and data memory (`DMEM`) allow fetch and data access within a single clock cycle without structural conflicts.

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
└── week3/
    ├── README.md
    ├── rtl/
    ├── testbench/tb_cpu_top.v
    ├── memory/program.hex
    ├── simulation/cpu_top.vcd
    └── screenshots/cpu_top_wave.png
```

---

## 3. Milestone Roadmap

| Week | Title | Deliverable | Status | Link |
| :---: | :--- | :--- | :---: | :--- |
| **Week 1** | Design the Instruction Set | 12-instruction ISA, 16-bit encodings, datapath diagram, `add_1_to_10.asm` | Approved (`100/100`) | [`week1/`](week1/README.md) |
| **Week 2** | Datapath Blocks | 5 Verilog RTL blocks, self-checking unit tests, 16-bit `program.hex` | Complete (`95–100/100`) | [`week2/`](week2/README.md) |
| **Week 3** | Control Unit & First Program | `control_unit.v`, `cpu_top.v`, `tb_cpu_top.v` running `add_1_to_10` (`R0=55`) | In Progress / Ready | [`week3/`](week3/README.md) |
| **Week 4** | Assembler & Demo | Two-pass Python assembler & end-to-end demo | Upcoming | — |

---

## 4. Reference Program (`add_1_to_10.asm`)

Computes `1 + 2 + … + 10 = 55` (`0x37`).

| Addr | Assembly | 16-bit Hex | Operation |
| :---: | :--- | :---: | :--- |
| `0x00` | `LOADI R0, 0` | `0000` | `R0 = 0` |
| `0x01` | `LOADI R1, 10` | `0428` | `R1 = 10` |
| `0x02` | `ADD R0, R0, R1` | `4040` | `R0 = R0 + R1` |
| `0x03` | `ADDI R1, 255` | `57FC` | `R1 = (R1 + 255) mod 256`, sets `Z` |
| `0x04` | `JZ END` (`0x06`) | `A060` | Branch to `0x06` if `Z == 1` |
| `0x05` | `JMP LOOP` (`0x02`) | `9020` | Jump to `0x02` |
| `0x06` | `HALT` | `B000` | Stop (`R0 = 55 / 0x37`) |

---

## 5. Tools & Simulation Setup
* **Ubuntu / WSL:** `sudo apt install iverilog gtkwave yosys`
* **Windows:** OSS CAD Suite (`windows-x64`)
* **macOS:** `brew install icarus-verilog yosys`
* **Browser:** EDA Playground (Icarus Verilog + **Open EPWave after run**)

---

## 6. Verification Summary
* **Week 1:** ISA, encoding tables, datapath schematic, and hand-assembled `add_1_to_10.asm` verified.
* **Week 2:** All 5 standalone datapath unit testbenches pass with `0 errors`.
* **Week 3:** Top-level CPU executes `add_1_to_10.asm` from `memory/program.hex`, halting at `PC = 0x06` with `R0 = 55 (0x37)`, `R1 = 0`, `Z = 1`, `halted = 1`.

---

## 7. Quick Navigation
[Week 1: ISA Design](week1/README.md) · [Week 2: Datapath Blocks](week2/README.md) · [Week 3: Control Unit & CPU Top](week3/README.md)
