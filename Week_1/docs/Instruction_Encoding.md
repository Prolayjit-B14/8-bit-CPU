# Instruction Encoding

## 1. Introduction

The processor uses a fixed-length 16-bit instruction format. Each instruction consists of a 4-bit opcode and additional fields containing register identifiers, immediate values, or memory addresses.

The instruction format is divided into four types: R-Type, I-Type, M-Type, and J-Type.

## 2. R-Type Instruction Format

R-Type instructions are used for register-based arithmetic, logical, and data transfer operations.

| Bit Position | Field | Width |
|---|---|---|
| [15:12] | Opcode | 4 bits |
| [11:10] | Destination Register (RD) | 2 bits |
| [9:8] | Source Register (RS) | 2 bits |
| [7:6] | Source Register (RT) | 2 bits |
| [5:0] | Reserved | 6 bits |

Format:

`OPCODE | RD | RS | RT | RESERVED`

Applicable instructions: MOV, ADD, SUB, AND, OR.

For MOV, the RT field is set to `00` because only one source register is required.

## 3. I-Type Instruction Format

I-Type instructions support immediate data operations.

| Bit Position | Field | Width |
|---|---|---|
| [15:12] | Opcode | 4 bits |
| [11:10] | Destination Register (RD) | 2 bits |
| [9:2] | Immediate Value | 8 bits |
| [1:0] | Reserved | 2 bits |

Format:

`OPCODE | RD | IMMEDIATE | RESERVED`

Applicable instructions: LOADI, ADDI.

For LOADI, the immediate value is written directly into the destination register.

For ADDI, the immediate value is added to the current contents of the destination register.

## 4. M-Type Instruction Format

M-Type instructions are used for data memory access.

| Bit Position | Field | Width |
|---|---|---|
| [15:12] | Opcode | 4 bits |
| [11:10] | Register | 2 bits |
| [9:2] | Memory Address | 8 bits |
| [1:0] | Reserved | 2 bits |

Format:

`OPCODE | REGISTER | ADDRESS | RESERVED`

Applicable instructions: LOAD, STORE.

For LOAD, the memory value is transferred into the selected register.

For STORE, the selected register value is written to the specified memory address.

## 5. J-Type Instruction Format

J-Type instructions are used for program control and branching.

| Bit Position | Field | Width |
|---|---|---|
| [15:12] | Opcode | 4 bits |
| [11:4] | Jump Address | 8 bits |
| [3:0] | Reserved | 4 bits |

Format:

`OPCODE | ADDRESS | RESERVED`

Applicable instructions: JMP, JZ, HALT.

JMP loads the specified address into the Program Counter.

JZ loads the specified address only when the Zero Flag is set.

HALT stops processor execution. Its remaining 12 bits are set to zero.

## 6. Opcode Assignment

Each instruction is assigned a unique 4-bit opcode.

| Instruction | Opcode | Format |
|---|---|---|
| LOADI | 0000 | I-Type |
| LOAD | 0001 | M-Type |
| STORE | 0010 | M-Type |
| MOV | 0011 | R-Type |
| ADD | 0100 | R-Type |
| ADDI | 0101 | I-Type |
| SUB | 0110 | R-Type |
| AND | 0111 | R-Type |
| OR | 1000 | R-Type |
| JMP | 1001 | J-Type |
| JZ | 1010 | J-Type |
| HALT | 1011 | J-Type |

Opcode values from `1100` to `1111` are reserved for future expansion.

## 7. Register Encoding

| Register | Binary Encoding |
|---|---|
| R0 | 00 |
| R1 | 01 |
| R2 | 10 |
| R3 | 11 |

## 8. Immediate Value Representation

Immediate operands are 8 bits wide.

Unsigned values range from 0 to 255. Signed values can be represented using 8-bit two's complement, with a range from −128 to +127.

For example:

| Decimal Value | 8-bit Representation |
|---|---|
| 10 | 00001010 |
| 1 | 00000001 |
| 0 | 00000000 |
| −1 | 11111111 |

Arithmetic operations produce 8-bit results. Overflow is discarded, and the result is retained modulo 256.

## 9. Binary Encoding Examples

The following examples demonstrate how assembly instructions are represented in binary.

**Example 1: LOADI R1, 10**

| Field | Binary |
|---|---|
| Opcode | 0000 |
| RD | 01 |
| Immediate | 00001010 |
| Reserved | 00 |

Encoded instruction:

`0000 01 00001010 00`

**Example 2: ADD R0, R0, R1**

| Field | Binary |
|---|---|
| Opcode | 0100 |
| RD | 00 |
| RS | 00 |
| RT | 01 |
| Reserved | 000000 |

Encoded instruction:

`0100 00 00 01 000000`

**Example 3: ADDI R1, 255**

| Field | Binary |
|---|---|
| Opcode | 0101 |
| RD | 01 |
| Immediate | 11111111 |
| Reserved | 00 |

Encoded instruction:

`0101 01 11111111 00`

**Example 4: JZ 6**

| Field | Binary |
|---|---|
| Opcode | 1010 |
| Address | 00000110 |
| Reserved | 0000 |

Encoded instruction:

`1010 00000110 0000`

## 10. Instruction Fetch and Addressing

The Program Counter holds the address of the next instruction in instruction memory.

Each instruction occupies one 16-bit memory location. Under normal execution, the PC increments by one after fetching an instruction.

For JMP and JZ, the target address is loaded directly into the PC.

The instruction address range is 0 to 255, corresponding to the 256 instruction memory locations.

## 11. Design Considerations

The fixed-length format provides a consistent instruction structure. Separate instruction types allow the processor to distinguish between register operations, immediate operations, memory access, and program control.

Reserved bits are set to zero in this version of the architecture and are available for future extensions.
