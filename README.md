# Particle P2 (Photon 2) FTDI Debugging Exploration

This repository documents the setup required to debug a Particle Photon 2 (P2) using a Particle Programmer Shield (FTDI FT2232H based) and OpenOCD via SWD (Serial Wire Debug).

## Hardware Setup

* **Target:** Particle Photon 2 (RTL872xD SoC).
* **Debugger:** FTDI FT2232H (Particle Programmer Shield).
* **Wiring (SWD):**
    * FTDI `JTAG_TCK` (TCK) -> P2 `SWCLK` (D6)
    * FTDI `JTAG_TDI` (TDI) -> 100Ω Resistor -> P2 `SWDIO` (D7)
    * FTDI `JTAG_TDO` (TDO) -> P2 `SWDIO` (D7)
    * FTDI `GND`            -> P2 `GND`
    * FTDI `5V`             -> P2 `VUSB`

*Note: The 100Ω resistor between TDI and TDO/SWDIO is required to create a bidirectional data line from the separate JTAG input/output pins on the FTDI chip.*

## Prerequisites

1.  **Particle CLI:** Installed and authenticated.
2.  **Particle Workbench / Toolchain:** Ensures `openocd` (version 0.12.0-particle.2) and `gdb-multiarch` are installed.
3.  **VS Code Extension:** `Cortex-Debug`.