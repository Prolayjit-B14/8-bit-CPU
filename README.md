# 8-bit Mini CPU — Week 4: Two-Pass Python Assembler & Demo

This week completes the hardware–software toolchain with a two-pass Python assembler (`assembler/assembler.py`) that compiles custom `.asm` source files (including symbolic labels and comments) into 16-bit `$readmemh`-compatible `.hex` files, demonstrated across three programs running on the 8-bit single-cycle Harvard Mini CPU.

## 1. Overview
- **Pass 1 (Symbol Table):** Strips comments (`//`, `;`, `#`), tracks instruction addresses starting at `0x00`, and records labels (`LOOP:`, `DONE:`, `END:`, `PASS:`) in `SYMTAB`.
- **Pass 2 (Encoding):** Translates R/I/M/J-type instructions and resolved label addresses into 4-digit 16-bit uppercase hex words for Verilog `$readmemh`.
- **Multi-program simulation:** `testbench/tb_cpu_top.v` accepts `HEX_FILE` and `VCD_FILE` parameters so any assembled program can be simulated from the command line without editing RTL.

## 2. Folder Structure

```text
week4/
├── README.md
├── assembler/
│   └── assembler.py              # Two-pass Python assembler (.asm -> .hex)
├── programs/
│   ├── add_1_to_10.asm           # Reference sum 1..10 program
│   ├── multiply.asm              # 6 * 7 = 42 (0x2A) via repeated addition
│   └── max_of_two.asm            # OR, STORE/LOAD, SUB, JZ, HALT check
├── memory/
│   ├── add_1_to_10.hex           # 7 words (0000 .. B000)
│   ├── multiply.hex              # 9 words (0000 .. B000)
│   └── max_of_two.hex            # 11 words (003C .. B000)
├── rtl/                          # Copy of Week 3 RTL (self-contained)
│   ├── program_counter.v
│   ├── instruction_memory.v
│   ├── register_file.v
│   ├── alu.v
│   ├── data_memory.v
│   ├── control_unit.v
│   └── cpu_top.v
├── testbench/
│   └── tb_cpu_top.v              # Parameterized HEX_FILE & VCD_FILE testbench
├── simulation/
│   ├── add_1_to_10.vcd
│   ├── multiply.vcd
│   └── max_of_two.vcd
└── screenshots/
    ├── multiply_wave.png
    └── max_of_two_wave.png
```

## 3. Deliverables & Assembled Programs

| Component | File(s) | Purpose | Instructions |
| :--- | :--- | :--- | :---: |
| **Two-Pass Assembler** | [`assembler/assembler.py`](assembler/assembler.py) | Converts `.asm` with symbolic labels to 16-bit `.hex` | — |
| **Sum `1..10`** | [`programs/add_1_to_10.asm`](programs/add_1_to_10.asm) → [`memory/add_1_to_10.hex`](memory/add_1_to_10.hex) | Reference loop (`R0 = 55 / 0x37`) | 7 |
| **Multiply `6 × 7`** | [`programs/multiply.asm`](programs/multiply.asm) → [`memory/multiply.hex`](memory/multiply.hex) | Repeated addition (`R0 = 42 / 0x2A`, `DMEM[0x10] = 42`) | 9 |
| **Logic & Memory Check** | [`programs/max_of_two.asm`](programs/max_of_two.asm) → [`memory/max_of_two.hex`](memory/max_of_two.hex) | Verifies `OR`, `STORE`/`LOAD`, `SUB`, `JZ`, and `HALT` (`R0 = 99 / 0x63`) | 11 |
| **Parameterized Testbench** | [`testbench/tb_cpu_top.v`](testbench/tb_cpu_top.v) | Overrides `HEX_FILE` and `VCD_FILE` per simulation run | — |

## 4. How to Run (Assemble & Simulate)
Run from inside `week4/`:

```bash
mkdir -p simulation screenshots

# 1. Assemble all three programs with assembler/assembler.py
python3 assembler/assembler.py programs/add_1_to_10.asm memory/add_1_to_10.hex
python3 assembler/assembler.py programs/multiply.asm    memory/multiply.hex
python3 assembler/assembler.py programs/max_of_two.asm  memory/max_of_two.hex

# 2. Simulate each program with Icarus Verilog
iverilog -o add.out -Ptb_cpu_top.HEX_FILE=\"memory/add_1_to_10.hex\" -Ptb_cpu_top.VCD_FILE=\"simulation/add_1_to_10.vcd\" rtl/*.v testbench/tb_cpu_top.v && vvp add.out
iverilog -o mul.out -Ptb_cpu_top.HEX_FILE=\"memory/multiply.hex\"    -Ptb_cpu_top.VCD_FILE=\"simulation/multiply.vcd\"    rtl/*.v testbench/tb_cpu_top.v && vvp mul.out
iverilog -o max.out -Ptb_cpu_top.HEX_FILE=\"memory/max_of_two.hex\"  -Ptb_cpu_top.VCD_FILE=\"simulation/max_of_two.vcd\"  rtl/*.v testbench/tb_cpu_top.v && vvp max.out

# 3. Inspect waveforms in GTKWave
gtkwave simulation/multiply.vcd &
gtkwave simulation/max_of_two.vcd &
```

## 5. Verification Results

| Program | Hex File | Halt `PC` | Expected Final `R0` | `Z` | `halted` | Status |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **Sum `1..10`** | `memory/add_1_to_10.hex` | `0x06` | `55 (0x37)` | `1` | `1` | PASS |
| **Multiply `6 × 7`** | `memory/multiply.hex` | `0x08` | `42 (0x2A)` | `1` | `1` | PASS |
| **Logic & Memory Check** | `memory/max_of_two.hex` | `0x0A` | `99 (0x63)` | `1` | `1` | PASS |

## 6. Waveforms & Demo Video
- **Multiply (`6 × 7 = 42`) Waveform:** ![Multiply Waveform](screenshots/multiply_wave.png)
- **Logic & Memory Check Waveform:** ![Logic & Memory Waveform](screenshots/max_of_two_wave.png)
- **Demo Video:** *(add your unlisted YouTube or Google Drive link here)*

## 7. What Was Learned
- Building a two-pass assembler to handle forward branch labels (`JZ END`, `JZ DONE`, `JZ PASS`) cleanly.
- Parameterizing Verilog testbenches with `HEX_FILE` and `VCD_FILE` so one CPU design can verify multiple programs cleanly.
- Tracing how high-level assembly instructions flow through `PC`, `IMEM`, `Control Unit`, `ALU`, `DMEM`, and `Register File`.

## 8. Navigation
[← Week 3](../week3/README.md) · [Repository Root](../README.md)
