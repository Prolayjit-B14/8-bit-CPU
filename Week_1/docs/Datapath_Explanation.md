# CPU Datapath Architecture

## 1. Introduction

The datapath is the part of a processor responsible for processing data and executing instructions.

The proposed 8-bit Mini CPU consists of a register bank, Arithmetic Logic Unit (ALU), Program Counter, instruction memory, data memory, instruction decoder, and control unit.

These components work together to fetch, decode, and execute instructions.

## 2. Main Functional Units

### 2.1 Program Counter (PC)

The Program Counter is an 8-bit register that stores the address of the next instruction to be executed.

Under normal operation, the PC increments by one after each instruction fetch. For jump instructions, it loads the specified target address.

### 2.2 Instruction Memory

Instruction memory stores the program instructions.

- Width: 16 bits
- Address width: 8 bits
- Capacity: 256 instructions

The Program Counter provides the address used to retrieve the next instruction.

### 2.3 Instruction Register (IR)

The Instruction Register stores the currently fetched 16-bit instruction.

Its contents are passed to the instruction decoder for opcode and operand identification.

### 2.4 Register Bank

The register bank contains four general-purpose registers.

- Number of registers: 4
- Register width: 8 bits
- Register identifiers: R0–R3

It stores operands and intermediate results required during instruction execution.

### 2.5 Arithmetic Logic Unit (ALU)

The ALU performs arithmetic and logical operations.

Supported operations include:

- Addition
- Subtraction
- Bitwise AND
- Bitwise OR

The ALU produces an 8-bit result and updates the Zero Flag when the result is zero.

### 2.6 Data Memory

Data memory stores values used by the program.

- Data width: 8 bits
- Address width: 8 bits
- Capacity: 256 bytes

LOAD reads data from memory into a register, while STORE writes register data into memory.

### 2.7 Control Unit

The control unit decodes the instruction opcode and generates the control signals required to operate the processor.

It controls register selection, ALU operations, memory access, register write enable, and Program Counter updates.

### 2.8 Zero Flag

The Zero Flag is a one-bit status register.

It is set to 1 when the result of an arithmetic or logical operation is zero. Otherwise, it is cleared to 0.

The JZ instruction uses this flag to perform conditional branching.

## 3. Instruction Execution Cycle

The processor executes instructions through the following stages:

1. Instruction Fetch
2. Instruction Decode
3. Operand Read
4. Execute
5. Memory Access, when required
6. Write Back, when required

The cycle repeats until the HALT instruction is executed.

## 4. Datapath Operation

During instruction execution, the Program Counter selects an instruction from instruction memory. The fetched instruction is stored in the Instruction Register and decoded by the control unit.

The register bank supplies the required operands to the ALU. Depending on the instruction, the ALU performs the specified operation or the processor accesses data memory.

The result is written back to the destination register when required. The Program Counter is then updated to continue normal execution or transfer control to a jump address.

## 5. Architectural Summary

| Component | Specification |
|---|---|
| Program Counter | 8-bit |
| Instruction Register | 16-bit |
| Register Bank | 4 × 8-bit |
| ALU | 8-bit |
| Instruction Memory | 256 × 16-bit |
| Data Memory | 256 × 8-bit |
| Zero Flag | 1-bit |
| Control Unit | Instruction decoder and control logic |

## 6. Design Objective

The datapath is designed to provide a simple and modular processor architecture.

Each functional unit has a defined responsibility, making the design suitable for implementation using Verilog HDL and subsequent functional simulation.
