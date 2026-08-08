# T Flip-Flop Using Verilog HDL

## About

This project implements a **T (Toggle) Flip-Flop** using Verilog HDL.

A T Flip-Flop is a sequential circuit that changes its output state when the `T` input is HIGH.

## Working

The operation depends on the value of `T`.

```text id="4yq2m8"
T | Operation
--|----------
0 | No Change
1 | Toggle
```

## Truth Table

|  T  | Present Q | Next Q | Operation |
| :-: | :-------: | :----: | --------- |
|  0  |     0     |    0   | No Change |
|  0  |     1     |    1   | No Change |
|  1  |     0     |    1   | Toggle    |
|  1  |     1     |    0   | Toggle    |

The output changes on the **positive edge of the clock**.

## Inputs

* `clk` – Clock signal
* `reset` – Active-high reset
* `t` – Toggle input

## Output

* `q` – Flip-flop output

## Project Structure

```text id="q1r6x8"
T-Flip-Flop/
│
├── t_flip_flop.v
├── t_flip_flop_tb.v
└── README.md
```

## Simulation Output

```text id="n5z9wc"
Time=0  | Reset=1 | T=0 | Q=0
Time=10 | Reset=0 | T=0 | Q=0
Time=20 | Reset=0 | T=1 | Q=1
Time=30 | Reset=0 | T=1 | Q=0
Time=40 | Reset=0 | T=0 | Q=0
Time=50 | Reset=0 | T=1 | Q=1
Time=60 | Reset=1 | T=1 | Q=0
```

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* ModelSim
* Vivado

## Applications

T Flip-Flops are commonly used in:

* Binary counters
* Frequency dividers
* Toggle circuits
* Sequential logic
* Digital control systems
* FPGA designs

## Learning Outcome

This project demonstrates:

* T Flip-Flop operation
* Toggle functionality
* Sequential logic design
* Clock-triggered operation
* Reset implementation
* Verilog testbench verification

