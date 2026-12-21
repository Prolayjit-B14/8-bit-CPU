# 8-bit Mini CPU — Week 3: Control Unit & Full CPU Integration

![Week](https://img.shields.io/badge/Week-3-blue)
![Phase](https://img.shields.io/badge/Phase-Integration%20%26%20Program%20Run-informational)
![Simulator](https://img.shields.io/badge/Simulator-Icarus%20Verilog%20%7C%20GTKWave-success)

Combinational Control Unit (`control_unit.v`) and top-level single-cycle CPU (`cpu_top.v`) integrating all five Week 2 datapath blocks to execute `add_1_to_10.asm` (`R0 = 55 = 0x37`).

---

## 1. Overview
Week 3 connects the five datapath modules with a combinational opcode decoder and a registered 1-bit Zero Flag (`Z`), then simulates the complete processor executing `memory/program.hex` until `HALT`.

---

## 2. Directory Structure

```text
week3/
├── README.md
├── rtl/
│   ├── program_counter.v
│   ├── instruction_memory.v
│   ├── register_file.v
│   ├── alu.v
│   ├── data_memory.v
│   ├── control_unit.v
│   └── cpu_top.v
├── testbench/
│   └── tb_cpu_top.v
├── memory/
│   └── program.hex
├── simulation/
│   └── cpu_top.vcd
└── screenshots/
    └── cpu_top_wave.png
```

---

## 3. Deliverables & Control Signal Table

| Opcode | Instruction | `pc_sel` | `reg_write` | `alu_src` | `alu_op` | `flag_we` | `mem_write` | `wb_sel` | `use_rd_as_rs` | `halted` |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `4'h0` | `LOADI` | `00` | `1` | `0` | `00` | `0` | `0` | `10` | `0` | `0` |
| `4'h1` | `LOAD` | `00` | `1` | `0` | `00` | `0` | `0` | `01` | `0` | `0` |
| `4'h2` | `STORE` | `00` | `0` | `0` | `00` | `0` | `1` | `00` | `1` | `0` |
| `4'h3` | `MOV` | `00` | `1` | `0` | `00` | `0` | `0` | `11` | `0` | `0` |
| `4'h4` | `ADD` | `00` | `1` | `0` | `00` | `1` | `0` | `00` | `0` | `0` |
| `4'h5` | `ADDI` | `00` | `1` | `1` | `00` | `1` | `0` | `00` | `1` | `0` |
| `4'h6` | `SUB` | `00` | `1` | `0` | `01` | `1` | `0` | `00` | `0` | `0` |
| `4'h7` | `AND` | `00` | `1` | `0` | `10` | `1` | `0` | `00` | `0` | `0` |
| `4'h8` | `OR` | `00` | `1` | `0` | `11` | `1` | `0` | `00` | `0` | `0` |
| `4'h9` | `JMP` | `01` | `0` | `0` | `00` | `0` | `0` | `00` | `0` | `0` |
| `4'hA` | `JZ` | `01` if `Z=1` | `0` | `0` | `00` | `0` | `0` | `00` | `0` | `0` |
| `4'hB` | `HALT` | `10` | `0` | `0` | `00` | `0` | `0` | `00` | `0` | `1` |

---

## 4. How to Run / Verify
Run from inside `week3/`:

```bash
mkdir -p simulation
iverilog -o cpu.out rtl/*.v testbench/tb_cpu_top.v && vvp cpu.out
gtkwave simulation/cpu_top.vcd &
```

### Expected Final State
* `PC = 0x06` (`INSTR = 0xB000`)
* `R0 = 55 (0x37)`, `R1 = 0 (0x00)`, `Z = 1`, `halted = 1`
* Console output prints `PASS: add_1_to_10 completed ... (R0 = 55 / 0x37)`

---

## 5. Verification Results / Waveforms

![CPU Top-Level Simulation Waveform](screenshots/cpu_top_wave.png)

*Key signals traced:* `clk`, `rst`, `pc_out[7:0]`, `instr_out[15:0]`, `r0_out[7:0]`, `r1_out[7:0]`, `z_flag_out`, and `halted`.

---

## 6. Navigation
[← Week 2](../week2/README.md) · [Repository Root](../README.md) · Week 4 (Upcoming)
