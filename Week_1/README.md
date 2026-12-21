# 8-bit Mini CPU

## Project Overview
The **8-bit Mini CPU** is a processor design project focused on computer architecture, instruction execution, and digital system design. It implements a custom **12-instruction ISA** supporting arithmetic, logical, data transfer, and program control operations.

The architecture includes a register bank, Arithmetic Logic Unit (ALU), Program Counter (`PC`), Instruction Register (`IR`), separate instruction and data memories (Harvard organization), a 1-bit Zero Flag (`Z`), and a Finite State Machine (FSM) control unit. Execution follows a **multi-cycle model** separating instruction fetch, decode, execute, memory access, and writeback across distinct clock cycles.

## Architecture Specifications

| Parameter | Specification |
| :--- | :--- |
| **Data Width** | 8 bits (`0–255` unsigned / `−128` to `+127` two's complement) |
| **Instruction Width** | 16 bits (fixed) |
| **General-Purpose Registers** | 4 (`R0`–`R3`), 8 bits each |
| **Program Counter (`PC`)** | 8 bits (`0x00`–`0xFF`) |
| **Instruction Register (`IR`)** | 16 bits |
| **Instruction Memory (`IMEM`)** | 256 × 16 bits |
| **Data Memory (`DMEM`)** | 256 × 8 bits |
| **Instruction Set** | 12 instructions (`R`/`I`/`M`/`J` formats) |
| **Execution Model** | Multi-cycle (FSM control) |
| **Status Flag** | 1-bit Zero Flag (`Z`) |

## Week 1 Objectives
* Define a custom 12-instruction ISA with register and flag semantics.
* Specify opcode assignments and 16-bit instruction formats (`R`, `I`, `M`, `J`).
* Define register, immediate, and absolute address encoding with reserved-bit rules.
* Design the multi-cycle CPU datapath and FSM control sequence.
* Document the role and interfaces of each functional unit.
* Hand-write and verify an assembly program (`add_1_to_10.asm`) that sums integers from 1 to 10 (expected result: `R0 = 55 = 0x37`).

## Project Structure (`week1/`)
* [`docs/ISA_Design.md`](docs/ISA_Design.md) — Instruction set architecture, register organization, and Zero Flag behavior.
* [`docs/Instruction_Encoding.md`](docs/Instruction_Encoding.md) — 16-bit formats, opcode assignments, binary examples, and two-pass label resolution.
* [`docs/Datapath_Explanation.md`](docs/Datapath_Explanation.md) — Component specifications, control signals, and multi-cycle FSM states.
* [`diagrams/cpu_datapath.png`](diagrams/cpu_datapath.png) — CPU datapath block diagram.
* [`programs/add_1_to_10.asm`](programs/add_1_to_10.asm) — Assembly program computing `1 + 2 + … + 10 = 55` (`0x37`).

## Expected Outcome
A complete, internally consistent 8-bit processor specification—covering the ISA, binary encoding, datapath diagram, and verified reference assembly program—serving as the blueprint for Verilog HDL RTL implementation, Python assembler development, and simulation in Icarus Verilog and GTKWave in subsequent weeks.
