# 8-bit Mini CPU

**Track:** VLSI · Intermediate  
**Goal:** Design a custom 8-bit single-cycle processor with its own instruction set and run programs on it in simulation.

## Outcome
A working 8-bit CPU with registers, an ALU, a program counter, and separate instruction/data memories, verified in simulation running hand-written and assembled programs.

## Architecture Specifications

| Parameter | Specification |
| :--- | :--- |
| **Execution Model** | Single-cycle (combinational control) |
| **Memory Organization** | Harvard (separate `IMEM` and `DMEM`) |
| **Data Width** | 8 bits (`0–255` unsigned / `−128` to `+127` two's complement) |
| **Instruction Width** | 16 bits (fixed) |
| **General-Purpose Registers** | 4 (`R0`–`R3`), 8 bits each |
| **Program Counter (`PC`)** | 8 bits (`0x00`–`0xFF`) |
| **Instruction Memory (`IMEM`)** | 256 × 16 bits (ROM) |
| **Data Memory (`DMEM`)** | 256 × 8 bits (RAM) |
| **Instruction Set** | 12 instructions (`R`/`I`/`M`/`J` formats) |
| **Status Flag** | Zero Flag (`Z`) |

## Datapath Diagram
![8-bit Mini CPU Datapath](week1/diagrams/cpu_datapath.png)

## Tools & Environment
* **HDL:** Verilog
* **Simulation & Waveforms:** Icarus Verilog (`iverilog` / `vvp`), GTKWave
* **Synthesis (optional):** Yosys
* **Assembler:** Python

## Repository Structure

```text
.
├── README.md
└── week1/
    ├── README.md
    ├── diagrams/
    │   └── cpu_datapath.png
    ├── docs/
    │   ├── ISA_Design.md
    │   ├── Instruction_Encoding.md
    │   └── Datapath_Explanation.md
    └── programs/
        └── add_1_to_10.asm
