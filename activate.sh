#!/bin/bash

# Script to activate Python virtual environment
# Usage: source activate_venv.sh [venv_name]

# Set default virtual environment name
VENV_NAME="PRISM-ENV"

# Use provided argument if available
if [ $# -eq 1 ]; then
    VENV_NAME=$1
fi

# Check if virtual environment directory exists
if [ -d "$VENV_NAME" ]; then
    # Activate the virtual environment
    source $VENV_NAME/bin/activate
    echo "Virtual environment '$VENV_NAME' activated!"
    echo "Python location: $(which python)"
else
    echo "Error: Virtual environment '$VENV_NAME' not found!"
    echo "Please create it first with: python -m venv $VENV_NAME"
fi
