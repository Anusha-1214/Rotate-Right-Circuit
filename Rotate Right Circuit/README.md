# 8-Bit Rotate Right Circuit

## Description

This project implements an 8-bit Rotate Right (ROR) circuit
using Verilog HDL.

A Rotate Right operation shifts the bits toward the right.
The bits that leave the least significant bit position are
wrapped around to the most significant bit positions.

## Example

Input:

10110001

Rotate right by 2:

01101100

Therefore:

10110001 ROR 2 = 01101100

## Inputs

- data_in - 8-bit input data
- rotate_amount - 3-bit rotation control

## Output

- data_out - 8-bit rotated output

## Files

- rotate_right.v
- rotate_right_tb.v
- README.md

## Tools Used

- Verilog HDL
- VS Code
- Icarus Verilog
- GitHub

## Compilation

```bash
iverilog -o rotate_right_sim rotate_right.v rotate_right_tb.v
