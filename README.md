# Sequential CLA and SIMD Adder on Spartan-7 FPGA

## 1. Project Overview

This project implements a **4-bit Carry Look-Ahead Adder (CLA)** and an **8-bit SIMD adder** using Verilog HDL.

The original combinational designs are converted into sequential designs using a clock. Inputs are sampled on one rising edge of the clock, and the corresponding outputs are registered on the following rising edge.

The project includes RTL design files and testbenches for functional simulation. The target FPGA is the Xilinx Spartan-7.

## 2. Objectives

- Implement a 4-bit Carry Look-Ahead Adder.
- Implement an 8-bit SIMD adder using the CLA structure.
- Convert the designs from combinational to sequential operation.
- Use clocked registers for input sampling and output registration.
- Verify the functionality using Verilog testbenches.
- Prepare the designs for FPGA implementation.

## 3. Design Specifications

### Clock and Reset

- `clk`: Positive-edge-triggered clock.
- `rst`: Synchronous, active-high reset.
- Inputs are captured at a rising edge of `clk`.
- The result is registered at the next rising edge.
- The design supports a new input transaction every clock cycle.

### 4-bit Carry Look-Ahead Adder

The CLA adds two 4-bit operands, `A` and `B`, along with a carry input, `Cin`.

**Inputs**
- `clk`
- `rst`
- `A[3:0]`
- `B[3:0]`
- `Cin`

**Outputs**
- `S[3:0]`
- `Cout`

### 8-bit SIMD Adder

The SIMD adder supports two operating modes, selected using `SIMD_MODE`.

- **`SIMD_MODE = 0` — 8-bit mode:** Performs one 8-bit addition. The carry from the lower 4-bit addition propagates into the upper 4-bit addition.
- **`SIMD_MODE = 1` — Dual 4-bit mode:** Performs two independent 4-bit additions. The upper 4-bit operation uses a carry input of zero.

`Cout0` represents the lower 4-bit carry. `Cout1` represents the upper 4-bit carry in dual 4-bit mode, or the final carry in 8-bit mode.

## 4. Project Files

| File | Description |
|---|---|
| `CLA_design.v` | RTL implementation of the sequential 4-bit CLA |
| `SIMD_design.v` | RTL implementation of the sequential 8-bit SIMD adder |
| `CLA_tb.v` | Testbench for the CLA |
| `SIMD_tb.v` | Testbench for the SIMD adder |

## 5. Simulation and Verification

The testbenches verify the arithmetic functionality and the sequential timing behavior of the designs.

### CLA Testbench

- Tests all combinations of the two 4-bit operands.
- Tests both possible values of `Cin`.
- Total: **512 test cases**.

### SIMD Testbench

- Includes directed test cases.
- Includes randomized test cases for both SIMD modes.
- Total: **218 test cases**.

Both testbenches use a 10 ns clock period and generate waveform dump files for inspection.

## 6. Running the Simulation

Use a Verilog simulator such as Icarus Verilog or the simulator available in Vivado.

Example commands using Icarus Verilog:

```bash
iverilog -o cla_sim CLA_design.v CLA_tb.v
vvp cla_sim

iverilog -o simd_sim SIMD_design.v SIMD_tb.v
vvp simd_sim
```

Open the generated VCD waveform files in a waveform viewer such as GTKWave, if desired.

## 7. FPGA Target

- **FPGA family:** Xilinx Spartan-7
- **Device:** XC7S50
- **Package:** CSGA324

The exact board-level pin assignments must be specified in the XDC constraints file based on the development board's pinout. The FPGA part number alone does not determine the external I/O pin assignments.

## 8. FPGA Implementation Flow

The intended implementation flow is:

1. Simulate and verify the Verilog designs.
2. Add the RTL source files to a Vivado project.
3. Add the appropriate XDC constraints for the target board.
4. Run synthesis and implementation.
5. Review timing and resource utilization reports.
6. Generate the FPGA programming bitstream.
7. Verify the implemented design on the hardware using the planned DSO setup.

## 9. Notes

- Reset is synchronous and active-high.
- The output corresponds to the input transaction captured on the previous rising clock edge.
- In dual 4-bit SIMD mode, the upper operation has `Cin = 0`.
- Use the correct board-specific XDC pin assignments before programming the FPGA.
