# Sequential CLA and SIMD Adder

## Overview
This project implements a 4-bit Carry Look-Ahead Adder (CLA) and an 8-bit SIMD adder in Verilog.

Both designs use sequential logic with a clock.

## Design Features
- Positive-edge triggered clock (`clk`).
- Synchronous, active-high reset (`rst`).
- Inputs are captured on one rising clock edge.
- The corresponding outputs are registered on the following rising edge.
- Supports one new transaction per clock cycle.

## SIMD Modes
- **`SIMD_MODE = 0`:** One 8-bit addition with carry propagation.
- **`SIMD_MODE = 1`:** Two independent 4-bit additions.

## Files

| File | Description |
|---|---|
| `CLA_design.v` | Sequential 4-bit CLA |
| `SIMD_design.v` | Sequential 8-bit SIMD adder |
| `CLA_tb.v` | CLA testbench |
| `SIMD_tb.v` | SIMD testbench |

## Simulation
Run the corresponding testbench to verify each design's functionality and input-to-output latency.

## Target FPGA
- **Family:** Xilinx Spartan-7
- **Device:** XC7S50
- **Package:** CSGA324
