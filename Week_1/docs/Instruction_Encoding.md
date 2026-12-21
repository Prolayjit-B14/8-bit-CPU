# Instruction Encoding Specification

**Instruction Width:** 16-bit fixed (`[15:0]`)  
**Opcode Width:** 4 bits (`[15:12]`, supporting up to 16 opcodes; 12 assigned, 4 reserved)  

## 1. Format Definitions
Every instruction places its 4-bit opcode in bits `[15:12]`. The remaining 12 bits follow one of four fixed layouts.

### 1.1 R-Type (Register-Register Operations)
Used by: `MOV`, `ADD`, `SUB`, `AND`, `OR`. For `MOV`, the `RT` field is set to `00`.

| Bits | `[15:12]` | `[11:10]` | `[9:8]` | `[7:6]` | `[5:0]` |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Field** | `OPCODE` | `RD` | `RS` | `RT` | `RESERVED` |
| **Width** | 4 bits | 2 bits | 2 bits | 2 bits | 6 bits |

### 1.2 I-Type (Immediate Operations)
Used by: `LOADI`, `ADDI`.

| Bits | `[15:12]` | `[11:10]` | `[9:2]` | `[1:0]` |
| :--- | :---: | :---: | :---: | :---: |
| **Field** | `OPCODE` | `RD` | `IMMEDIATE` | `RESERVED` |
| **Width** | 4 bits | 2 bits | 8 bits | 2 bits |

### 1.3 M-Type (Memory Access Operations)
Used by: `LOAD`, `STORE`. Bits `[11:10]` identify the destination register (`RD`) for `LOAD` and the source register (`RS`) for `STORE`.

| Bits | `[15:12]` | `[11:10]` | `[9:2]` | `[1:0]` |
| :--- | :---: | :---: | :---: | :---: |
| **Field** | `OPCODE` | `REG (RD/RS)` | `ADDRESS` | `RESERVED` |
| **Width** | 4 bits | 2 bits | 8 bits | 2 bits |

### 1.4 J-Type (Control Flow Operations)
Used by: `JMP`, `JZ`, `HALT`. For `HALT`, all non-opcode bits (`[11:0]`) are set to `0`.

| Bits | `[15:12]` | `[11:4]` | `[3:0]` |
| :--- | :---: | :---: | :---: |
| **Field** | `OPCODE` | `ADDRESS` | `RESERVED` |
| **Width** | 4 bits | 8 bits | 4 bits |

## 2. Opcode Assignment

| Opcode | Hex | Instruction | Format | Notes |
| :---: | :---: | :--- | :---: | :--- |
| `0000` | `0` | `LOADI` | I-Type | `RD ← Imm` |
| `0001` | `1` | `LOAD` | M-Type | `RD ← DMEM[Addr]` |
| `0010` | `2` | `STORE` | M-Type | `DMEM[Addr] ← RS` |
| `0011` | `3` | `MOV` | R-Type | `RT = 00` |
| `0100` | `4` | `ADD` | R-Type | Updates `Z` |
| `0101` | `5` | `ADDI` | I-Type | Updates `Z` |
| `0110` | `6` | `SUB` | R-Type | Updates `Z` |
| `0111` | `7` | `AND` | R-Type | Updates `Z` |
| `1000` | `8` | `OR` | R-Type | Updates `Z` |
| `1001` | `9` | `JMP` | J-Type | Absolute address |
| `1010` | `A` | `JZ` | J-Type | Branch if `Z == 1` |
| `1011` | `B` | `HALT` | J-Type | `Addr = 0x00` |
| `1100`–`1111` | `C`–`F` | *Reserved* | — | Future expansion |

## 3. Immediate and Address Representation
* **Unsigned range:** `0` to `255` (`0x00`–`0xFF`).
* **Signed range (two's complement):** `-128` to `+127`.
* **Examples:** `10 → 00001010`, `1 → 00000001`, `0 → 00000000`, `-1 (255) → 11111111`.

## 4. Reserved Bits Policy
All unused/reserved fields are set to `0` during assembly and ignored by the instruction decoder. This guarantees deterministic machine-code output and preserves space for future extensions (e.g., function codes or extra addressing modes).

## 5. Binary Encoding Examples

| Assembly | Format | Binary (`[15:0]`) | Hex |
| :--- | :---: | :--- | :---: |
| `LOADI R1, 10` | I-Type | `0000 01 00001010 00` | `0x0428` |
| `ADD R0, R0, R1` | R-Type | `0100 00 00 01 000000` | `0x4040` |
| `ADDI R1, 255` | I-Type | `0101 01 11111111 00` | `0x57FC` |
| `STORE R1, 10` | M-Type | `0010 01 00001010 00` | `0x2428` |
| `JMP 6` | J-Type | `1001 00000110 0000` | `0x9060` |
| `JZ 6` | J-Type | `1010 00000110 0000` | `0xA060` |
| `HALT` | J-Type | `1011 00000000 0000` | `0xB000` |

## 6. Instruction Addressing and Label Resolution
Instruction memory contains 256 words (`0x00`–`0xFF`), with one 16-bit instruction per address. Branch targets are 8-bit absolute addresses.

## 7. Instruction Execution
The processor executes each instruction in a **single clock cycle**:
1. **Fetch:** `IMEM` outputs the 16-bit instruction addressed by `PC`.
2. **Decode:** The combinational Control Unit decodes `opcode` (`[15:12]`) and sets all control signals.
3. **Execute / Memory:** The ALU computes the result and `DMEM` handles `LOAD`/`STORE` as needed.
4. **Writeback & PC Update:** On the rising clock edge, `R[d]`, `DMEM`, `Z`, and `PC` update simultaneously according to the active control signals.

A two-pass assembler resolves symbolic labels:
1. **Pass 1 (Symbol Table):** Assign sequential addresses starting at `0x00`. Record each label's name with the address of the following instruction.
2. **Pass 2 (Encoding):** Replace label operands in `JMP` and `JZ` with their recorded 8-bit binary addresses.

For example, when `LOOP` resides at `0x02` and `END` resides at `0x06`:
* `JMP LOOP` → `1001 00000010 0000` (`0x9020`)
* `JZ END` → `1010 00000110 0000` (`0xA060`)
