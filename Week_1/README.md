# 8-bit Mini CPU

## Project Overview
The **8-bit Mini CPU** is a processor design project implementing a custom **12-instruction ISA** supporting arithmetic, logical, data transfer, and control-flow operations.

The processor uses a **single-cycle Harvard architecture** with separate instruction and data memories, four 8-bit general-purpose registers (`R0`–`R3`), an 8-bit ALU, a Zero Flag (`Z`), an 8-bit Program Counter (`PC`), and a combinational Control Unit.

## Architecture Specifications

| Parameter | Specification |
| :--- | :--- |
| **Data Width** | 8 bits (`0–255` unsigned / `−128` to `+127` two's complement) |
| **Instruction Width** | 16 bits (fixed) |
| **General-Purpose Registers** | 4 (`R0`–`R3`), 8 bits each |
| **Program Counter (`PC`)** | 8 bits (`0x00`–`0xFF`) |
| **Instruction Memory (`IMEM`)** | 256 × 16 bits (ROM) |
| **Data Memory (`DMEM`)** | 256 × 8 bits (RAM) |
| **Instruction Set** | 12 instructions (`R`/`I`/`M`/`J` formats) |
| **Execution Model** | Single-cycle (combinational control) |
| **Status Flag** | Zero Flag (`Z`) |

## Datapath Diagram
![8-bit Mini CPU Datapath](diagrams/cpu_datapath.png)

* **Solid lines** represent data buses (`PC`, `IMEM`, `Register File`, `ALU`, `DMEM`, and `Writeback MUX`).
* **Dashed lines** represent control signals (`pc_sel`, `reg_write`, `alu_op`, `flag_we`, `mem_write`, `wb_sel`) and `Z` flag feedback to the Control Unit.

## Project Structure (`week1/`)
* [`docs/ISA_Design.md`](docs/ISA_Design.md) — 12-instruction ISA, register organization, and `Z` flag semantics.
* [`docs/Instruction_Encoding.md`](docs/Instruction_Encoding.md) — 16-bit formats, opcode assignments, binary examples, and label resolution.
* [`docs/Datapath_Explanation.md`](docs/Datapath_Explanation.md) — Single-cycle datapath units, control signals, and execution flow.
* [`diagrams/cpu_datapath.png`](diagrams/cpu_datapath.png) — CPU datapath diagram.
* [`programs/add_1_to_10.asm`](programs/add_1_to_10.asm) — Assembly program summing integers 1 to 10 (expected result: `R0 = 55 = 0x37`).

## Expected Outcome
A complete, internally consistent 8-bit single-cycle CPU specification ready for Verilog HDL RTL implementation, Python assembler development, and Icarus Verilog / GTKWave simulation in Weeks 2–4.
