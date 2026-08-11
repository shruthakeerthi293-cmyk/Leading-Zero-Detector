# 4-Bit Leading Zero Detector using Verilog

## Overview

This project implements a 4-bit Leading Zero Detector (LZD) using
Verilog HDL.

A Leading Zero Detector identifies the number of consecutive zeros
starting from the Most Significant Bit (MSB) of a binary number.

For a 4-bit input, the circuit determines how many zeros appear before
the first '1' from the MSB side.

## Features

- 4-bit input
- Detects leading zeros
- Produces a 3-bit count
- Provides a zero flag
- Combinational circuit
- No clock required

## Inputs

| Input | Size | Description |
|-------|------|-------------|
| data | 4-bit | Binary input |

## Outputs

| Output | Size | Description |
|--------|------|-------------|
| leading_zeros | 3-bit | Number of leading zeros |
| all_zero | 1-bit | HIGH when input is 0000 |

## Operation

The detector checks the input from MSB to LSB.

Example:

```text
Input = 0011

The first '1' occurs at the third bit from the left.

Leading zeros = 2