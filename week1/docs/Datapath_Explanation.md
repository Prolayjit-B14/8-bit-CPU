# CPU Datapath Architecture

**Execution Model:** Single-cycle, Harvard memory organization  
**Control Method:** Combinational Control Unit  

## 1. Architectural Overview
The datapath follows a **single-cycle Harvard architecture** with separate instruction memory (`IMEM`) and data memory (`DMEM`). Each instruction completes fetch, decode, execute, memory access, and writeback within one clock cycle. Keeping the memories separate eliminates structural hazards between instruction fetch and `LOAD`/`STORE` operations.

## 2. Functional Units

| Component | Width / Capacity | Function |
| :--- | :---: | :--- |
| Program Counter (`PC`) | 8-bit | Holds the address of the current instruction (`0x00`–`0xFF`). |
| `+1` Adder & Next-PC `MUX` | 8-bit | Computes `PC + 1` and selects between sequential execution and branch target (`JMP`/`JZ`). |
| Instruction ROM (`IMEM`) | 256 × 16-bit | Outputs the 16-bit instruction combinationally at address `PC`. |
| Register File (`R0`–`R3`) | 4 × 8-bit | Two combinational read ports (`A`, `B`) and one synchronous write port. |
| Arithmetic Logic Unit (`ALU`) | 8-bit | Executes `ADD`, `ADDI`, `SUB`, `AND`, and `OR` on 8-bit operands. |
| Flags Register | `Z` (1-bit active) | Latches the Zero Flag on `posedge clk` when `flag_we = 1` (optional `C` bit reserved for future carry/overflow support). |
| Data RAM (`DMEM`) | 256 × 8-bit | Combinational read for `LOAD`; synchronous write on `posedge clk` for `STORE`. |
| Writeback `MUX` | 8-bit (3-to-1) | Selects `ALU Result`, `DMEM Read Data`, or `Immediate` for writeback into `R[d]`. |
| Control Unit | Combinational | Decodes `opcode` (`[15:12]`) and `Z` flag feedback to drive all control signals. |

## 3. Control Signals

| Signal | Width | Role |
| :--- | :---: | :--- |
| `pc_sel` | 1-bit (or 2-bit w/ `HALT`) | Selects next `PC`: `PC + 1`, jump/branch target address, or `PC` hold on `HALT`. |
| `reg_write` | 1-bit | Enables synchronous writeback into destination register `R[d]`. |
| `alu_op` | 3-bit | Selects the ALU operation (`ADD`, `SUB`, `AND`, `OR`). |
| `flag_we` | 1-bit | Updates the `Z` flag register for arithmetic/logical instructions. |
| `mem_write` | 1-bit | Enables synchronous writes to `DMEM` during `STORE`. |
| `wb_sel` | 2-bit | Selects writeback source: `ALU Result`, `DMEM Read Data`, or `Immediate`. |

## 4. Single-Cycle Execution Flow
1. **Fetch:** `PC` addresses `IMEM`, which outputs the 16-bit instruction immediately.
2. **Decode:** `opcode` (`[15:12]`) drives the Control Unit; register indices read `A` and `B` from the Register File.
3. **Execute:** The ALU computes the result (using `RT` or `Immediate`) and generates the next `Z` value.
4. **Memory Access:** `LOAD` reads `DMEM[Addr]` combinationally; `STORE` presents `B` (`R[s]`) as write data.
5. **Writeback & PC Update (on `posedge clk`):** The selected result latches into `R[d]` (if `reg_write = 1`), `DMEM[Addr]` updates (if `mem_write = 1`), `Z` updates (if `flag_we = 1`), and `PC` moves to `PC + 1`, branch target, or holds on `HALT`.

## 5. Diagram Reference
See `../diagrams/cpu_datapath.png` for the block schematic showing data buses (solid black lines) and control/status lines (dashed red lines), including `Z` flag feedback to the Control Unit.
