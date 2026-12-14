# verilog-fsm-detector
Overlapping 1011 Sequence Detector using Mealy FSM in Verilog HDL with self-checking testbench.
# Overlapping 1011 Sequence Detector (Mealy FSM)

A synchronous, active-low reset **Mealy Finite State Machine (FSM)** written in Verilog HDL that detects the overlapping serial bit pattern `1011`.

## Port Interface
* `clk` — System clock (positive-edge triggered)
* `rst_n` — Active-low synchronous reset
* `din` — Serial 1-bit data input
* `z` — Output flag (`1` when `1011` is detected)

## Simulation & Verification
* **Simulator:** Icarus Verilog 12.0 & EPWave (EDA Playground)
* **Test Vector:** `1011011` (verifies overlapping detection—triggers `z = 1` twice)

![Simulation Waveform](Screenshot%202026-12-14%20185441.png)
