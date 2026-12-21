# 8-bit Mini CPU

## Project Overview

The 8-bit Mini CPU is a processor design project focused on understanding basic computer architecture and digital system design.

The processor uses a custom Instruction Set Architecture (ISA) with support for arithmetic, logical, data transfer, and program control operations.

The design includes a register bank, Arithmetic Logic Unit (ALU), Program Counter, instruction memory, data memory, and control unit. The architecture is designed for subsequent RTL implementation and functional simulation using Verilog HDL.

## Architecture Specifications

| Parameter | Specification |
|---|---|
| Data Width | 8 bits |
| Instruction Width | 16 bits |
| General-Purpose Registers | 4 |
| Register Width | 8 bits |
| Program Counter | 8 bits |
| Instruction Memory | 256 × 16 bits |
| Data Memory | 256 × 8 bits |
| Instruction Set | 12 instructions |
| Status Flags | Zero Flag |

## Week 1 Objectives

- Define a custom instruction set with 12 instructions.
- Specify opcode assignments and instruction formats.
- Define register and operand encoding.
- Design the processor datapath.
- Explain the function of each major architectural component.
- Develop an assembly program to calculate the sum of integers from 1 to 10.

## Project Structure

- `docs/ISA_Design.md` – Instruction set architecture and instruction operations.
- `docs/Instruction_Encoding.md` – Instruction formats, opcode allocation and binary examples.
- `docs/Datapath_Explanation.md` – Processor architecture and datapath operation.
- `diagrams/cpu_datapath.mmd` – Datapath diagram source.
- `programs/add_1_to_10.asm` – Assembly program for calculating the sum of integers from 1 to 10.

## Expected Outcome

A documented 8-bit processor architecture with a defined instruction set, instruction encoding, datapath design, and a sample assembly program.

This architecture will serve as the foundation for Verilog RTL development, simulation, and verification in the subsequent stages.
