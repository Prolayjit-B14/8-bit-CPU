# 8-bit Mini CPU

## Project Overview

The 8-bit Mini CPU is a processor design project focused on understanding computer architecture, instruction execution, and digital system design.

The processor uses a custom Instruction Set Architecture (ISA) with 12 instructions supporting arithmetic, logical, data transfer, and program control operations.

The architecture consists of a register bank, Arithmetic Logic Unit (ALU), Program Counter, Instruction Register, instruction memory, data memory, and control unit.

The processor follows a multi-cycle execution model, where instruction fetching, decoding, execution, and memory operations are performed in separate stages.

## Architecture Specifications

| Parameter | Specification |
|---|---|
| Data Width | 8 bits |
| Instruction Width | 16 bits |
| General-Purpose Registers | 4 |
| Register Width | 8 bits |
| Program Counter | 8 bits |
| Instruction Register | 16 bits |
| Instruction Memory | 256 × 16 bits |
| Data Memory | 256 × 8 bits |
| Instruction Set | 12 instructions |
| Execution Model | Multi-cycle |
| Status Flag | Zero Flag |

## Week 1 Objectives

- Define a custom instruction set with 12 instructions.
- Specify opcode assignments and instruction formats.
- Define register, immediate, and address encoding.
- Design the CPU datapath architecture.
- Understand the role of each functional unit.
- Write an assembly program to calculate the sum of integers from 1 to 10.

## Project Structure

- `docs/ISA_Design.md` – Instruction set architecture and instruction operations.
- `docs/Instruction_Encoding.md` – Instruction formats, opcode assignments, and binary encoding.
- `docs/Datapath_Explanation.md` – Processor architecture and datapath operation.
- `diagrams/cpu_datapath.png` – CPU datapath diagram.
- `programs/add_1_to_10.asm` – Assembly program for calculating the sum of integers from 1 to 10.

## Expected Outcome

A documented 8-bit processor architecture with a defined instruction set, instruction encoding, datapath design, and a sample assembly program.

The architecture will serve as the foundation for RTL implementation and functional verification using Verilog HDL in the subsequent stages.
