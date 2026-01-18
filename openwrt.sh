#!/bin/sh

# Get the directory where this script is located
SCRIPT_DIR=$(
  CDPATH= cd -- "$(dirname -- "$0")" 2>/dev/null && pwd -P
)
echo "Script directory: $SCRIPT_DIR"

# Change to the script directory
cd "$SCRIPT_DIR"

# Run the openwrt.py script via uv
uv run python openwrt.py "$@"
