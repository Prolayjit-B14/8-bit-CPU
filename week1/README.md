# 8-bit Mini CPU — Week 1: ISA Design & Datapath Specification

This week defines the complete hardware–software contract for my custom 8-bit single-cycle Harvard Mini CPU before writing any Verilog. Every RTL module, testbench, and assembler script in Weeks 2–4 follows the bit widths, opcodes, register encodings, and control signals documented here.

## 1. Overview & Design Goals
- **Architecture:** Single-cycle Harvard processor (separate `IMEM` and `DMEM` so instruction fetch and data access happen in the same clock cycle without structural hazards).
- **Instruction Width:** Fixed 16-bit (`[15:0]`) to keep decoding simple and uniform.
- **Data Width:** 8-bit (`0–255` unsigned / `−128` to `+127` two's complement).
- **Register Bank:** Four general-purpose 8-bit registers (`R0`–`R3`), addressed using 2 bits (`00`–`11`).
- **Status Flag:** Single 1-bit Zero Flag (`Z`), updated on arithmetic and logical instructions (`ADD`, `ADDI`, `SUB`, `AND`, `OR`).

## 2. Folder Structure

```text
week1/
├── README.md
├── diagrams/
│   └── cpu_datapath.png          # Full single-cycle datapath diagram
├── docs/
│   ├── ISA_Design.md             # 12-instruction table, registers, Z flag rules
│   ├── Instruction_Encoding.md   # R/I/M/J-type bit layouts & two-pass label rules
│   └── Datapath_Explanation.md   # Block-by-block walkthrough & control signals
└── programs/
    └── add_1_to_10.asm           # Hand-written sum 1..10 program (R0 = 55 / 0x37)
```

## 3. Instruction Set Architecture (12 Instructions)

| Opcode | Hex | Mnemonic | Format | Operation | Updates `Z` | Description |
| :---: | :---: | :--- | :---: | :--- | :---: | :--- |
| `0000` | `0` | `LOADI RD, Imm` | I-Type | `R[d] ← Imm` | No | Load 8-bit immediate into `R[d]` |
| `0001` | `1` | `LOAD RD, Addr` | M-Type | `R[d] ← DMEM[Addr]` | No | Read byte from data memory into `R[d]` |
| `0010` | `2` | `STORE RS, Addr` | M-Type | `DMEM[Addr] ← R[s]` | No | Write `R[s]` to data memory |
| `0011` | `3` | `MOV RD, RS` | R-Type | `R[d] ← R[s]` | No | Copy `R[s]` to `R[d]` (`RT = 00`) |
| `0100` | `4` | `ADD RD, RS, RT` | R-Type | `R[d] ← R[s] + R[t]` | Yes | Add two registers (mod 256) |
| `0101` | `5` | `ADDI RD, Imm` | I-Type | `R[d] ← R[d] + Imm` | Yes | Add 8-bit immediate to `R[d]` (mod 256) |
| `0110` | `6` | `SUB RD, RS, RT` | R-Type | `R[d] ← R[s] - R[t]` | Yes | Subtract `R[t]` from `R[s]` (mod 256) |
| `0111` | `7` | `AND RD, RS, RT` | R-Type | `R[d] ← R[s] & R[t]` | Yes | Bitwise AND |
| `1000` | `8` | `OR RD, RS, RT` | R-Type | `R[d] ← R[s] \| R[t]` | Yes | Bitwise OR |
| `1001` | `9` | `JMP Addr` | J-Type | `PC ← Addr` | No | Unconditional jump to absolute address |
| `1010` | `A` | `JZ Addr` | J-Type | `if (Z) PC ← Addr` | No | Conditional jump if `Z == 1` |
| `1011` | `B` | `HALT` | J-Type | `PC ← PC` | No | Stop execution (`Addr = 0x00`) |

*Opcodes `1100`–`1111` (`0xC`–`0xF`) are reserved for future instructions.*

## 4. 16-bit Instruction Encoding Formats

| Format | `[15:12]` (4b) | `[11:10]` (2b) | `[9:8]` (2b) | `[7:6]` (2b) | `[5:0]` (6b) | Instructions |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **R-Type** | `OPCODE` | `RD` | `RS` | `RT` | `RESERVED (0)` | `MOV`, `ADD`, `SUB`, `AND`, `OR` |

| Format | `[15:12]` (4b) | `[11:10]` (2b) | `[9:2]` (8b) | `[1:0]` (2b) | Instructions |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **I-Type** | `OPCODE` | `RD` | `IMMEDIATE` | `RESERVED (0)` | `LOADI`, `ADDI` |
| **M-Type** | `OPCODE` | `REG (RD/RS)` | `ADDRESS` | `RESERVED (0)` | `LOAD`, `STORE` |

| Format | `[15:12]` (4b) | `[11:4]` (8b) | `[3:0]` (4b) | Instructions |
| :--- | :---: | :---: | :---: | :--- |
| **J-Type** | `OPCODE` | `ADDRESS` | `RESERVED (0)` | `JMP`, `JZ`, `HALT` |

All reserved bits are set to `0` by the assembler and ignored during decode.

## 5. Reference Program (`programs/add_1_to_10.asm`)
Computes `1 + 2 + … + 10 = 55 (0x37)`. Because the ISA uses unsigned 8-bit wraparound arithmetic, `ADDI R1, 255` (`0xFF`) subtracts `1` modulo 256 and sets `Z = 1` when `R1` reaches `0`.

| Addr | Label | Assembly | 16-bit Hex | Action |
| :---: | :---: | :--- | :---: | :--- |
| `0x00` | — | `LOADI R0, 0` | `0000` | `R0 = 0` (accumulator) |
| `0x01` | — | `LOADI R1, 10` | `0428` | `R1 = 10` (loop counter) |
| `0x02` | `LOOP:` | `ADD R0, R0, R1` | `4040` | `R0 = R0 + R1` |
| `0x03` | — | `ADDI R1, 255` | `57FC` | `R1 = (R1 + 255) mod 256`, updates `Z` |
| `0x04` | — | `JZ END` | `A060` | If `Z == 1`, jump to `0x06` |
| `0x05` | — | `JMP LOOP` | `9020` | Jump to `0x02` |
| `0x06` | `END:` | `HALT` | `B000` | Stop with `R0 = 55 (0x37)` |

## 6. Datapath Diagram

![CPU Datapath Diagram](diagrams/cpu_datapath.png)

- **Solid black lines:** data buses (`PC`, `IMEM`, `Register File`, `ALU`, `DMEM`, and Writeback MUX).
- **Dashed red lines:** control signals (`pc_sel`, `reg_write`, `alu_src`, `alu_op`, `flag_we`, `mem_write`, `wb_sel`) and `Z` flag feedback to the Control Unit.

## 7. Deliverables Summary
- [`docs/ISA_Design.md`](docs/ISA_Design.md) — Complete ISA specification and trade-offs.
- [`docs/Instruction_Encoding.md`](docs/Instruction_Encoding.md) — Bit-field layouts and two-pass label resolution.
- [`docs/Datapath_Explanation.md`](docs/Datapath_Explanation.md) — Single-cycle datapath walkthrough.
- [`diagrams/cpu_datapath.png`](diagrams/cpu_datapath.png) — CPU datapath diagram.
- [`programs/add_1_to_10.asm`](programs/add_1_to_10.asm) — Hand-written reference program.

## 8. Navigation
[← Repository Root](../README.md) · [Next: Week 2 →](../week2/README.md)
