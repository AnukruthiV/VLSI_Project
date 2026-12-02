# 4-bit Carry Look-Ahead Adder & SIMD-Reconfigurable 8-bit Adder

**Author:** Anukruthi Vuddagiri (2025102028)  
**GitHub:** [https://github.com/AnukruthiV/VLSIproject.git](https://github.com/AnukruthiV/VLSIproject.git)[cite: 1]

## Overview
This project covers the design, layout, simulation, and FPGA hardware implementation of a synchronous **4-bit Carry Look-Ahead Adder (CLA)** and an **8-bit SIMD-Reconfigurable Adder** using $0.18\ \mu\text{m}$ CMOS technology ($V_{DD} = 1.8\ \text{V}$)[cite: 1, 9, 10, 49].

* **4-bit Synchronous CLA:** Uses a static CMOS Generate block, Transmission-Gate XORs for Propagate and Sum blocks, a static CMOS Carry Look-Ahead Generator, and True Single-Phase Clock (TSPC) D flip-flops at the inputs and outputs[cite: 2, 4, 8].
* **8-bit SIMD Adder:** Cascades two 4-bit CLAs with a carry-control gate ($C_{\text{in,upper}} = C_{\text{out,lower}} \cdot \overline{\text{SIMD}}$) to switch between:
  * **`SIMD = 0`:** Single 8-bit addition
  * **`SIMD = 1`:** Two independent 4-bit additions[cite: 43]

---

## Key Results (Post-Layout)

| Design | Max Comb. Delay | Max Clock Frequency | Avg. Power |
| :--- | :--- | :--- | :--- |
| **4-bit CLA (Registered)** | $928.04\ \text{ps}$ | $904.16\ \text{MHz}$ | $1.95\ \text{mW}$ |
| **8-bit SIMD — Mode 0 (8-bit)** | $1806.58\ \text{ps}$ | $503.88\ \text{MHz}$ | $2.81\ \text{mW}$ |
| **8-bit SIMD — Mode 1 (Dual 4-bit)** | $923.06\ \text{ps}$ | $908.22\ \text{MHz}$ | $3.31\ \text{mW}$ |[cite: 40, 41, 42, 46, 47, 48]

*Switching to `SIMD = 1` reduces combinational propagation delay by **48.91%** compared to 8-bit mode[cite: 47].*

---

## Tools & Hardware
* **Circuit & Layout:** NGSPICE, MAGIC VLSI[cite: 13, 31]
* **RTL Simulation:** Verilog HDL, GTKWave[cite: 49]
* **FPGA & Testing:** Xilinx Vivado, Real Digital Boolean Board, Keysight EDUX1052A DSO[cite: 50, 52]

---

## Quick Start
1. **Clone the repository:**
   ```bash
   git clone [https://github.com/AnukruthiV/VLSIproject.git](https://github.com/AnukruthiV/VLSIproject.git)
   cd VLSIproject
   ```[cite: 1]
2. **Run SPICE Simulations:**
   ```bash
   ngspice <file>.cir
   ```[cite: 31, 44]
3. **Run Verilog Simulations:**
   ```bash
   iverilog -o sim.vvp <design>.v <testbench>.v
   vvp sim.vvp
   gtkwave <waveform>.vcd
   ```[cite: 49]
4. **FPGA Synthesis:** Open the Verilog files in Xilinx Vivado, generate the bitstream for the Real Digital Boolean board, and verify outputs on the board or via oscilloscope[cite: 50, 51, 52].
