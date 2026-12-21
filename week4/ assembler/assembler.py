#!/usr/bin/env python3
"""
Two-Pass Assembler for the 8-bit Single-Cycle Harvard Mini CPU
16-bit fixed instruction width | 4 registers (R0-R3) | 12 opcodes

Usage:
    python3 assembler.py programs/multiply.asm memory/multiply.hex
"""

import re
import sys

REG_MAP = {"R0": 0, "R1": 1, "R2": 2, "R3": 3}

OPCODES = {
    "LOADI": (0x0, "I"),
    "LOAD":  (0x1, "M"),
    "STORE": (0x2, "M"),
    "MOV":   (0x3, "R"),
    "ADD":   (0x4, "R"),
    "ADDI":  (0x5, "I"),
    "SUB":   (0x6, "R"),
    "AND":   (0x7, "R"),
    "OR":    (0x8, "R"),
    "JMP":   (0x9, "J"),
    "JZ":    (0xA, "J"),
    "HALT":  (0xB, "J"),
}


def clean_line(line: str) -> str:
    """Strip comments and surrounding whitespace."""
    line = re.split(r"//|;|#", line, maxsplit=1)[0]
    return line.strip()


def parse_int(token: str) -> int:
    """Parse decimal or hex (0x..) integer and check 8-bit range."""
    val = int(token, 0)
    if not (-128 <= val <= 255):
        raise ValueError(f"Immediate/address out of 8-bit range: {token}")
    return val & 0xFF


def parse_reg(token: str) -> int:
    reg = token.upper()
    if reg not in REG_MAP:
        raise ValueError(f"Invalid register '{token}'. Expected R0-R3.")
    return REG_MAP[reg]


def assemble(lines: list[str]) -> tuple[list[str], dict[str, int]]:
    # ---------------- PASS 1: Build Symbol Table ----------------
    symtab: dict[str, int] = {}
    instructions: list[tuple[int, str]] = []
    pc = 0

    for raw in lines:
        line = clean_line(raw)
        if not line:
            continue

        # Handle optional label (e.g., "LOOP: ADD R0, R0, R1" or "LOOP:")
        if ":" in line:
            label, rest = line.split(":", 1)
            label = label.strip().upper()
            if label in symtab:
                raise ValueError(f"Duplicate label: {label}")
            symtab[label] = pc
            line = rest.strip()
            if not line:
                continue

        instructions.append((pc, line))
        pc += 1

    # ---------------- PASS 2: Encode Instructions ----------------
    hex_words: list[str] = []

    for addr, line in instructions:
        parts = [p for p in re.split(r"[,\s]+", line) if p]
        mnemonic = parts[0].upper()
        if mnemonic not in OPCODES:
            raise ValueError(f"Address 0x{addr:02X}: Unknown mnemonic '{mnemonic}'")

        opcode, fmt = OPCODES[mnemonic]
        word = 0

        if fmt == "R":
            rd = parse_reg(parts[1])
            rs = parse_reg(parts[2])
            rt = 0 if mnemonic == "MOV" else parse_reg(parts[3])
            word = (opcode << 12) | (rd << 10) | (rs << 8) | (rt << 6)

        elif fmt in ("I", "M"):
            reg = parse_reg(parts[1])
            imm = parse_int(parts[2])
            word = (opcode << 12) | (reg << 10) | (imm << 2)

        elif fmt == "J":
            if mnemonic == "HALT":
                target = 0
            else:
                operand = parts[1].upper()
                if operand in symtab:
                    target = symtab[operand]
                else:
                    target = parse_int(operand)
            word = (opcode << 12) | ((target & 0xFF) << 4)

        hex_words.append(f"{word:04X}")

    return hex_words, symtab


def main() -> None:
    if len(sys.argv) != 3:
        print("Usage: python3 assembler.py <input.asm> <output.hex>")
        sys.exit(1)

    in_path, out_path = sys.argv[1], sys.argv[2]
    with open(in_path, "r", encoding="utf-8") as f:
        lines = f.readlines()

    hex_words, symtab = assemble(lines)

    with open(out_path, "w", encoding="utf-8") as f:
        for w in hex_words:
            f.write(w + "\n")

    print(f"Assembled {in_path} -> {out_path} ({len(hex_words)} instructions)")
    if symtab:
        print("Labels:", {k: f"0x{v:02X}" for k, v in symtab.items()})


if __name__ == "__main__":
    main()
