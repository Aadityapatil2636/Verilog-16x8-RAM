# 16x8 Single-Port RAM using Verilog

## Overview

This project implements a **16x8 Single-Port RAM (Random Access Memory)** using Verilog HDL. It supports synchronous read and write operations with an asynchronous active-high reset.

## Specifications

| Parameter | Value |
|---|---|
| Memory Depth | 16 locations |
| Data Width | 8 bits |
| Address Width | 4 bits |
| Total Storage | 128 bits (16 bytes) |
| Read Operation | Synchronous |
| Write Operation | Synchronous |
| Reset | Asynchronous, Active High |

## Features

- Stores 8-bit data in 16 memory locations.
- Uses a 4-bit address to access memory locations.
- Supports read and write operations.
- Uses a clock signal for memory operations.
- Includes an asynchronous active-high reset to clear all memory locations.
- Retains the previous output value during a write operation.

## Project Files

| File | Description |
|---|---|
| `RAM_16x8.v` | Verilog RTL implementation |
| `RAM_16x8_tb.v` | Testbench for simulation |
| `RAM_waveform.png` | Simulation waveform screenshot |

## Working

1. When reset is asserted, all memory locations are cleared.
2. When `wr_enable` is high, input data is written to the selected write address on the rising edge of the clock.
3. When `wr_enable` is low, data from the selected read address is transferred to the output on the rising edge of the clock.
4. During a write operation, the output retains its previous value.

## Simulation Waveform

The waveform below demonstrates the write and read operations of the RAM.

![RAM Simulation Waveform](RAM_waveform.png)

## Tools Used

- Verilog HDL
- Xilinx Vivado Design Suite

## Learning Outcomes

- Memory modelling using Verilog HDL.
- Understanding synchronous read and write operations.
- Implementing asynchronous reset.
- Writing Verilog testbenches.
- Simulating and analysing digital circuits using Vivado.

## Future Improvements

- Implement simultaneous read and write operations.
- Design a dual-port RAM.
- Create a parameterized RAM module.
- Explore FPGA Block RAM inference.
