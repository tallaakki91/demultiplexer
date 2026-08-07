# 1-to-8 Demultiplexer in Verilog

## Description

This project implements a **1-to-8 Demultiplexer** using Verilog HDL.

The demultiplexer routes one input signal to one of eight outputs based on the 3-bit select line.

## Truth Table

| Data In | Select | Output |
|---------|--------|--------|
|0|XXX|00000000|
|1|000|00000001|
|1|001|00000010|
|1|010|00000100|
|1|011|00001000|
|1|100|00010000|
|1|101|00100000|
|1|110|01000000|
|1|111|10000000|

## Files

- demux_1to8.v
- demux_tb.v

## Compile

```bash
iverilog -o demux demux_1to8.v demux_tb.v
```

## Run

```bash
vvp demux
```