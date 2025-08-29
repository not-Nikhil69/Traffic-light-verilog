Traffic Light Controller (Verilog)
Overview

This project implements a Traffic Light Controller using Verilog HDL. The design manages traffic signals for North-South (NS) and East-West (EW) directions, with support for:

Normal traffic light sequence

Emergency mode (gives priority to one direction)

The project includes:

RTL Design (traffic_light.v)

Testbench (traffic_light_tb.v)

Waveform Analysis using GTKWave

Features

Implements a finite state machine (FSM) for traffic control.
Handles emergency signal override.
Parameterized timing for Red, Yellow, Green lights.
Fully simulated with Icarus Verilog and GTKWave.

Simulation Setup
Prerequisites

Install:

Icarus Verilog
 (for compilation & simulation)

GTKWave
 (for waveform viewing)

Git (for version control)
