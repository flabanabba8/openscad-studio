# OpenSCAD Studio

A design environment for parametric 3D modeling powered by [OpenSCAD](https://openscad.org/) and AI coding agents. Write `.scad` code, render previews, iterate on designs visually, and export print-ready STL/3MF files — all from the terminal.

Built for use with [Claude Code](https://claude.ai/code) and other AI coding assistants that can write code, execute shell commands, and read images.

## How It Works

```
Describe what you want → AI writes .scad → Render preview → AI reads PNG → Iterate → Export STL
```

The AI agent writes parametric OpenSCAD code, renders it to a PNG using the included render script, views the result, and iterates until the design is correct. No GUI needed.

## Quick Start

```bash
# 1. Install dependencies
./scripts/setup.sh

# 2. Render the example model
./scripts/render.sh models/example-box.scad

# 3. Export to STL
./scripts/render.sh --stl models/example-box.scad
```

With Claude Code, just describe what you want:

```
> make me a phone stand with adjustable angle
```

## Render Commands

```bash
./scripts/render.sh models/file.scad                             # Preview PNG
./scripts/render.sh --hires models/file.scad                      # High-res PNG (1920x1440)
./scripts/render.sh --stl models/file.scad                        # STL export
./scripts/render.sh --3mf models/file.scad                        # 3MF export
./scripts/render.sh --camera=25,0,25,0,0,0,200 models/file.scad   # Custom camera
./scripts/render.sh -D 'wall=3' models/file.scad                  # Override parameters
```

Headless rendering is handled automatically via Xvfb when no display is available.

## Project Structure

```
models/      Source .scad files (one model per file)
lib/         Reusable OpenSCAD modules
  rounded.scad    Rounded cubes, plates, cylinders
  hardware.scad   Metric fasteners, standoffs, heat-set inserts
  text.scad       Labels, nameplates, circular text
  utils.scad      mirror_copy, grid, distribute, shell, fillet
scripts/     Render and setup scripts
wiki/        Comprehensive OpenSCAD reference (18 pages)
raw/         Scraped source documentation from Wikibooks and OpenSCAD.org
previews/    Rendered PNGs (gitignored)
exports/     STL/3MF output (gitignored)
```

## Wiki

The `wiki/` directory contains a comprehensive OpenSCAD reference synthesized from official documentation:

**Language** — [Fundamentals](wiki/language-fundamentals.md) · [3D Primitives](wiki/primitives-3d.md) · [2D Primitives](wiki/primitives-2d.md) · [Transformations](wiki/transformations.md) · [Booleans](wiki/boolean-operations.md) · [Extrusion](wiki/extrusion.md) · [Math](wiki/math-functions.md) · [Strings](wiki/string-functions.md) · [Control Flow](wiki/control-flow.md) · [Modules](wiki/modules-and-functions.md) · [Customizer](wiki/customizer.md)

**CLI & Automation** — [CLI Reference](wiki/cli-reference.md) · [Headless Rendering](wiki/headless-rendering.md) · [Import/Export](wiki/import-export.md)

**Workflow** — [AI Integration](wiki/ai-integration.md) · [3D Printing](wiki/3d-printing-workflow.md) · [Design Patterns](wiki/design-patterns.md)

## Library Modules

### rounded.scad
```scad
rounded_cube([60, 40, 10], radius=3);           // Rounded vertical edges
rounded_cube_all([60, 40, 10], radius=3);        // All edges rounded
rounded_plate([60, 40], radius=3, thickness=2);  // Thin plate
rounded_cylinder(h=20, r=10, rounding=2);        // Rounded top edge
```

### hardware.scad
```scad
screw_hole("M3", depth=10);              // Through-hole (clearance)
counterbore("M3", depth=10);             // Socket head recess
countersink("M3", depth=10);             // Flat head recess
standoff(h=8, outer_d=6, inner_d=3.2);  // PCB standoff
nut_trap("M3");                          // Hex nut pocket
heat_set_hole("M3", depth=5);           // Heat-set insert hole
```

### text.scad
```scad
label("v1.0", size=5, depth=0.5);                      // Embossed/engraved text
label_plate("POWER", plate_size=[40, 15]);               // Text on a plate
circular_text("OPENSCAD", r=20, size=5);                 // Arc text
```

### utils.scad
```scad
mirror_copy([1,0,0]) { ... }            // Mirror and keep original
distribute(15) { a(); b(); c(); }        // Space children along axis
grid([10,10], [3,3]) cylinder(h=5,r=2);  // 2D grid layout
circular_array(6, r=20) screw_hole();    // Circular pattern
fillet_2d(r=2) square([20,10]);          // Round inner corners
```

## Conventions

- **Parametric**: All dimensions as named variables — no magic numbers
- **Quality**: `$fn = $preview ? 60 : 120;` for fast preview, smooth export
- **Structure**: Parameters → Derived → Imports → Modules → Assembly
- **Z-fighting**: Use `eps = 0.01` offset in `difference()` operations
- **Naming**: kebab-case filenames (`cable-organizer.scad`)

## Requirements

- [OpenSCAD](https://openscad.org/) (installed via `setup.sh`)
- Xvfb for headless PNG rendering (installed via `setup.sh`)
- Python 3 + venv (optional, for wiki scraper)

## License

MIT
