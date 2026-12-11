# 16x8 Single-Port RAM using Verilog

## Overview
This project implements a 16x8 Single-Port RAM (Random Access Memory) using Verilog HDL.

The RAM contains 16 memory locations, with each location storing 8 bits of data.

## Specifications
- **Memory Depth:** 16 locations
- **Data Width:** 8 bits
- **Address Width:** 4 bits
- **Total Storage:** 128 bits (16 bytes)
- **Read Operation:** Synchronous
- **Write Operation:** Synchronous
- **Reset:** Asynchronous, active-high

## Features
- Write data into a selected memory location.
- Read data from a selected memory address.
- Write enable control.
- Asynchronous reset to clear all memory locations.
- Clock-based read and write operations.

## Project Files

| File | Description |
|---|---|
| `RAM_16x8.v` | RTL design of 16x8 RAM |
| `RAM_16x8_tb.v` | Testbench for simulation |

## Tools Used
- Verilog HDL
- Xilinx Vivado

## Working
- When `rst` is HIGH, all memory locations are cleared.
- When `wr_enable` is HIGH, input data is written to the selected address.
- When `wr_enable` is LOW, data from the selected read address is transferred to the output.
- Read and write operations are synchronized with the rising edge of the clock.

## Learning Outcomes
- Understanding RAM architecture.
- Verilog memory declaration and indexing.
- Sequential logic and clock-based operations.
- Reset implementation.
- Testbench development and simulation.

## Future Improvements
- Implement simultaneous read and write operations.
- Explore dual-port RAM architecture.
- Experiment with parameterized memory depth and data width.
