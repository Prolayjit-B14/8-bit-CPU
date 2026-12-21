# CPU Datapath Architecture

## 1. Introduction

The datapath is the part of a processor responsible for transferring and processing data during instruction execution.

The proposed 8-bit Mini CPU consists of a Program Counter, instruction memory, Instruction Register, register bank, Arithmetic Logic Unit, data memory, control unit, and status flag.

Each component performs a specific function during the instruction execution process.

## 2. Functional Units

### 2.1 Program Counter (PC)

The Program Counter is an 8-bit register that stores the address of the next instruction.

During normal execution, the PC increments by one. For jump instructions, the target address is loaded into the PC.

### 2.2 Instruction Memory

Instruction memory stores the program instructions.

- Capacity: 256 instructions
- Word width: 16 bits
- Address width: 8 bits

The Program Counter provides the address used to fetch the next instruction.

### 2.3 Instruction Register (IR)

The Instruction Register is a 16-bit register that stores the fetched instruction.

Its contents are supplied to the control unit for opcode decoding and operand selection.

### 2.4 Register Bank

The register bank contains four general-purpose registers.

- Register count: 4
- Register width: 8 bits
- Register identifiers: R0, R1, R2, R3

The register bank provides operand values to the ALU and stores the results of register-based operations.

The datapath requires two register read paths and one register write path for register-based arithmetic instructions.

### 2.5 Arithmetic Logic Unit (ALU)

The ALU performs arithmetic and logical operations on 8-bit operands.

Supported operations:

- ADD
- SUB
- AND
- OR

The ALU generates an 8-bit result. The Zero Flag is updated according to the result of arithmetic and logical operations.

### 2.6 Data Memory

Data memory stores program data and intermediate values.

- Capacity: 256 bytes
- Word width: 8 bits
- Address width: 8 bits

LOAD transfers data from memory to a register, while STORE transfers data from a register to memory.

### 2.7 Control Unit

The control unit decodes the opcode stored in the Instruction Register and generates the required control signals.

Its responsibilities include:

- Register selection and write enable.
- ALU operation selection.
- Data memory read and write control.
- Immediate value selection.
- Program Counter update.
- HALT control.

### 2.8 Zero Flag

The Zero Flag is a one-bit status register.

It is set when the result of an arithmetic or logical operation is zero and cleared when the result is non-zero.

The JZ instruction checks this flag to determine whether a conditional jump should occur.

## 3. Datapath Operation

The processor operates through the following sequence:

**1. Instruction Fetch**

The Program Counter supplies an address to instruction memory. The selected 16-bit instruction is loaded into the Instruction Register.

**2. Instruction Decode**

The control unit identifies the opcode and determines the instruction format. Required register identifiers, immediate values, or memory addresses are extracted.

**3. Operand Read**

The register bank provides the required source operands. Immediate instructions obtain their operands directly from the instruction fields.

**4. Execute**

The ALU performs the selected arithmetic or logical operation. For control instructions, the Program Counter control logic determines the next address.

**5. Memory Access**

LOAD and STORE instructions access data memory using the address specified in the instruction.

**6. Write Back**

Results from the ALU or data memory are written into the selected destination register when required.

The processor then continues execution using the updated Program Counter.

## 4. Program Counter Control

The Program Counter supports three operations:

- Sequential execution: PC ← PC + 1.
- Unconditional branch: PC ← Address.
- Conditional branch: PC ← Address when Z = 1.

A selection mechanism determines the next PC value according to the current instruction.

## 5. Architectural Specifications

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

The datapath provides the hardware structure required to execute the defined instruction set.

The modular organisation of the processor allows individual functional units to be developed, tested, and integrated during Verilog RTL implementation.
