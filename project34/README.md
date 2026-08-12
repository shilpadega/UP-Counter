# UP Counter Using Verilog HDL

## Overview

This project implements a parameterized **UP Counter** using Verilog HDL. The counter increments its value by 1 on every positive edge of the clock signal.

The project includes the RTL design, a Verilog testbench, and simulation waveform generation.

## Features

* Parameterized counter width
* Synchronous reset
* Counts upward on every positive clock edge
* Automatically rolls over after reaching the maximum value
* Includes a Verilog testbench
* Generates a VCD waveform for simulation

## Working Principle

The counter starts from `0` when reset is asserted.

When reset is deasserted, the counter increments by one on every rising edge of the clock.

For a 4-bit counter, the counting sequence is:

```text
0000
0001
0010
0011
0100
0101
0110
0111
1000
1001
1010
1011
1100
1101
1110
1111
0000
```

After reaching `1111`, the next clock cycle causes the counter to roll over to `0000`.

## Project Structure

```text
up-counter/
│
├── README.md
├── src/
│   └── up_counter.v
├── tb/
│   └── up_counter_tb.v
├── sim/
│   └── waveform.vcd
└── docs/
    └── simulation.png
```

## Design

The counter has three ports:

| Signal  | Direction | Description                   |
| ------- | --------- | ----------------------------- |
| `clk`   | Input     | Clock signal                  |
| `reset` | Input     | Synchronous active-high reset |
| `count` | Output    | Current counter value         |

The default counter width is **4 bits**, but the width can be changed using the `WIDTH` parameter.

## Simulation

The testbench generates a clock with a period of 10 ns.

The counter is initially held in reset. After reset is released, the counter starts counting upward at every positive edge of the clock.

The testbench also generates a `waveform.vcd` file that can be viewed using a waveform viewer such as GTKWave.

## Running the Simulation

If you have **Icarus Verilog** installed, run:

```bash
iverilog -o up_counter_sim src/up_counter.v tb/up_counter_tb.v
vvp up_counter_sim
```

A `waveform.vcd` file will be generated.

To view the waveform using GTKWave:

```bash
gtkwave waveform.vcd
```

## Expected Result

The counter output should increase by one after every rising edge of the clock when reset is inactive.

Example:

```text
Reset = 1 → Count = 0000

Reset = 0
         ↓
0000 → 0001 → 0010 → 0011 → 0100 → ...
```

## Applications

UP counters are commonly used in:

* Digital clocks
* Timers
* Frequency counters
* Event counters
* Digital measuring systems
* Control circuits
* FPGA and ASIC designs

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## Author

**Your Name**


