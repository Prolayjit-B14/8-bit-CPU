# 8-bit Mini CPU — Week 1: ISA Design & Datapath Specification

![Week](https://img.shields.io/badge/Week-1-blue)
![Phase](https://img.shields.io/badge/Phase-Architecture%20%26%20ISA-informational)
![Status](https://img.shields.io/badge/Status-Approved%20(100%2F100)-success)

Architecture specification, 12-instruction fixed 16-bit ISA, encoding formats, datapath schematic, and hand-written `add_1_to_10.asm` reference program.

---

## 1. Overview
Week 1 establishes the complete hardware-software contract for the **8-bit single-cycle Harvard Mini CPU**. Every subsequent RTL module, testbench, and assembler task adheres to the bit widths, opcodes, and control signals defined here.

---

## 2. Directory Structure

```text
week1/
├── README.md
├── diagrams/
│   └── cpu_datapath.png
├── docs/
│   ├── ISA_Design.md
│   ├── Instruction_Encoding.md
│   └── Datapath_Explanation.md
└── programs/
    └── add_1_to_10.asm
```

---

## 3. Deliverables & Key Specs

| File | Contents |
| :--- | :--- |
| `docs/ISA_Design.md` | 12 instructions (`LOADI`, `LOAD`, `STORE`, `MOV`, `ADD`, `ADDI`, `SUB`, `AND`, `OR`, `JMP`, `JZ`, `HALT`), `R0`–`R3`, `Z` flag |
| `docs/Instruction_Encoding.md` | 16-bit R/I/M/J-type formats, reserved-bit policy, two-pass label resolution |
| `docs/Datapath_Explanation.md` | Single-cycle functional units, control signals, execution flow |
| `diagrams/cpu_datapath.png` | Block diagram showing data buses (solid) and control/status lines (dashed) |
| `programs/add_1_to_10.asm` | Hand-written loop summing `1..10` (`R0 = 55 = 0x37`) |

---

## 4. Verification / Artifacts

![CPU Datapath Diagram](diagrams/cpu_datapath.png)

* **Expected Output:** Complete, internally consistent ISA ready for Verilog RTL implementation in Week 2.

---

## 5. Navigation
[← Repository Root](../README.md) · [Next: Week 2 →](../week2/README.md)
