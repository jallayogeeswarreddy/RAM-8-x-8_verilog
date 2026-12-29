# 8×8 RAM Design Using Verilog HDL

## Overview

This project implements an 8-bit wide, 8-depth Random Access Memory (RAM) using Verilog HDL.

The design supports synchronous read and write operations controlled by a write-enable signal. An active-high asynchronous reset initializes all memory locations and the output register.

A self-checking Verilog testbench is developed to verify the functionality of the RAM using a reference memory model.

## Design Specifications

| Parameter | Description |
|---|---|
| Memory Type | Random Access Memory (RAM) |
| Memory Depth | 8 locations |
| Data Width | 8 bits |
| Address Width | 3 bits |
| Clock | Positive-edge triggered |
| Reset | Active-high asynchronous |
| Write Operation | Synchronous |
| Read Operation | Synchronous |
| Write Control | Write Enable |

## Architecture and Operation

The RAM consists of:
- An 8 × 8 memory array.
- A 3-bit write address.
- A 3-bit read address.
- An 8-bit data input.
- An 8-bit registered data output.
- A write-enable control signal.

### Write Operation

When `w_enb = 1`, input data is written into the selected memory location at the positive edge of the clock.

### Read Operation

When `w_enb = 0`, data from the selected read address is transferred to the output register at the positive edge of the clock.

Read and write operations are mutually exclusive.

### Reset Operation

An active-high asynchronous reset clears all eight memory locations and resets the output register.

## Repository Structure

```text
RAM-8x8-Verilog/
│
├── RTL/
│   └── RAM.v
│
├── Testbench/
│   └── RAM_TB.v
│
├── Simulation/
│   └── RAM_waveform.png
│
├── README.md
└── LICENSE
```

## Verification

A self-checking Verilog testbench was developed using a reference memory model to verify the RAM functionality.

The following test scenarios were performed
