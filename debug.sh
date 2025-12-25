#!/bin/bash

# Path to the Particle OpenOCD toolchain
TOOLCHAIN="$HOME/.particle/toolchains/openocd/0.12.0-particle.2"

echo "========================================================"
echo " STARTING GDB SERVER (Photon 2 / P2)"
echo " Press Ctrl+C to exit"
echo "========================================================"

# Start OpenOCD with the specific configuration
$TOOLCHAIN/bin/openocd \
  -s "$TOOLCHAIN/share/openocd/scripts" \
  -f ftdi_swd_interface.cfg \
  -c "init"