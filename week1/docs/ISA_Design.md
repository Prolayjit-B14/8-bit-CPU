# Instruction Set Architecture (ISA) Specification

**Architecture:** 8-bit Multi-Cycle Mini CPU  
**Word Length:** 8-bit data path, 16-bit fixed instruction width  
**Addressing:** 256-word Instruction Memory, 256-byte Data Memory  

## 1. Overview
This document defines the programmer-visible Instruction Set Architecture (ISA) for the 8-bit Mini CPU. The processor implements a 12-instruction custom ISA supporting register-to-register transfers, immediate loading, direct memory access, arithmetic/logical operations, and conditional/unconditional branching. A fixed 16-bit instruction width was selected to keep the decode logic uniform and avoid multi-byte instruction fetches.

## 2. Register Organization
The register bank provides four 8-bit general-purpose registers (`R0`–`R3`). All four registers are interchangeable and may serve as source or destination operands.

| Register | Encoding | Width | Role |
| :---: | :---: | :---: | :--- |
| `R0` | `00` | 8-bit | General-purpose register |
| `R1` | `01` | 8-bit | General-purpose register |
| `R2` | `10` | 8-bit | General-purpose register |
| `R3` | `11` | 8-bit | General-purpose register |

## 3. Instruction Summary
The table below lists all 12 supported instructions along with their register-transfer semantics and Zero Flag (`Z`) behavior.

| Mnemonic | Category | Operation | Updates `Z` | Description |
| :--- | :--- | :--- | :---: | :--- |
| `LOADI RD, Imm` | Data Transfer | `R[d] ← Imm` | No | Load 8-bit immediate into `R[d]` |
| `LOAD RD, Addr` | Data Transfer | `R[d] ← DMEM[Addr]` | No | Load byte from data memory into `R[d]` |
| `STORE RS, Addr` | Data Transfer | `DMEM[Addr] ← R[s]` | No | Store byte from `R[s]` into data memory |
| `MOV RD, RS` | Data Transfer | `R[d] ← R[s]` | No | Copy contents of `R[s]` into `R[d]` |
| `ADD RD, RS, RT` | Arithmetic | `R[d] ← R[s] + R[t]` | Yes | Add two registers (mod 256) |
| `ADDI RD, Imm` | Arithmetic | `R[d] ← R[d] + Imm` | Yes | Add 8-bit immediate to `R[d]` (mod 256) |
| `SUB RD, RS, RT` | Arithmetic | `R[d] ← R[s] - R[t]` | Yes | Subtract `R[t]` from `R[s]` (mod 256) |
| `AND RD, RS, RT` | Logical | `R[d] ← R[s] & R[t]` | Yes | Bitwise AND |
| `OR RD, RS, RT` | Logical | `R[d] ← R[s] \| R[t]` | Yes | Bitwise OR |
| `JMP Addr` | Control | `PC ← Addr` | No | Unconditional jump to absolute address |
| `JZ Addr` | Control | `if (Z == 1) PC ← Addr` | No | Conditional jump when Zero Flag is set |
| `HALT` | Control | `Stop execution` | No | Freeze FSM in `HALT` state |

## 4. Status Flag Semantics
The processor maintains a single 1-bit status register: the **Zero Flag (`Z`)**.

* `Z = 1` if the 8-bit ALU result equals `8'h00`.
* `Z = 0` if the 8-bit ALU result is non-zero.

Only arithmetic and logical instructions routed through the ALU (`ADD`, `ADDI`, `SUB`, `AND`, `OR`) update `Z`. Data transfer instructions (`LOADI`, `LOAD`, `STORE`, `MOV`) and control instructions (`JMP`, `JZ`, `HALT`) leave `Z` unchanged.

## 5. Arithmetic and Wraparound Notes
All arithmetic operates on 8-bit values modulo 256; carry/borrow bits beyond bit 7 are discarded. Because two's complement addition and unsigned addition are identical at the bit level, adding `255` (`0xFF`, `11111111`) with `ADDI` decrements a register by `1`. When a register decrements from `1` to `0` (`0x01 + 0xFF = 0x100 → 0x00`), the retained 8-bit result is zero and `Z` is asserted.

## 6. Design Trade-offs
* **Four registers (`R0`–`R3`):** Restricts register addressing to 2 bits per operand, leaving sufficient space in the 16-bit instruction word for full 8-bit immediates and addresses.
* **No hardware carry/overflow flags:** Simplifies the status register and branch logic while remaining sufficient for loop termination and equality checks via `Z`.
* **Fixed 16-bit width:** Eliminates variable-length fetch cycles at the cost of a small number of unused reserved bits in each instruction format.
