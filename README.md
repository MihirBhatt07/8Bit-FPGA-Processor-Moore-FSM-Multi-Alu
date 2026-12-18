# 8-Bit Microcoded General-Purpose Processor (VHDL / Altera DE2 FPGA)

A modular, synchronous 8-bit general-purpose processor designed, simulated, and deployed on the **Altera DE2 Cyclone II FPGA** using **VHDL** and **Quartus II (v13.0sp1)**. The architecture integrates dual edge-triggered input latches, a 9-state Moore Finite State Machine (FSM) control unit, a hierarchical 4-to-16 one-hot microcode decoder, three interchangeable Arithmetic Logic Unit (ALU) cores, and active-low seven-segment display drivers.

---

## Project Highlights & Engineering Skills Demonstrated

* **RTL & Hardware Description (VHDL):** Synthesizable synchronous and combinational VHDL modules (`latch1`, `FSM_moore`, `decod`, `ALU_1`, `ALU_2`, `ALU_3`, `sseg`, `sseg2`) with clean entity/architecture separation.
* **Digital System Architecture:** Microcoded datapath and control-unit integration combining storage registers, a Moore FSM, hierarchical decoding (two 3-to-8 decoders forming a 4-to-16 decoder), and modular execution units.
* **Synchronous Timing & Pipelining Awareness:** Managing shared rising-edge clock domains across sequential blocks (`Latch1`, `Latch2`, `FSM_moore`, `ALU`) and accounting for the deterministic one-clock-cycle offset between the registered `student_id` state output and the ALU execution output.
* **Functional Verification & Debugging:** Unit-testing every submodule individually via Quartus II Vector Waveform Files (`.vwf`) prior to top-level integration and cross-verifying simulated hexadecimal, binary, and boolean outputs against hand calculations.
* **FPGA Deployment & Pin Mapping:** Translating top-level Block Diagram Files (`.bdf`) onto physical Cyclone II DE2 hardware (`SW[17..0]`, `KEY[3..0]`, `HEX0`–`HEX4`), handling active-low pushbuttons, asynchronous resets, and active-low seven-segment displays.

---

## Tools & Hardware Platform

* **HDL:** VHDL (VHSIC Hardware Description Language)
* **EDA / CAD Suite:** Altera Quartus II (v13.0sp1 Web Edition)
* **Design Entry:** VHDL source files (`.vhd`) + Block Diagram Files (`.bdf`)
* **Simulation & Verification:** Quartus II Simulation Waveform Editor (`.vwf`)
* **Target Hardware:** Altera DE2 Board (Cyclone II FPGA family)
* **Version Control:** Git & GitHub

---

### Synchronous One-Cycle Display Offset
Both `FSM_moore` and the `ALU` are synchronous and share the same rising clock edge (`KEY[3]`), while `4decod16` between them is combinational. On each rising edge:
1. The **ALU** samples the microcode `OP[15..0]` already waiting at its input from the previous state and latches that result onto `HEX0`–`HEX2`.
2. **`FSM_moore`** simultaneously advances to the *next* state and updates `HEX4` immediately.

Consequently, the ALU output on `HEX0`–`HEX2` is deterministically one clock cycle behind the `student_id` digit on `HEX4`—expected behavior for cascaded synchronous register stages.

---

## Component Truth & State Tables

### 1. Input Storage Latches (`Latch1` & `Latch2`)
8-bit positive-edge-triggered registers with active-low asynchronous reset (`Resetn`).

| `Resetn` | `Clk` | `A[7..0]` / `B[7..0]` | `Q[7..0]` |
| :---: | :---: | :---: | :---: |
| `0` | `X` | `XXXXXXXX` | `00000000` |
| `1` | Rising Edge (`↑`) | `D[7..0]` | `D[7..0]` |
| `1` | `0`, `1`, Falling Edge (`↓`) | `XXXXXXXX` | `Q_prev[7..0]` |

### 2. 4-to-16 One-Hot Microcode Decoder (`4decod16`)
Implemented hierarchically using two 3-to-8 decoders (`decod.vhd`) with `S[3]` and `En` gating the upper and lower halves.

