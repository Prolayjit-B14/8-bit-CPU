# 8-bit Mini CPU — Week 1: ISA & Datapath Design

## 1. Architecture Overview
* **Architecture:** Single-cycle Harvard (separate instruction ROM and data RAM)
* **Data width:** 8-bit (`0–255` unsigned / `-128` to `+127` signed)
* **Instruction width:** 16-bit fixed (`[15:0]`)
* **Program Counter (`PC`):** 8-bit (`0x00`–`0xFF`, up to 256 instructions)
* **Instruction Memory (`imem`):** 256 × 16-bit ROM
* **Data Memory (`dmem`):** 256 × 8-bit RAM (async read, sync write)
* **Register File (`regfile`):** 4 × 8-bit registers (`R0`–`R3`)
* **Flags:** `Z` (Zero) and `C` (Carry/Borrow), updated by ALU instructions

## 2. Instruction Encoding (16-bit Fixed)

| Bits | `[15:12]` (4 bits) | `[11:10]` (2 bits) | `[9:8]` (2 bits) | `[7:0]` (8 bits) |
| :--- | :---: | :---: | :---: | :---: |
| **Field** | `opcode` | `Rd` (dest / ALU A) | `Rs` (source / ALU B) | `imm` / `addr` |

Register codes: `00` = `R0`, `01` = `R1`, `10` = `R2`, `11` = `R3`. Unused bits are `0`.

## 3. Instruction Set Architecture (11 Instructions)

| Opcode | Hex | Mnemonic | Operation | Flags |
| :---: | :---: | :--- | :--- | :---: |
| `0000` | `0` | `NOP` | No operation (`PC ← PC + 1`) | — |
| `0001` | `1` | `MOVI Rd, #imm` | `Rd ← imm` | — |
| `0010` | `2` | `ADD Rd, Rs` | `Rd ← Rd + Rs` | `Z, C` |
| `0011` | `3` | `SUB Rd, Rs` | `Rd ← Rd - Rs` | `Z, C` |
| `0100` | `4` | `AND Rd, Rs` | `Rd ← Rd & Rs` | `Z` |
| `0101` | `5` | `OR Rd, Rs` | `Rd ← Rd \| Rs` | `Z` |
| `0110` | `6` | `LOAD Rd, [addr]` | `Rd ← dmem[addr]` | — |
| `0111` | `7` | `STORE Rs, [addr]` | `dmem[addr] ← Rs` | — |
| `1000` | `8` | `JMP addr` | `PC ← addr` | — |
| `1001` | `9` | `JZ addr` | `if (Z) PC ← addr; else PC ← PC + 1` | — |
| `1111` | `F` | `HALT` | `PC ← PC` (freeze CPU) | — |

## 4. Datapath Diagram
![8-bit Mini CPU Datapath](datapath.png)

* **Solid lines** represent the 8-bit/16-bit data buses.
* **Dashed lines** represent control signals (`pc_sel`, `reg_write`, `alu_op`, `flag_we`, `mem_write`, `wb_sel`) and the `Z` flag feedback to the Control Unit.

## 5. Hand-Written Test Program (`sum_1_to_10.asm`)
Computes `1 + 2 + ... + 10 = 55` (`0x37`) and stores it at `dmem[0x10]`.

| Addr | Assembly | Binary (`op \| Rd \| Rs \| imm/addr`) | Hex |
| :---: | :--- | :--- | :---: |
| `0x00` | `MOVI R0, #0` | `0001 00 00 00000000` | `1000` |
| `0x01` | `MOVI R1, #10` | `0001 01 00 00001010` | `140A` |
| `0x02` | `MOVI R2, #1` | `0001 10 00 00000001` | `1801` |
| `0x03` | `ADD R0, R1` | `0010 00 01 00000000` | `2100` |
| `0x04` | `SUB R1, R2` | `0011 01 10 00000000` | `3600` |
| `0x05` | `JZ 0x07` | `1001 00 00 00000111` | `9007` |
| `0x06` | `JMP 0x03` | `1000 00 00 00000011` | `8003` |
| `0x07` | `STORE R0, [0x10]` | `0111 00 00 00010000` | `7010` |
| `0x08` | `HALT` | `1111 00 00 00000000` | `F000` |

**Result:** After 10 iterations, `R0 = 0x37` (55), `R1 = 0`, `Z = 1`, `JZ 0x07` triggers, `dmem[0x10]` stores `0x37`, and the CPU halts at `0x08`.
