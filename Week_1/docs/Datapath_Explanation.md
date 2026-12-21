# CPU Datapath Architecture

## 1. Introduction

The datapath is the hardware structure responsible for transferring and processing data during instruction execution.

The proposed 8-bit Mini CPU consists of a Program Counter, instruction memory, Instruction Register, register bank, Arithmetic Logic Unit, data memory, control unit, and Zero Flag.

The processor follows a multi-cycle execution model in which instruction fetching, decoding, execution, and memory operations are performed in separate stages.

## 2. Functional Units

### 2.1 Program Counter (PC)

The Program Counter is an 8-bit register that stores the address of the next instruction to be fetched.

During normal execution, the PC increments by one. For JMP and JZ instructions, the target address is loaded into the PC according to the control signals.

### 2.2 Instruction Memory

Instruction memory stores the program instructions.

- Capacity: 256 instructions
- Word width: 16 bits
- Address width: 8 bits

The Program Counter provides the address required to retrieve an instruction.

### 2.3 Instruction Register (IR)

The Instruction Register is a 16-bit register that stores the currently fetched instruction.

It holds the instruction while the control unit decodes and executes it over subsequent clock cycles.

### 2.4 Register Bank

The register bank contains four general-purpose registers.

- Register count: 4
- Register width: 8 bits
- Register identifiers: R0, R1, R2, R3

It provides source operands to the ALU and stores the results of register-based operations.

### 2.5 Arithmetic Logic Unit (ALU)

The ALU performs arithmetic and logical operations on 8-bit operands.

Supported operations:

- ADD
- ADDI
- SUB
- AND
- OR

The ALU generates an 8-bit result and updates the Zero Flag after arithmetic and logical operations.

### 2.6 Data Memory

Data memory stores program data and intermediate values.

- Capacity: 256 bytes
- Word width: 8 bits
- Address width: 8 bits

LOAD transfers data from memory into a register, while STORE writes register data into memory.

### 2.7 Control Unit

The control unit decodes the opcode stored in the Instruction Register and generates the control signals required for instruction execution.

Its responsibilities include:

- Instruction fetch and decode control.
- Register selection and write enable.
- ALU operation selection.
- Data memory read and write control.
- Program Counter update.
- Instruction Register loading.
- HALT control.

The control unit uses a finite state machine to manage the processor's multi-cycle execution sequence.

### 2.8 Zero Flag

The Zero Flag is a one-bit status register.

It is set when an arithmetic or logical operation produces a zero result. Otherwise, it is cleared.

The JZ instruction checks this flag to determine whether a conditional jump should occur.

## 3. Datapath Operation

The processor performs instruction execution through the following stages.

### 3.1 Instruction Fetch

The Program Counter supplies an address to instruction memory. The fetched 16-bit instruction is loaded into the Instruction Register.

The Program Counter is incremented to the next sequential instruction address.

### 3.2 Instruction Decode

The control unit decodes the opcode and identifies the instruction format.

The register identifiers, immediate values, and memory addresses are extracted from the Instruction Register.

### 3.3 Operand Read

The register bank supplies the required source operands.

Immediate instructions obtain their operands directly from the instruction fields.

### 3.4 Execute

The ALU performs the selected arithmetic or logical operation.

For JMP and JZ instructions, the control unit determines the next Program Counter value.

### 3.5 Memory Access

LOAD and STORE instructions access data memory using the address specified in the M-Type instruction.

### 3.6 Write Back

The ALU result or memory data is written into the selected destination register when required.

The processor then returns to the instruction fetch state unless HALT has been executed.

## 4. Program Counter Control

The Program Counter supports three primary operations:

- Sequential execution: PC ← PC + 1.
- Unconditional branch: PC ← Address.
- Conditional branch: PC ← Address when Z = 1.

A control mechanism selects the appropriate next address based on the current instruction and processor state.

## 5. Multi-Cycle Control Sequence

| State | Operation |
|---|---|
| FETCH | Read instruction memory and load IR |
| DECODE | Decode opcode and identify operands |
| EXECUTE | Perform ALU or control operation |
| MEMORY | Perform LOAD or STORE when required |
| WRITEBACK | Update destination register when required |
| HALT | Stop normal instruction execution |

The control unit determines which states are required for each instruction.

## 6. Architectural Specifications

| Component | Specification |
|---|---|
| Program Counter | 8-bit |
| Instruction Register | 16-bit |
| Register Bank | 4 × 8-bit |
| ALU | 8-bit |
| Instruction Memory | 256 × 16-bit |
| Data Memory | 256 × 8-bit |
| Zero Flag | 1-bit |
| Control Unit | Finite State Machine |

## 7. Design Objective

The datapath provides the hardware structure required to execute the defined instruction set.

The multi-cycle organisation allows the processor to reuse functional units across different execution stages, keeping the hardware design relatively compact and suitable for Verilog RTL implementation.
