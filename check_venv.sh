#!/bin/bash

VENV_NAME="venv"
REQUIREMENTS="requirements.txt"

echo "----- Checking environment configuration -----"

if command -v python3 &> /dev/null; then
    PY_CMD="python3"
elif command -v python &> /dev/null; then
    PY_CMD="python"
else
    echo "ERROR: Python not found. Install Python 3."
    exit 1
fi

echo "Using python command: $PY_CMD"

if [ -d "$VENV_NAME" ]; then
    echo "Virtual environment '$VENV_NAME' already exists."
else
    echo "Virtual environment not found. Creating one now..."
    
    if $PY_CMD -m venv "$VENV_NAME"; then
        echo "Venv created successfully in: $VENV_NAME"
    else
        echo "Error creating the venv. Verify your Python installation."
        exit 1
    fi
fi

source "$VENV_NAME/bin/activate"

echo "Verifying dependencies..."

if [ -f "$REQUIREMENTS" ]; then
    echo "'$REQUIREMENTS' found. Installing packages..."
    
    python -m pip install --upgrade pip
    pip install -r "$REQUIREMENTS"
    
    echo "All packages installed successfully."
else
    echo "'$REQUIREMENTS' not found."
    echo "No packages were installed, but the environment is ready."
fi

echo ""
echo "----- Configuration complete -----"
echo ""
echo "Activating Venv environment..."
source "./$VENV_NAME/bin/activate"