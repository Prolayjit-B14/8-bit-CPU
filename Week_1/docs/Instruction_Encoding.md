# Instruction Encoding

## 1. Introduction

The processor uses a fixed-length 16-bit instruction format. Each instruction contains a 4-bit opcode and additional fields for register selection, immediate values, or memory addresses.

Four instruction formats are used: R-Type, I-Type, M-Type, and J-Type.

## 2. R-Type Format

R-Type instructions support register-based arithmetic, logical, and data transfer operations.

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

For MOV, RT is set to `00`.

## 3. I-Type Format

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

LOADI transfers the immediate value into the destination register. ADDI adds the immediate value to the current contents of the destination register.

## 4. M-Type Format

M-Type instructions are used for data memory operations.

| Bit Position | Field | Width |
|---|---|---|
| [15:12] | Opcode | 4 bits |
| [11:10] | Register | 2 bits |
| [9:2] | Memory Address | 8 bits |
| [1:0] | Reserved | 2 bits |

Format:

`OPCODE | REGISTER | ADDRESS | RESERVED`

Applicable instructions: LOAD, STORE.

For LOAD, the selected register receives data from the specified memory address.

For STORE, the contents of the selected register are written to the specified memory address.

## 5. J-Type Format

J-Type instructions support program control and branching.

| Bit Position | Field | Width |
|---|---|---|
| [15:12] | Opcode | 4 bits |
| [11:4] | Jump Address | 8 bits |
| [3:0] | Reserved | 4 bits |

Format:

`OPCODE | ADDRESS | RESERVED`

Applicable instructions: JMP, JZ.

Both instructions use an 8-bit absolute instruction address. JMP always changes the Program Counter, whereas JZ changes it only when the Zero Flag is set.

HALT uses the J-Type instruction width, with all remaining bits set to zero.

## 6. Opcode Assignment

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

## 8. Immediate and Address Representation

Immediate values and memory addresses are represented using 8 bits.

Unsigned values range from 0 to 255. Signed arithmetic values use two's complement representation, with a range from −128 to +127.

Examples:

| Decimal | 8-bit Representation |
|---|---|
| 10 | 00001010 |
| 1 | 00000001 |
| 0 | 00000000 |
| −1 | 11111111 |

Arithmetic results are retained as 8-bit values. Overflow is discarded.

## 9. Binary Encoding Examples

### Example 1: LOADI R1, 10

`0000 01 00001010 00`

### Example 2: ADD R0, R0, R1

`0100 00 00 01 000000`

### Example 3: ADDI R1, 255

`0101 01 11111111 00`

### Example 4: STORE R1, 10

`0010 01 00001010 00`

### Example 5: JMP 6

`1001 00000110 0000`

### Example 6: JZ 6

`1010 00000110 0000`

### Example 7: HALT

`1011 00000000 0000`

## 10. Reserved Bits

All reserved fields are set to zero during instruction encoding.

The instruction decoder ignores these fields during normal execution. They are retained for possible future extensions.

## 11. Instruction Addressing

Instruction memory contains 256 locations, each storing one 16-bit instruction.

The Program Counter identifies the instruction address. During normal execution, the PC increments by one after fetching an instruction.

Jump instructions use absolute 8-bit instruction addresses.

### Label Resolution

Assembly labels are converted into instruction memory addresses using a two-pass assembly process.

**Pass 1:** Each instruction is assigned an address starting from `0x00`. Labels are recorded with the address of their corresponding instructions.

**Pass 2:** Label references in JMP and JZ instructions are replaced with their corresponding 8-bit addresses.

For example, if LOOP is at address `0x02` and END is at address `0x06`:

- `JMP LOOP` → `1001 00000010 0000`
- `JZ END` → `1010 00000110 0000`

## 12. Instruction Execution

The multi-cycle processor uses the following execution stages:

1. Fetch: Read the instruction from instruction memory using the Program Counter.
2. Decode: Store and decode the fetched instruction using the Instruction Register.
3. Execute: Perform the required arithmetic, logical, or address calculation operation.
4. Memory Access: Perform a data memory read or write when required.
5. Write Back: Store the result in the destination register when required.

The control unit manages the transitions between these stages and determines the next Program Counter value.