| `En` | `S[3..0]` | `Y[15..0]` (One-Hot Microcode) |
| :---: | :---: | :---: |
| `0` | `XXXX` | `0000000000000000` |
| `1` | `0000` | `0000000000000001` |
| `1` | `0001` | `0000000000000010` |
| `1` | `0010` | `0000000000000100` |
| `1` | `0011` | `0000000000001000` |
| `1` | `0100` | `0000000000010000` |
| `1` | `0101` | `0000000000100000` |
| `1` | `0110` | `0000000001000000` |
| `1` | `0111` | `0000000010000000` |
| `1` | `1000` | `0000000100000000` |
| `1` | `1001` | `0000001000000000` |
| `1` | `1010` | `0000010000000000` |
| `1` | `1011` | `0000100000000000` |
| `1` | `1100` | `0001000000000000` |
| `1` | `1101` | `0010000000000000` |
| `1` | `1110` | `0100000000000000` |
| `1` | `1111` | `1000000000000000` |

### 3. 9-State Moore FSM (`FSM_moore`)
Cycles sequentially through states `s0`–`s8` on rising clock edges when `data_in = 1`, holds state when `data_in = 0`, and asynchronously resets to `s0` when `reset = 0`.

| Present State (`y3y2y1y0`) | Next State (`data_in = 0`) | Next State (`data_in = 1`) | `current_state[3..0]` | `student_id[3..0]` (Dec) |
| :---: | :---: | :---: | :---: | :---: |
| `s0` (`0000`) | `s0` (`0000`) | `s1` (`0001`) | `0000` | `0101` (`5`) |
| `s1` (`0001`) | `s1` (`0001`) | `s2` (`0010`) | `0001` | `0000` (`0`) |
| `s2` (`0010`) | `s2` (`0010`) | `s3` (`0011`) | `0010` | `0001` (`1`) |
| `s3` (`0011`) | `s3` (`0011`) | `s4` (`0100`) | `0011` | `0011` (`3`) |
| `s4` (`0100`) | `s4` (`0100`) | `s5` (`0101`) | `0100` | `0101` (`5`) |
| `s5` (`0101`) | `s5` (`0101`) | `s6` (`0110`) | `0101` | `0111` (`7`) |
| `s6` (`0110`) | `s6` (`0110`) | `s7` (`0111`) | `0110` | `0100` (`4`) |
| `s7` (`0111`) | `s7` (`0111`) | `s8` (`1000`) | `0111` | `0101` (`5`) |
| `s8` (`1000`) | `s8` (`1000`) | `s0` (`0000`) | `1000` | `0011` (`3`) |

---

## Microcode Instruction Sets & Verified Results

### `ALU_1`: Standard Arithmetic & Bitwise Logic Unit
**Test Operands:** `A = 0x54 (0101 0100)` | `B = 0x80 (1000 0000)`

| State | `student_id` | Microcode `OP[15..0]` | Operation | Binary Result (`R2 R1`) | Hex Result | `Neg` Flag |
| :---: | :---: | :---: | :--- | :---: | :---: | :---: |
| `s0` | `5` | `0000000000000001` | `A + B` | `1101 0100` | `D4` | `0` |
| `s1` | `0` | `0000000000000010` | `A - B` (magnitude + sign) | `0010 1100` | `-2C` | `1` |
| `s2` | `1` | `0000000000000100` | `NOT A` | `1010 1011` | `AB` | `0` |
| `s3` | `3` | `0000000000001000` | `A NAND B` | `1111 1111` | `FF` | `0` |
| `s4` | `5` | `0000000000010000` | `A NOR B` | `0010 1011` | `2B` | `0` |
| `s5` | `7` | `0000000000100000` | `A AND B` | `0000 0000` | `00` | `0` |
| `s6` | `4` | `0000000001000000` | `A OR B` | `1101 0100` | `D4` | `0` |
| `s7` | `5` | `0000000010000000` | `A XOR B` | `1101 0100` | `D4` | `0` |
| `s8` | `3` | `0000000100000000` | `A XNOR B` | `0010 1011` | `2B` | `0` |

### `ALU_2`: Custom Arithmetic & Bit-Manipulation Unit
**Test Operands:** `A = 0x74 (0111 0100)` | `B = 0x53 (0101 0011)`

