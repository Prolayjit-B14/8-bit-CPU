# Instruction Encoding

## 1. Introduction

The processor uses a fixed 16-bit instruction format. Each instruction contains an opcode and the required register, immediate, or memory address fields.

The 16-bit instruction width allows the CPU to support multiple instruction types while maintaining an 8-bit data architecture.

## 2. Instruction Formats

Four instruction formats are used.

### R-Type: Register Operations

Used for arithmetic, logical, and register transfer instructions.

| Opcode | Destination | Source 1 | Source 2 | Reserved |
|---|---|---|---|---|
| 4 bits | 2 bits | 2 bits | 2 bits | 6 bits |

Format: `OPCODE | RD | RS | RT | RESERVED`

Instructions: ADD, SUB, AND, OR, MOV.

### I-Type: Immediate Operations

Used for loading constants and performing immediate arithmetic.

| Opcode | Destination | Immediate | Reserved |
|---|---|---|---|
| 4 bits | 2 bits | 8 bits | 2 bits |

Format: `OPCODE | RD | IMMEDIATE | RESERVED`

Instructions: LOADI, ADDI.

### M-Type: Memory Operations

Used for transferring data between registers and memory.

| Opcode | Register | Address | Reserved |
|---|---|---|---|
| 4 bits | 2 bits | 8 bits | 2 bits |

Format: `OPCODE | REGISTER | ADDRESS | RESERVED`

Instructions: LOAD, STORE.

### J-Type: Program Control

Used for changing the program execution address.

| Opcode | Address | Reserved |
|---|---|---|
| 4 bits | 8 bits | 4 bits |

Format: `OPCODE | ADDRESS | RESERVED`

Instructions: JMP, JZ, HALT.

For HALT, all remaining bits are set to zero.

## 3. Opcode Assignment

Each instruction is assigned a unique 4-bit opcode.

| Instruction | Opcode |
|---|---|
| LOADI | 0000 |
| LOAD | 0001 |
| STORE | 0010 |
| MOV | 0011 |
| ADD | 0100 |
| ADDI | 0101 |
| SUB | 0110 |
| AND | 0111 |
| OR | 1000 |
| JMP | 1001 |
| JZ | 1010 |
| HALT | 1011 |

The remaining opcode values are reserved for possible future instructions.

## 4. Register Encoding

The two-bit register field identifies one of the four general-purpose registers.

| Register | Binary Encoding |
|---|---|
| R0 | 00 |
| R1 | 01 |
| R2 | 10 |
| R3 | 11 |

## 5. Immediate and Address Representation

Immediate values are represented using 8 bits.

- Unsigned values: 0 to 255.
- Signed values: −128 to +127 using two's complement representation.

For ADDI, negative values can be represented using two's complement. For example, −1 is represented as `11111111`.

Memory addresses and jump addresses are also represented using 8 bits, allowing access to 256 locations.

## 6. Instruction Execution

Each instruction follows the basic processor execution sequence:

1. Fetch: Read the instruction from instruction memory using the Program Counter.
2. Decode: Identify the opcode and extract the required operands.
3. Execute: Perform the specified arithmetic, logical, memory, or control operation.
4. Write Back: Store the result in the destination register when required.
5. Update PC: Move to the next instruction or load a jump address.

The Program Counter normally advances to the next instruction by adding one. Jump instructions modify the Program Counter according to their specified operation.

## 7. Design Considerations

The fixed-length instruction format simplifies instruction fetching and decoding.

Separating instructions into R-Type, I-Type, M-Type, and J-Type formats provides a consistent encoding structure and supports straightforward RTL implementation.
