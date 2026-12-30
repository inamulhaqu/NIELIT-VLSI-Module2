# Advanced RTL Design & CDC/RDC Handling (NIELIT Module 2)

This repository contains Verilog RTL implementations and testbenches from **Module 2** of the NIELIT VLSI RTL Bootcamp. The labs focus on multi-clock domain architectures, metastability mitigation, and low-power design techniques verified using **Verilator** and **GTKWave**.

## Lab Index

| Folder | Lab | Topic & Key Concepts |
| :--- | :--- | :--- |
| `01_cdc_synchronizer` | Lab 22 | Multi-stage flip-flop synchronizer for safe Clock Domain Crossing (CDC) |
| `02_async_fifo` | Lab 23 | Dual-clock Asynchronous FIFO using binary-to-Gray code pointer synchronization |
| `03_multi_clock_arch` | Lab 24 | Multi-clock domain architectures: glitch-free clock multiplexers and clock dividers |
| `04_low_power_gating` | Lab 25 | Low-power RTL techniques: integrated clock gating (ICG) and power gating concepts |
| `05_hierarchical_ip_reuse` | Lab 26 | Parameterized hierarchical design and IP reuse strategies |

## Tools Used
* **HDL:** Verilog
* **Simulation:** Verilator
* **Waveform Analysis:** GTKWave

| 32 | [Multi-Clock Domain Subsystem](./multi_clk_domain_subsystem) | Producer-Consumer subsystem bridging 100 MHz write and 40 MHz read clock domains via an 8x8 Asynchronous FIFO |