| State | `student_id` | Microcode `OP[15..0]` | Operation | Binary Result (`R2 R1`) | Hex Result | `Neg` Flag |
| :---: | :---: | :---: | :--- | :---: | :---: | :---: |
| `s0` | `5` | `0000000000000001` | Shift `A` right by 2 bits (fill `'1'`) | `1101 1101` | `DD` | `0` |
| `s1` | `0` | `0000000000000010` | `(A - B) + 4` | `0010 0101` | `25` | `0` |
| `s2` | `1` | `0000000000000100` | `max(A, B)` | `0111 0100` | `74` | `0` |
| `s3` | `3` | `0000000000001000` | Swap upper 4 bits of `A` with lower 4 bits of `B` | `0011 0100` | `34` | `0` |
| `s4` | `5` | `0000000000010000` | Increment `A` by 1 (`A + 1`) | `0111 0101` | `75` | `0` |
| `s5` | `7` | `0000000000100000` | `A AND B` | `0101 0000` | `50` | `0` |
| `s6` | `4` | `0000000001000000` | Invert upper 4 bits of `A` | `1000 0100` | `84` | `0` |
| `s7` | `5` | `0000000010000000` | Rotate `B` left by 3 bits (`ROL`) | `1001 1010` | `9A` | `0` |
| `s8` | `3` | `0000000100000000` | Null output | `0000 0000` | `00` | `0` |

### `ALU_3`: Nibble-Level Comparison Unit (`sseg2` Output)
**Test Operand:** `A = 0x74` (upper digit `7`, lower digit `4`) — evaluates `(A[7..4] < student_id) OR (A[3..0] < student_id)` across all nine instructions.

| State | `student_id` | Microcode `OP[15..0]` | Evaluation (`7 < ID` or `4 < ID`) | `Result[3..0]` | `sseg2` (`Result[0..6]`) | `HEX0` |
| :---: | :---: | :---: | :--- | :---: | :---: | :---: |
| `s0` | `5` | `0000000000000001` | `(7 < 5) \|\| (4 < 5)` → **TRUE** | `0001` | `1000100` | **`y`** |
| `s1` | `0` | `0000000000000010` | `(7 < 0) \|\| (4 < 0)` → FALSE | `0000` | `1101010` | **`n`** |
| `s2` | `1` | `0000000000000100` | `(7 < 1) \|\| (4 < 1)` → FALSE | `0000` | `1101010` | **`n`** |
| `s3` | `3` | `0000000000001000` | `(7 < 3) \|\| (4 < 3)` → FALSE | `0000` | `1101010` | **`n`** |
| `s4` | `5` | `0000000000010000` | `(7 < 5) \|\| (4 < 5)` → **TRUE** | `0001` | `1000100` | **`y`** |
| `s5` | `7` | `0000000000100000` | `(7 < 7) \|\| (4 < 7)` → **TRUE** | `0001` | `1000100` | **`y`** |
| `s6` | `4` | `0000000001000000` | `(7 < 4) \|\| (4 < 4)` → FALSE | `0000` | `1101010` | **`n`** |
| `s7` | `5` | `0000000010000000` | `(7 < 5) \|\| (4 < 5)` → **TRUE** | `0001` | `1000100` | **`y`** |
| `s8` | `3` | `0000000100000000` | `(7 < 3) \|\| (4 < 3)` → FALSE | `0000` | `1101010` | **`n`** |

---

## Altera DE2 Board Pin Mapping

| Signal | DE2 Hardware Resource | FPGA Pin Assignment | Description |
| :--- | :--- | :--- | :--- |
| `Clock` | `KEY[3]` | `PIN_W26` | Active-low pushbutton triggering rising-edge clock on release |
| `data_in` | `SW[17]` | `PIN_V2` | Advances `FSM_moore` when `1`; holds state when `0` |
| `FSM_reset` | `SW[16]` | `PIN_V1` | Active-low asynchronous reset for `FSM_moore` |
| `Enable_Decod` | `KEY[2]` | `PIN_P23` | Active-high enable for `4decod16` |
| `Reset_A` | `KEY[1]` | `PIN_N23` | Active-low asynchronous reset for `Latch1` |
| `Reset_B` | `KEY[0]` | `PIN_G26` | Active-low asynchronous reset for `Latch2` |
| `A[7..0]` | `SW[15..8]` | `PIN_U4` – `PIN_B13` | 8-bit Operand A |
| `B[7..0]` | `SW[7..0]` | `PIN_C13` – `PIN_N25` | 8-bit Operand B |
| `R1[0..6]` / `Result[0..6]` | `HEX0` | `PIN_AF10` – `PIN_V13` | Lower hex digit (`ALU_1`/`ALU_2`) or `'y'`/`'n'` (`ALU_3`) |
| `R2[0..6]` | `HEX1` | `PIN_V20` – `PIN_AB24` | Upper hex digit (`ALU_1`/`ALU_2`) |
| `R2neg[0..6]` | `HEX2` | `PIN_AB23` – `PIN_Y24` | Negative sign indicator (`ALU_1`/`ALU_2`) |
| `studentID[0..6]` | `HEX4` | `PIN_U9` – `PIN_T3` | Current FSM `student_id` digit |
