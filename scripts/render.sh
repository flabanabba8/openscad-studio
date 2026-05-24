#!/usr/bin/env bash
# render.sh — OpenSCAD rendering wrapper for headless environments
#
# Usage:
#   ./scripts/render.sh models/file.scad                   # Preview PNG (fast)
#   ./scripts/render.sh --hires models/file.scad            # High-res PNG (1920x1440)
#   ./scripts/render.sh --stl models/file.scad              # STL export (full render)
#   ./scripts/render.sh --3mf models/file.scad              # 3MF export
#   ./scripts/render.sh --render models/file.scad           # Full CGAL render PNG
#   ./scripts/render.sh --camera=25,0,25,0,0,0,200 models/file.scad
#   ./scripts/render.sh -D 'wall=3' models/file.scad        # Pass variables
#
# Environment:
#   OPENSCAD_BIN    Override openscad binary path (default: openscad)

set -euo pipefail

# --- Resolve project root ---
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
cd "$PROJECT_DIR"

OPENSCAD="${OPENSCAD_BIN:-openscad}"

# --- Check openscad is installed ---
if ! command -v "$OPENSCAD" &>/dev/null; then
    echo "Error: openscad not found. Run: ./scripts/setup.sh" >&2
    exit 1
fi

# --- Parse arguments ---
MODE="preview"       # preview | hires | stl | 3mf
FULL_RENDER=false
CAMERA=""
EXTRA_ARGS=()
INPUT_FILE=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --stl)
            MODE="stl"
            shift
            ;;
        --3mf)
            MODE="3mf"
            shift
            ;;
        --hires)
            MODE="hires"
            shift
            ;;
        --render)
            FULL_RENDER=true
            shift
            ;;
        --camera=*)
            CAMERA="$1"
            shift
            ;;
        -D)
            EXTRA_ARGS+=("-D" "$2")
            shift 2
            ;;
        -D*)
            EXTRA_ARGS+=("$1")
            shift
            ;;
        --imgsize=*)
            EXTRA_ARGS+=("$1")
            shift
            ;;
        --projection=*)
            EXTRA_ARGS+=("$1")
            shift
            ;;
        -*)
            echo "Unknown option: $1" >&2
            exit 1
            ;;
        *)
            INPUT_FILE="$1"
            shift
            ;;
    esac
done

# --- Validate input ---
if [[ -z "$INPUT_FILE" ]]; then
    echo "Usage: ./scripts/render.sh [OPTIONS] <file.scad>" >&2
    echo "Options: --stl, --3mf, --hires, --render, --camera=..., -D 'var=val'" >&2
    exit 1
fi

if [[ ! -f "$INPUT_FILE" ]]; then
    echo "Error: File not found: $INPUT_FILE" >&2
    exit 1
fi

if [[ "$INPUT_FILE" != *.scad ]]; then
    echo "Error: Not a .scad file: $INPUT_FILE" >&2
    exit 1
fi

# --- Derive output path ---
BASENAME="$(basename "$INPUT_FILE" .scad)"

case "$MODE" in
    preview|hires)
        OUTPUT_DIR="previews"
        OUTPUT_FILE="$OUTPUT_DIR/$BASENAME.png"
        ;;
    stl)
        OUTPUT_DIR="exports"
        OUTPUT_FILE="$OUTPUT_DIR/$BASENAME.stl"
        ;;
    3mf)
        OUTPUT_DIR="exports"
        OUTPUT_FILE="$OUTPUT_DIR/$BASENAME.3mf"
        ;;
esac

mkdir -p "$OUTPUT_DIR"

# --- Build openscad command ---
CMD=("$OPENSCAD")

# Add library path
CMD+=("-I" "lib/")

# Mode-specific flags
case "$MODE" in
    preview)
        CMD+=("--imgsize=800,600")
        CMD+=("--projection=perspective")
        if [[ "$FULL_RENDER" == true ]]; then
            CMD+=("--render")
        fi
        ;;
    hires)
        CMD+=("--imgsize=1920,1440")
        CMD+=("--projection=perspective")
        CMD+=("--render")
        ;;
    stl|3mf)
        CMD+=("--render")
        ;;
esac

# Camera: use auto-framing unless user specified
if [[ -n "$CAMERA" ]]; then
    CMD+=("$CAMERA")
else
    CMD+=("--autocenter" "--viewall")
fi

# Pass-through extra args
CMD+=("${EXTRA_ARGS[@]+"${EXTRA_ARGS[@]}"}")

# Output and input
CMD+=("-o" "$OUTPUT_FILE" "$INPUT_FILE")

# --- Handle headless rendering for PNG ---
NEEDS_DISPLAY=false
if [[ "$MODE" == "preview" || "$MODE" == "hires" ]]; then
    NEEDS_DISPLAY=true
fi

if [[ "$NEEDS_DISPLAY" == true && -z "${DISPLAY:-}" ]]; then
    if command -v xvfb-run &>/dev/null; then
        CMD=("xvfb-run" "--auto-servernum" "--server-args=-screen 0 1920x1440x24" "${CMD[@]}")
    else
        echo "Warning: No \$DISPLAY and xvfb-run not found. PNG render may fail." >&2
        echo "Install with: sudo apt-get install xvfb" >&2
    fi
fi

# --- Run ---
echo "Rendering: $INPUT_FILE → $OUTPUT_FILE"
echo "Mode: $MODE | Full render: $FULL_RENDER"

STDERR_FILE=$(mktemp)
trap "rm -f $STDERR_FILE" EXIT

if "${CMD[@]}" 2>"$STDERR_FILE"; then
    FILE_SIZE=$(du -h "$OUTPUT_FILE" | cut -f1)
    echo "Done: $OUTPUT_FILE ($FILE_SIZE)"

    # Show any warnings from stderr
    if [[ -s "$STDERR_FILE" ]]; then
        WARNINGS=$(grep -i "warning\|deprecated" "$STDERR_FILE" 2>/dev/null || true)
        if [[ -n "$WARNINGS" ]]; then
            echo ""
            echo "Warnings:"
            echo "$WARNINGS"
        fi
    fi

    if [[ "$MODE" == "preview" || "$MODE" == "hires" ]]; then
        echo ""
        echo "View the render with: Read tool on $(pwd)/$OUTPUT_FILE"
    fi
else
    EXIT_CODE=$?
    echo "Error: OpenSCAD failed (exit $EXIT_CODE)" >&2
    if [[ -s "$STDERR_FILE" ]]; then
        echo "" >&2
        echo "OpenSCAD output:" >&2
        cat "$STDERR_FILE" >&2
    fi
    exit 2
fi
