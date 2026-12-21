# 8-bit Mini CPU — Week 2: Datapath Blocks & Unit Testing

## 1. Overview
Week 2 implements the five standalone Verilog HDL datapath modules for the **8-bit single-cycle Harvard Mini CPU** designed in Week 1, along with self-checking unit testbenches, `.hex` memory initialization via `$readmemh`, and GTKWave waveform verification.

All modules follow the Week 1 specification:
* **Data width:** 8 bits (`0–255` unsigned / `−128` to `+127` two's complement)
* **Instruction width:** 16 bits (fixed)
* **Registers:** 4 × 8-bit (`R0`–`R3`)
* **Program Counter (`PC`):** 8-bit (`0x00`–`0xFF`)
* **Instruction Memory (`IMEM`):** 256 × 16-bit ROM loaded via `$readmemh`
* **Data Memory (`DMEM`):** 256 × 8-bit RAM
* **Status Flag:** 1-bit Zero Flag (`Z`)

---

## 2. Folder Structure

```text
week2/
├── README.md
├── rtl/
│   ├── program_counter.v
│   ├── instruction_memory.v
│   ├── register_file.v
│   ├── alu.v
│   └── data_memory.v
├── testbench/
│   ├── tb_program_counter.v
│   ├── tb_instruction_memory.v
│   ├── tb_register_file.v
│   ├── tb_alu.v
│   └── tb_data_memory.v
├── memory/
│   └── program.hex
├── simulation/
│   ├── program_counter.vcd
│   ├── instruction_memory.vcd
│   ├── register_file.vcd
│   ├── alu.vcd
│   └── data_memory.vcd
└── screenshots/
    ├── program_counter_test.png
    ├── instruction_memory_test.png
    ├── register_file_test.png
    ├── alu_test.png
    └── data_memory_test.png
```

---

## 3. RTL Modules (`rtl/`)

| Module | File | Description |
| :--- | :--- | :--- |
| **Program Counter** | `rtl/program_counter.v` | 8-bit `PC` with active-high reset and `pc_sel` (`00`: `PC + 1`, `01`: jump target, `10`: hold on `HALT`). |
| **Instruction Memory** | `rtl/instruction_memory.v` | 256 × 16-bit ROM with combinational read, initialized from `memory/program.hex` using `$readmemh`. |
| **Register File** | `rtl/register_file.v` | 4 × 8-bit register bank (`R0`–`R3`) with two combinational read ports (`rs`, `rt`), one synchronous write port, and reset. |
| **ALU** | `rtl/alu.v` | 8-bit ALU supporting `ADD` (`00`), `SUB` (`01`), `AND` (`10`), and `OR` (`11`), with combinational Zero Flag (`z_flag`). |
| **Data Memory** | `rtl/data_memory.v` | 256 × 8-bit RAM with combinational read and synchronous write on `posedge clk`. |

---

## 4. Memory Initialization (`memory/program.hex`)
Contains the 16-bit hex machine code for the Week 1 `add_1_to_10.asm` program, loaded into `instruction_memory.v` via `$readmemh`:

```text
0000   // 0x00: LOADI R0, 0
0428   // 0x01: LOADI R1, 10
4040   // 0x02: ADD R0, R0, R1
57FC   // 0x03: ADDI R1, 255
A060   // 0x04: JZ END (0x06)
9020   // 0x05: JMP LOOP (0x02)
B000   // 0x06: HALT
```

---

## 5. How to Simulate (Icarus Verilog & GTKWave)
Run from inside `week2/`:

```bash
mkdir -p simulation

iverilog -o tb_pc.out rtl/program_counter.v testbench/tb_program_counter.v && vvp tb_pc.out
iverilog -o tb_imem.out rtl/instruction_memory.v testbench/tb_instruction_memory.v && vvp tb_imem.out
iverilog -o tb_reg.out rtl/register_file.v testbench/tb_register_file.v && vvp tb_reg.out
iverilog -o tb_alu.out rtl/alu.v testbench/tb_alu.v && vvp tb_alu.out
iverilog -o tb_dmem.out rtl/data_memory.v testbench/tb_data_memory.v && vvp tb_dmem.out
```

To inspect waveforms in GTKWave:

```bash
gtkwave simulation/alu.vcd &
```

---

## 6. Verification Results

| Testbench | Key Cases Verified | Result |
| :--- | :--- | :---: |
| `tb_program_counter.v` | Reset to `0x00`, sequential increment, jump to `0x06`, hold (`HALT`), resume increment | PASS (0 errors) |
| `tb_instruction_memory.v` | `$readmemh` load of `add_1_to_10` (`0x00`–`0x06`) and zero-filled unprogrammed address (`0x07`) | PASS (0 errors) |
| `tb_register_file.v` | Reset clear, writes to `R0`–`R3`, write-enable gating, simultaneous dual-port reads | PASS (0 errors) |
| `tb_alu.v` | `ADD`, `ADDI` wraparound (`1 + 255 = 0`, `Z = 1`), `SUB`, `AND`, `OR`, and `Z` flag assertions | PASS (0 errors) |
| `tb_data_memory.v` | Zero initialization, synchronous writes, write-enable gating, combinational reads | PASS (0 errors) |

---

## 7. Waveform Screenshots

### Program Counter
![Program Counter Waveform](screenshots/program_counter_test.png)

### Instruction Memory
![Instruction Memory Waveform](screenshots/instruction_memory_test.png)

### Register File
![Register File Waveform](screenshots/register_file_test.png)

### ALU
![ALU Waveform](screenshots/alu_test.png)

### Data Memory
![Data Memory Waveform](screenshots/data_memory_test.png)

---

## 8. Next Step (Week 3)
Implement the combinational Control Unit, integrate all five datapath blocks into the top-level single-cycle CPU, and simulate `add_1_to_10.asm` end-to-end (`R0 = 55 = 0x37`).
