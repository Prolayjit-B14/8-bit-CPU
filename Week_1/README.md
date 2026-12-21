# 8-bit Mini CPU – Week 1

## Project Overview

The 8-bit Mini CPU is a simple processor designed to understand the fundamental concepts of computer architecture and digital system design.

The project involves defining a custom Instruction Set Architecture (ISA), designing instruction formats, and developing the processor's datapath.

The processor will use an 8-bit data architecture with a custom instruction set and a 16-bit instruction format. It is intended to execute basic arithmetic, logical, data transfer, and control flow operations.

## Architecture Specifications

| Parameter | Specification |
|---|---|
| Data Width | 8-bit |
| Instruction Width | 16-bit |
| General-Purpose Registers | 4 |
| Register Width | 8-bit |
| Program Counter | 8-bit |
| Data Memory | 256 × 8-bit |
| Instruction Memory | 256 × 16-bit |
| Instruction Count | 12 |

## Week 1 Objectives

- Define the instruction set architecture.
- Design instruction formats and opcode assignments.
- Identify the processor's major functional units.
- Develop the CPU datapath architecture.
- Write an assembly program to calculate the sum of integers from 1 to 10.

## Project Structure

- `docs/ISA_Design.md` – Instruction set and operations.
- `docs/Instruction_Encoding.md` – Instruction formats and opcode allocation.
- `docs/Datapath_Explanation.md` – Processor architecture and datapath.

## Expected Outcome

A documented processor architecture with a defined instruction set, instruction encoding, datapath design, and a sample assembly program.

The architecture will serve as the foundation for RTL implementation and simulation in the following stages.
