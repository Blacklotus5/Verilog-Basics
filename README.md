# Verilog Basics

A collection of introductory **Verilog HDL** combinational and sequential digital logic modules, matching testbenches, waveform dumps (`.vcd`), and an automated **Icarus Verilog + GTKWave** simulation script.

---

## Repository Structure

```text
Verilog-Basics/
├── vscript.sh                 # Compile, simulate, and open VCD waveforms in GTKWave
└── Programs/
    ├── 4bitadd.v / _tb.v      # 32-bit adder (module Adder32) + self-checking testbench
    ├── BCD_7.v / _tb.v        # BCD to 7-segment display decoder
    ├── custom.v / _tb.v       # Gate-level combinational circuit with propagation delays
    ├── fa.v / _tb.v           # 1-bit full adder (gate-level)
    ├── fa_4bit.v / _tb.v      # 4-bit ripple-carry adder using fa_logic
    ├── fa_logic.v / _tb.v     # Full adder + 4-bit ripple-carry adder (dataflow)
    ├── flipflops.v / _tb.v    # D, T, JK, and SR flip-flops (async active-high reset)
    ├── full_half_add_1bit.v / _tb.v  # 1-bit full adder built from two half_adder instances
    ├── hf.v / _tb.v           # Half adder
    ├── Traffic.v / _tb.v      # 4-way traffic light FSM with waiting-car sensors
    ├── rc.v                   # Empty placeholder file (0 bytes)
    ├── file.c                 # Unrelated C binary-search draft
    ├── hf                     # Pre-compiled simulation binary
    └── *.vcd                  # Generated Value Change Dump waveforms
```

---

## Module Overview

| Design File | Module(s) | Style | Summary |
| :--- | :--- | :--- | :--- |
| `hf.v` | `half_adder` | Dataflow | 1-bit half adder (`sum`, `carry`). |
| `fa.v` | `full_adder` | Gate-level | 1-bit full adder built from `xor`, `and`, `or` primitives. |
| `full_half_add_1bit.v` | `full_half_add_1bit`, `half_adder` | Structural | Hierarchical 1-bit full adder instantiating two half adders. |
| `fa_logic.v` / `fa_4bit.v` | `fa_logic`, `fa_4bit` | Dataflow / Structural | 4-bit ripple-carry adder composed of four `fa_logic` stages. |
| `4bitadd.v` | `Adder32` | Behavioral / Dataflow | 32-bit adder with carry-in and carry-out (filename says `4bitadd`, module is 32-bit). |
| `BCD_7.v` | `bcd_seven` | Behavioral | 4-bit BCD (`0`–`9`) to 7-segment output (`seven[7:1]`). |
| `custom.v` | `custom` | Gate-level (timed) | 4-input logic network (`and #5`, `or #5`, `nor #5`, `nand #5`, `not #2`, `xor #5`). |
| `flipflops.v` | `d_ff`, `t_ff`, `jk_ff`, `sr_ff` | Behavioral (sequential) | Positive-edge-triggered flip-flops with asynchronous reset and complementary `q_bar`. |
| `Traffic.v` | `Traffic` | Behavioral FSM | 8-state 4-road traffic controller (`RED = 3'b100`, `ORANGE = 3'b010`, `GREEN = 3'b001`), 6-bit timer (55-cycle green, 5-cycle orange), and sensor inputs `T1`–`T4` so green only yields when another road is waiting. |

---

## Prerequisites

- **Icarus Verilog** (`iverilog` and `vvp`)
- **GTKWave** (`gtkwave`)

On Debian/Ubuntu:

```bash
sudo apt install iverilog gtkwave
```

---

## Running Simulations

Use [`vscript.sh`](vscript.sh) from inside `Programs/` to compile `<name>.v` and `<name>_tb.v`, run `vvp`, verify `<name>.vcd` is generated, open GTKWave, and clean up the temporary `.out` executable:

```bash
cd Programs
../vscript.sh Traffic
```

Replace `Traffic` with any design basename that has a matching `*_tb.v` file (e.g., `4bitadd`, `BCD_7`, `custom`, `fa`, `fa_4bit`, `fa_logic`, `flipflops`, `full_half_add_1bit`, `hf`).

To run **without** launching GTKWave (headless CLI check):

```bash
cd Programs
iverilog -o sim.out Traffic.v Traffic_tb.v && vvp sim.out && rm -f sim.out
```

> **Tip:** Make sure `vscript.sh` is executable (`chmod +x vscript.sh`) before invoking it directly.

---

## Notes

- `fa_logic.v` and `fa_4bit.v` currently contain identical definitions of both `fa_logic` and `fa_4bit`; compile each only with its own testbench (`*_tb.v`) to avoid duplicate-module errors.
- `4bitadd.v` implements a **32-bit** adder (`Adder32`), verified in `4bitadd_tb.v` against overflow and carry-in edge cases.
- `Traffic_tb.v` verifies the full 4-road cycle (55 cycles green + 5 cycles orange per road) with `$fatal` assertions.
- `rc.v` is empty (0 bytes) and `file.c` is a standalone C binary-search draft unrelated to the Verilog workflow.
