# 8×8 RAM Design Using Verilog HDL

## Overview

This project implements an 8-bit wide, 8-depth Random Access Memory (RAM) using Verilog HDL.

The design supports synchronous read and write operations controlled by a write-enable signal. An active-high asynchronous reset initializes all memory locations and the output register.

The project includes the RTL implementation and a self-checking Verilog testbench to verify the functionality of the RAM.

## Design Specifications

| Parameter | Description |
|---|---|
| Memory Type | RAM |
| Memory Depth | 8 locations |
| Data Width | 8 bits |
| Address Width | 3 bits |
| Clock | Positive-edge triggered |
| Reset | Active-high asynchronous |
| Write Operation | Synchronous |
| Read Operation | Synchronous |
| Write Control | Write Enable |

## Architecture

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

## Project Structure

- `RTL/` – Verilog RTL source code.
- `Testbench/` – Self-checking Verilog testbench.
- `Simulation/` – Simulation waveform screenshot.

## Verification

A self-checking testbench was developed using a reference memory model.

The following test scenarios were performed:

1. Initial reset verification.
2. Reading initialized memory locations.
3. Writing data into all eight memory locations.
4. Reading back stored data.
5. Overwriting an existing memory location.
6. Comparing expected and actual output data.

The testbench uses case inequality (`!==`) to detect data mismatches, including unknown values.

## Simulation Tools

- Icarus Verilog
- EDA Playground
- EPWave

### Simulation Result

**Status: PASS**

The simulation completed successfully without reporting data mismatches.

See the `![RAM Simulation Waveform](Simulation/RAM_waveform.png)/` directory for the waveform screenshot.

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.
