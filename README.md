# d-flipflop-verilog
D flip-flop with synchronous reset in Verilog, plus a self-checking testbench. Simulated in EDA Playground.
# D Flip-Flop in Verilog

A D flip-flop with a synchronous reset, and a self-checking testbench.

## What it does
- On every rising clock edge, the output `q` copies the input `d`.
- If `reset` is 1 at a clock edge, `q` becomes 0.

## Files
| File | Purpose |
|---|---|
| `D_flipflop.v` | The design (the flip-flop) |
| `D_flipflop_tb.v` | The testbench that checks the design |

## Ports
| Port | Direction | Meaning |
|---|---|---|
| `d` | input | Data input |
| `clk` | input | Clock |
| `reset` | input | Synchronous reset (active-high) |
| `q` | output | Stored value |

## How the testbench works
- The clock flips every 5 ns (10 ns period).
- `d` flips every 3 ns, so it changes at odd moments.
- At each clock edge, the testbench saves `d` into `d_old`.
- 1 ns after the edge, it checks that `q` equals `d_old`.
- It prints "passed" or "test failed" for each check, and counts errors.

## How to run
1. Open [EDA Playground](https://edaplayground.com).
2. Paste `D_flipflop.v` in the design window and `D_flipflop_tb.v` in the testbench window.
3. Choose a simulator (for example, Icarus Verilog) and click **Run**.
4. Open the waveform (`D_flipflop_tb.vcd`) to see `clk`, `d`, and `q`.

## Author
Indrapriyadharshini S M, B.Tech Electronics and Communication, SRM IST
