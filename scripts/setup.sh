#!/usr/bin/env bash
# setup.sh — One-time setup for openscad-studio
set -euo pipefail

echo "=== OpenSCAD Studio Setup ==="

# Check/install openscad
if command -v openscad &>/dev/null; then
    echo "OpenSCAD: $(openscad --version 2>&1 | head -1)"
else
    echo "Installing openscad..."
    sudo apt-get update -qq
    sudo apt-get install -y openscad
    echo "OpenSCAD: $(openscad --version 2>&1 | head -1)"
fi

# Check/install xvfb for headless PNG rendering
if command -v xvfb-run &>/dev/null; then
    echo "Xvfb: installed ($(which xvfb-run))"
else
    echo "Installing xvfb for headless rendering..."
    sudo apt-get install -y xvfb
    echo "Xvfb: installed"
fi

# Verify directory structure
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
cd "$PROJECT_DIR"

for dir in models lib exports previews scripts; do
    mkdir -p "$dir"
done

echo ""
echo "Setup complete. Run: ./scripts/render.sh models/example-box.scad"
