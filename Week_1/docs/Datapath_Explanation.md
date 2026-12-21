# CPU Datapath Architecture

**Execution Model:** Multi-cycle, Harvard memory organization  
**Control Method:** Finite State Machine (FSM)  

## 1. Architectural Overview
The datapath uses separate instruction and data memories with an explicit **Instruction Register (`IR`)** to support multi-cycle execution. Separating instruction fetch, decode, execution, memory access, and writeback across discrete clock cycles allows hardware resources to be reused cleanly and maps directly onto a structured Verilog FSM for Week 2 implementation.

## 2. Core Component Specifications

| Component | Width / Capacity | Function |
| :--- | :---: | :--- |
| Program Counter (`PC`) | 8-bit | Holds the address of the next instruction (`0x00`–`0xFF`). |
| Instruction Memory (`IMEM`) | 256 × 16-bit | Stores assembled machine instructions addressed by `PC`. |
| Instruction Register (`IR`) | 16-bit | Latches the fetched instruction for decoding across states. |
| Register Bank (`RF`) | 4 × 8-bit | General-purpose registers `R0`–`R3`. |
| Arithmetic Logic Unit (`ALU`) | 8-bit | Executes `ADD`, `ADDI`, `SUB`, `AND`, and `OR`. |
| Data Memory (`DMEM`) | 256 × 8-bit | Read/write byte storage accessed by `LOAD` and `STORE`. |
| Zero Flag (`Z`) | 1-bit | Latched status bit asserted when ALU output equals `8'h00`. |
| Control Unit (`FSM`) | — | Decodes `IR[15:12]` and drives cycle-by-cycle control signals. |

## 3. Control Signals
The Control Unit FSM coordinates datapath transfers via the following signals:

* `pc_we` / `pc_sel` — Enables `PC` updates and selects between `PC + 1` (sequential) and `IR[11:4]` (branch target).
* `ir_we` — Latches the output of `IMEM` into `IR` during `FETCH`.
* `reg_we` — Enables synchronous writeback into the register selected by `IR[11:10]`.
* `alu_op` — Selects the active ALU function (`ADD`, `SUB`, `AND`, `OR`).
* `alu_src` — Selects between register operand (`RT`) and immediate (`IR[9:2]`) for the ALU's second input.
* `flag_we` — Updates `Z` at the end of `EXECUTE` for arithmetic/logical instructions.
* `mem_we` — Enables synchronous writes to `DMEM` during `STORE`.
* `wb_sel` — Selects the writeback data source (`ALU result`, `DMEM read data`, `RS`, or `IR[9:2]` immediate).

## 4. Multi-Cycle Execution Stages

| State | Active Operations | Next State |
| :--- | :--- | :--- |
| `FETCH` | Read `IMEM[PC]` into `IR` (`ir_we = 1`); increment `PC ← PC + 1`. | `DECODE` |
| `DECODE` | Decode opcode `IR[15:12]`; extract `RD`, `RS`, `RT`, `Imm`, or `Addr`. | `EXECUTE` / `MEMORY` / `WRITEBACK` / `HALT` |
| `EXECUTE` | Run ALU op (`ADD`, `ADDI`, `SUB`, `AND`, `OR`) and latch `Z` (`flag_we = 1`); or evaluate `JMP`/`JZ` to update `PC`. | `WRITEBACK` or `FETCH` |
| `MEMORY` | Access `DMEM[Addr]` for `LOAD` (read) or `STORE` (write, `mem_we = 1`). | `WRITEBACK` (`LOAD`) / `FETCH` (`STORE`) |
| `WRITEBACK` | Write selected result into `R[d]` (`reg_we = 1`). | `FETCH` |
| `HALT` | Freeze `PC` and disable all write-enable signals. | `HALT` |

## 5. Control Path for `M-Type` Instructions
Because `IR[11:10]` holds the destination register for `LOAD` and the source register for `STORE`, the register bank uses `IR[11:10]` as the write index during `LOAD` writeback and as a read index during `STORE` memory access.

## 6. Diagram Reference
See `../diagrams/cpu_datapath.png` for the block-level schematic illustrating all data buses (solid lines) and FSM control/status lines (dashed lines), including the `Z`-flag feedback path to the Control Unit.
