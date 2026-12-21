# Instruction Set Architecture (ISA)

## 1. Introduction

The Instruction Set Architecture defines the operations supported by the processor and specifies how software instructions are represented and executed.

The proposed CPU uses a custom 12-instruction ISA designed for basic arithmetic, logical operations, data transfer, and program control.

## 2. Register Organisation

The processor contains four general-purpose registers, each 8 bits wide.

| Register | Description |
|---|---|
| R0 | General-purpose register |
| R1 | General-purpose register |
| R2 | General-purpose register |
| R3 | General-purpose register |

All registers support 8-bit data storage and are accessible by the instruction set.

## 3. Instruction Set

| Instruction | Operation | Description |
|---|---|---|
| LOADI | R[d] ← Immediate | Load an immediate value into a register |
| LOAD | R[d] ← MEM[Address] | Load data from memory |
| STORE | MEM[Address] ← R[s] | Store register data into memory |
| MOV | R[d] ← R[s] | Copy data between registers |
| ADD | R[d] ← R[s] + R[t] | Add two register values |
| ADDI | R[d] ← R[d] + Immediate | Add an immediate value |
| SUB | R[d] ← R[s] − R[t] | Subtract two register values |
| AND | R[d] ← R[s] AND R[t] | Perform bitwise AND |
| OR | R[d] ← R[s] OR R[t] | Perform bitwise OR |
| JMP | PC ← Address | Unconditional jump |
| JZ | If R[r] = 0, PC ← Address | Conditional jump if zero |
| HALT | Stop execution | Terminate processor execution |

## 4. Instruction Categories

**Data Transfer**
- LOADI
- LOAD
- STORE
- MOV

**Arithmetic**
- ADD
- ADDI
- SUB

**Logical**
- AND
- OR

**Program Control**
- JMP
- JZ
- HALT

## 5. Status Flag

The processor uses a Zero Flag (Z) to indicate whether the result of an arithmetic operation is zero.

- Z = 1: Result is zero.
- Z = 0: Result is non-zero.

The JZ instruction uses this flag to determine whether a conditional jump should occur.

## 6. Design Considerations

The instruction set is designed to keep the processor architecture simple while supporting basic programming operations.

The use of four general-purpose registers reduces hardware complexity, while the combination of register-based and immediate instructions provides flexibility for arithmetic and data handling.

The ISA will be used as the reference for instruction encoding and datapath implementation.
