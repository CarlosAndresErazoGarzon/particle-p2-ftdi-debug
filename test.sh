#!/bin/bash

# Simple connection test script
TOOLCHAIN="$HOME/.particle/toolchains/openocd/0.12.0-particle.2"

echo "Testing connection to P2..."
$TOOLCHAIN/bin/openocd \
  -s "$TOOLCHAIN/share/openocd/scripts" \
  -f ftdi_swd_interface.cfg \
  -c "init; targets; exit"