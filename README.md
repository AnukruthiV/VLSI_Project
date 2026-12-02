# 4-bit Carry Look-Ahead Adder & SIMD-Reconfigurable 8-bit Adder

**Author:** Anukruthi Vuddagiri (2025102028)  
**GitHub:** [https://github.com/AnukruthiV/VLSIproject.git](https://github.com/AnukruthiV/VLSIproject.git)[cite: 1]

## Overview
Transistor-level design, MAGIC physical layout, post-layout NGSPICE characterization, and Verilog/FPGA implementation (Real Digital Boolean board) of a synchronous **4-bit Carry Look-Ahead Adder (CLA)** and an **8-bit SIMD-Reconfigurable Adder** in $0.18\ \mu\text{m}$ CMOS ($V_{DD} = 1.8\ \text{V}$)[cite: 1, 9, 10, 13, 31, 49, 50].

## Architecture

### 1. 4-bit Synchronous CLA
Instead of waiting for carries to ripple sequentially, all carry bits ($C_1$–$C_4$) are computed in parallel from input Propagate and Generate signals, synchronized by input and output registers[cite: 2, 4, 8]:
* **Propagate ($P_i = A_i \oplus B_i$) & Sum ($S_i = P_i \oplus C_i$):** Transmission-gate XOR logic for high speed and low power[cite: 2, 4, 8].
* **Generate ($G_i = A_i \cdot B_i$):** Static CMOS AND gate for full voltage swing and good noise margins[cite: 2, 3].
* **Carry Look-Ahead Generator:** Static CMOS complex gates sized via logical effort ($K = 1$) to compensate for series-stack resistance[cite: 4, 11, 12].
* **Registers:** Positive-edge-triggered True Single-Phase Clock (TSPC) D flip-flops at all inputs and outputs[cite: 8, 18].

### 2. 8-bit SIMD-Reconfigurable Adder
Two 4-bit CLA blocks are connected through a carry-control circuit ($\text{AND}$ gate + inverter) driven by a registered `SIMD` control bit[cite: 43]:
$$C_{\text{in,upper}} = C_{\text{out,lower}} \cdot \overline{\text{SIMD}}$$[cite: 43]
* **`SIMD = 0` (8-bit Mode):** Propagates $C_{\text{out,lower}}$ into the upper block for single 8-bit addition[cite: 43].
* **`SIMD = 1` (Dual 4-bit Mode):** Forces $C_{\text{in,upper}} = 0$, splitting the datapath into two independent 4-bit adders[cite: 43].

## Post-Layout Results

| Design | Max Comb. Delay | Max Clock Frequency | Avg. Power |
| :--- | :--- | :--- | :--- |
| **4-bit CLA (Registered)** | $928.04\ \text{ps}$ | $904.16\ \text{MHz}$ | $1.95\ \text{mW}$ |
| **8-bit SIMD — Mode 0 (8-bit)** | $1806.58\ \text{ps}$ | $503.88\ \text{MHz}$ | $2.81\ \text{mW}$ |
| **8-bit SIMD — Mode 1 (Dual 4-bit)** | $923.06\ \text{ps}$ | $908.22\ \text{MHz}$ | $3.31\ \text{mW}$ |[cite: 40, 41, 42, 46, 47, 48]

*Operating in `SIMD = 1` reduces combinational propagation delay by **48.91%** compared to 8-bit mode[cite: 47].*
