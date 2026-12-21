# Week 2 – Datapath Blocks

## Objective
Implement and test the individual hardware blocks of the 8-bit Mini CPU using Verilog HDL.

## Modules Implemented
- Register File (4 × 8-bit registers)
- Arithmetic Logic Unit (ALU)
- 8-bit Program Counter
- Instruction Memory (16-bit instruction width)
- Data Memory (8-bit data width)

## Verification
Each module is tested independently using Verilog testbenches.

Simulation is performed using Icarus Verilog, with GTKWave used to inspect waveforms.

## Memory Initialization
Memory contents are initialized from `.hex` files using `$readmemh`.

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave

## Learning Outcomes
- Understanding register-file implementation.
- Modeling instruction and data memories.
- Implementing basic ALU operations.
- Understanding program-counter operation.
- Writing testbenches and verifying RTL modules.

## Status
In Progress
