---
name: new-model
description: Create a new parametric OpenSCAD model from a text description. Use when user wants to design something new or says "make me a..."
user_invocable: true
argument-hint: "description of what to model (e.g., 'a phone stand with adjustable angle')"
---

# New Model

Create a parametric OpenSCAD model from a description, render it, and iterate.

## Steps

1. Parse the description from `$ARGUMENTS`
2. **Ask for printer constraints** (if not already known): printer type (FDM/resin), nozzle size, build volume, material. These inform wall thickness, tolerances, and overhang limits.
3. Choose a kebab-case filename (e.g., `phone-stand.scad`)
4. Identify useful library modules from `lib/`:
   - `rounded.scad` — enclosures, plates, rounded shapes
   - `hardware.scad` — screw holes, standoffs, mechanical parts
   - `text.scad` — labels, nameplates
   - `utils.scad` — mirror_copy, distribute, grid, eps
5. Create `models/<name>.scad` following the required structure (see below)
6. Render: `./scripts/render.sh models/<name>.scad`
7. View the PNG with Read tool
8. Describe the result — check the visual inspection checklist for print issues
9. Ask what to change. Iterate until the user is satisfied.

## Required File Structure

```openscad
// <Title> — <one-line description>

// === Parameters ===
<all dimensions as named variables with comments>

// Quality
$fn = $preview ? 60 : 120;

// === Derived ===
eps = 0.01;
<computed values>

// === Library Imports ===
use <../lib/relevant.scad>

// === Modules ===
module component_name() { ... }

// === Assembly ===
component_name();
```

## Required Parameter Block

Every model for 3D printing must include these tolerance/print variables:

```openscad
// Print tolerances (tune per printer)
tolerance  = 0.3;   // Mating parts clearance
press_fit  = 0.1;   // Interference fit
loose_fit  = 0.5;   // Sliding fit
chamfer    = 0.4;   // Elephant foot compensation on bottom edges
```

## Design Guidelines

- Every dimension must be a named variable — no magic numbers
- Group related parameters with comments
- Use `eps = 0.01` in `difference()` to prevent z-fighting
- Prefer `hull()` over complex polygons for organic shapes
- Use `$preview` ternary for quality control
- Test with small `$fn` first, increase for export
- **Min wall thickness:** 2x nozzle (0.8mm), prefer 1.2mm+
- **Avoid overhangs > 45deg** — use chamfers, teardrops for horizontal holes
- **Add bottom chamfer** for elephant foot compensation on bed-contact edges
- **Design for orientation** — think about which face hits the bed first
- See `references/PRINT-GUIDELINES.md` for detailed FDM/resin rules
