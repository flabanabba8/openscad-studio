---
name: export
description: Export an OpenSCAD model to STL or 3MF for 3D printing. Use when the design is finalized and user wants a printable file.
user_invocable: true
argument-hint: "models/filename.scad [--stl|--3mf]"
---

# Export Model

Export a finalized `.scad` model to STL or 3MF for 3D printing.

## Steps

1. Determine the `.scad` file from `$ARGUMENTS` (default: most recent in `models/`)
2. Default format: STL. Use `--3mf` if specified.
3. Render a quick preview first: `./scripts/render.sh models/<file>.scad`
4. View the preview PNG with Read tool — confirm the design looks correct
5. Run export: `./scripts/render.sh --stl models/<file>.scad` (or `--3mf`)
6. Report: output path, file size
7. Note: full CGAL renders can be slow for complex models — this is expected

## Pre-Export Checklist

Before running the export, verify in the source code and preview:

1. **Manifold geometry** — OpenSCAD warns on export if non-manifold. Fix before exporting.
2. **Min wall thickness** — No walls thinner than 2x nozzle diameter (0.8mm for 0.4mm nozzle).
3. **Overhang audit** — Nothing past 45deg unsupported. Redesign or note that supports are required.
4. **Bounding box** — Print `echo(outer_w, outer_d, total_height);` to confirm it fits the print bed.
5. **Print orientation** — Largest flat face on bed. Note the intended orientation to the user.
6. **Tolerance variables** — Confirm tolerance, press_fit, loose_fit are set for the user's printer.
7. **$fn quality** — The export uses `$preview=false` automatically, giving high-resolution curves.
8. **Elephant foot** — Bottom edges should have a small chamfer (0.3-0.5mm) if the model sits flat.

## Format Notes

- **STL**: Universal compatibility, works with every slicer. Larger files.
- **3MF**: Newer format, smaller files, supports colors/materials. Most modern slicers support it.

## Slicer Suggestions

After export, suggest print settings based on the model:
- **Layer height:** 0.2mm standard, 0.12mm for fine detail, 0.28mm for fast/structural
- **Infill:** 15-20% for display, 30-50% for functional, 80-100% for structural
- **Supports:** Only if overhangs > 45deg couldn't be designed out
- **Perimeters:** 3 for standard, 4+ for structural/watertight
