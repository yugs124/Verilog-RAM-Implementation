
# Verilog RAM Implementation

## Overview

This project implements an 8 x 8-bit Random Access Memory (RAM)
using Verilog HDL.

The RAM supports read and write operations controlled by a
write enable signal.

## Specifications

- Memory depth: 8 locations
- Data width: 8 bits
- Total capacity: 64 bits
- Address width: 3 bits
- Clock: Positive edge triggered
- Reset: Active-high asynchronous reset
- Read operation: Synchronous
- Write operation: Synchronous

## Working Principle

### Write Operation

When `wr_enb = 1`, data from `data_in` is written
into the memory location selected by `wr_adr`.

### Read Operation

When `wr_enb = 0`, data stored at the memory location
selected by `rd_adr` is transferred to `data_out`
at the rising edge of the clock.

### Reset Operation

When reset is activated, all memory locations and
the output register are cleared.

## Module Inputs and Outputs

| Signal | Direction | Description |
|--------|-----------|-------------|
| clk | Input | Clock |
| rst | Input | Active-high reset |
| wr_enb | Input | Write enable |
| wr_adr | Input | Write address |
| rd_adr | Input | Read address |
| data_in | Input | Input data |
| data_out | Output | Output data |

## Simulation

The design was tested using a Verilog testbench.

Test cases include:

1. Resetting the memory.
2. Writing 0xA5 to address 2.
3. Writing 0x3C to address 4.
4. Reading address 2.
5. Reading address 4.
6. Reading address 2 again.

## Expected Results

| Operation | Address | Expected Data |
|-----------|---------|---------------|
| Read | 2 | A5 |
| Read | 4 | 3C |
| Read | 2 | A5 |

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

## Project Structure

- rtl/: RAM design
- testbench/: RAM testbench
- simulation/: Simulation screenshots
- README.md: Project documentation
