# 🚗💡 Marcherati 
  A VHDL-based sequential tail light controller implemented as a Moore State Machine.

The "_Marcherati_" is a digital logic design project that implements sequential tail lights, similar to those found on classic Ford Mustangs or modern Audis. Originally designed for academic purposes using proprietary tools (Quartus Prime), this repository refactors the project for open-source FPGA development workflows using **GHDL** and **GTKWave**.

---

## 🤝 Inspiration
The name is a _portmanteau_ of the Nissan March and a Maserati. It started as an inside joke honoring one of my best friend's reliable Nissan March that we decided deserved some high-end flair or as we say in Mexico: "hay que tunearlo". (basically, let’s give it a glow-up)

(Thank you Dani T. for the inpsiration)

## See it in Action
Check out the original hardware implementation running on a DE10-Lite FPGA:

![Marcherati Demo](https://img.youtube.com/vi/2hRP1uDx0Sc/0.jpg)

(https://www.youtube.com/watch?v=2hRP1uDx0Sc)

## Features
The controller is a Moore State Machine that handles three primary inputs to control standard automotive tail light sequences:
* Sequential Turn Signals: 3-stage sequential animation for left and right turns.
* Hazard Mode Priority: Hazard lights override active turn signals when engaged.
* Cycle Lock-in: Once a sequence (turn or hazard) begins, it must complete its full cycle before switching states, ensuring legal signaling even with erratic inputs.
* Simulation Ready: Includes a generic clock divider parameter to easily switch between real-time hardware timing (e.g., 50 MHz) and fast functional simulation.

## Getting Started
These instructions will get you a copy of the project up and running on your local machine for development and testing using open-source tools.
Prerequisites

First you need standard VHDL simulation tools installed:
* GHDL: An open-source VHDL simulator.
* GTKWave: A fully featured wave viewer.
  
### A. Installation & Running Simulations

1.  **Clone the repository**
    ```bash
    git clone https://github.com/pacslimexd/marcherati.git
    cd marcherati
    ```

2.  **Analyze and Elaborate (using GHDL)**
    Run these commands from the project root to compile the design and testbench:
    ```bash
    ghdl -a marcherati.vhd
    ghdl -a marcherati_tb.vhd
    ghdl -e marcherati_tb
    ```

3.  **Run the Simulation**
    Execute the testbench and export the results to a VCD (Value Change Dump) file. The testbench is configured to auto-stop when finished.
    ```bash
    ghdl -r marcherati_tb --vcd=marcherati_lights.vcd
    ```

4.  **View Results**
    Open the generated waveform file:
    ```bash
    gtkwave marcherati_lights.vcd
    ```

## Simulation Results
If everything was done right, your simulation should look like this: 
![Simulation output](imgs/marchemooreoutput.jpg)
