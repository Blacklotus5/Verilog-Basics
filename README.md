# Verilog Basics

This repository collects introductory Verilog HDL modules for combinational and sequential digital logic, along with matching testbenches, `.vcd` waveform files, and a shell script to run simulations in Icarus Verilog and GTKWave.

## Contents

- `vscript.sh` - Compiles `<name>.v` and `<name>_tb.v`, runs `vvp`, checks for `<name>.vcd`, opens GTKWave, and cleans up the temporary `.out` file.
- `Programs/` - Design files, testbenches (`*_tb.v`), waveform dumps (`*.vcd`), and a few extra files noted below.

## Modules in `Programs/`

- `hf.v` (`half_adder`) - Dataflow 1-bit half adder (`sum`, `carry`).
- `fa.v` (`full_adder`) - Gate-level 1-bit full adder using `xor`, `and`, and `or` primitives.
- `full_half_add_1bit.v` (`full_half_add_1bit`, `half_adder`) - Structural 1-bit full adder built from two half adders.
- `fa_logic.v` and `fa_4bit.v` (`fa_logic`, `fa_4bit`) - 4-bit ripple-carry adder built from four `fa_logic` stages.
- `4bitadd.v` (`Adder32`) - 32-bit adder with carry-in and carry-out (the filename says `4bitadd`, while the module itself is 32-bit).
- `BCD_7.v` (`bcd_seven`) - Behavioral 4-bit BCD (`0` to `9`) to 7-segment decoder (`seven[7:1]`).
- `custom.v` (`custom`) - Gate-level 4-input network with gate delays (`and #5`, `or #5`, `nor #5`, `nand #5`, `not #2`, `xor #5`).
- `flipflops.v` (`d_ff`, `t_ff`, `jk_ff`, `sr_ff`) - Positive-edge-triggered flip-flops with asynchronous reset and complementary `q_bar`.
- `Traffic.v` (`Traffic`) - 8-state 4-way traffic controller (`RED = 3'b100`, `ORANGE = 3'b010`, `GREEN = 3'b001`), 6-bit timer (55-cycle green, 5-cycle orange), and waiting-car sensors `T1` to `T4`.

Other files inside `Programs/`: `rc.v` (empty 0-byte file), `file.c` (an unrelated C binary-search draft), and `hf` (a pre-compiled simulation output).

## Requirements

- Icarus Verilog (`iverilog`, `vvp`)
- GTKWave (`gtkwave`)

On Debian or Ubuntu:

```bash
sudo apt install iverilog gtkwave
```

## How to Run

From inside `Programs/`, run `vscript.sh` with the module basename (for example `Traffic`, `4bitadd`, `BCD_7`, `custom`, `fa`, `fa_4bit`, `fa_logic`, `flipflops`, `full_half_add_1bit`, or `hf`):

```bash
chmod +x vscript.sh
cd Programs
../vscript.sh Traffic
```

To run a simulation from the terminal without opening GTKWave:

```bash
cd Programs
iverilog -o sim.out Traffic.v Traffic_tb.v && vvp sim.out && rm -f sim.out
```

## Notes

- `fa_logic.v` and `fa_4bit.v` currently contain identical definitions of both `fa_logic` and `fa_4bit`, so compile each only with its own testbench to avoid duplicate-module errors.
- `4bitadd_tb.v` tests `Adder32` against overflow and carry-in cases.
- `Traffic_tb.v` checks the full 4-road cycle (55 green and 5 orange cycles per road) using `$fatal` assertions.
