#!/bin/bash
set -e

# Use the system Python 3
PYTHON_BIN=$(which python3)

BACKEND_DIR="./backend"

# Remove old venv if it exists
rm -rf $BACKEND_DIR/venv

# Create backend folder structure (if not exists)
mkdir -p $BACKEND_DIR/app/{routers,models,schemas,services}

# Create virtual environment with system Python
$PYTHON_BIN -m venv $BACKEND_DIR/venv

# Activate venv
source $BACKEND_DIR/venv/bin/activate

# Install dependencies
pip install --upgrade pip
pip install -r $BACKEND_DIR/requirements.txt

echo "✅ Backend venv and dependencies installed successfully."
