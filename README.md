# FPGA Traffic Light Controller using Verilog

## Overview
A digital traffic light controller designed and implemented using Verilog HDL on the Digilent ZedBoard (Zynq-7000 FPGA). The project uses a Finite State Machine (FSM) to control the sequence of red, yellow and green traffic lights.

## Features
- Three-state traffic light control
- Finite State Machine (FSM) implementation
- Clock-based timing control
- Automatic transition between traffic light states
- Push-button reset functionality
- LED-based output visualization

## Hardware Requirements
- Digilent ZedBoard
- Xilinx Zynq-7000 XC7Z020CLG484 FPGA

## Software Requirements
- Xilinx Vivado Design Suite
- Verilog HDL

## Traffic Light Sequence

| State | LED | Duration |
|---|---|---|
| Red | LD0 | 5 seconds |
| Yellow | LD1 | 2 seconds |
| Green | LD2 | 5 seconds |

The sequence repeats continuously:

**Red → Yellow → Green → Red**

## Working Principle
The design uses the 100 MHz FPGA clock and a counter to generate timing intervals for each traffic light state.

A Finite State Machine controls the transitions between red, yellow and green states.

The centre push button (BTNC) resets the controller and starts the sequence from the red state.

## Pin Configuration
- Clock: 100 MHz
- Red LED: LD0
- Yellow LED: LD1
- Green LED: LD2
- Reset: Centre Push Button (BTNC)

Refer to the provided XDC constraints file for FPGA pin assignments.

## Project Files
- `traffic_light.v` – Verilog RTL source code
- `traffic_light.xdc` – FPGA pin constraints
- `README.md` – Project documentation

## Learning Outcomes
- Verilog RTL design
- Finite State Machine (FSM) design
- Clock division and timing control
- Sequential and combinational logic
- FPGA synthesis and implementation
- Bitstream generation and hardware programming

## Author
Developed as an FPGA learning project using Verilog HDL and Xilinx Vivado.
