# 3D Printing Workflow

Design-to-print pipeline using OpenSCAD.

## Pipeline Overview

```
Description → .scad code → Preview PNG → Iterate → STL/3MF → Slicer → Print
```

1. Define the part's purpose, dimensions, and constraints
2. Write parametric OpenSCAD code
3. Render preview images for visual inspection
4. Iterate on design until correct
5. Export mesh (STL or 3MF)
6. Import into slicer (Cura, PrusaSlicer, etc.)
7. Print

## Design for Printing

### Tolerances

Real prints differ from the CAD model. Account for:

| Consideration | Typical Value | Purpose |
|---------------|---------------|---------|
| **Clearance** | 0.2-0.5mm | Gap between moving/mating parts |
| **Press fit** | -0.1 to -0.2mm | Parts that snap together |
| **Loose fit** | 0.3-0.5mm | Parts that slide freely |
| **Screw holes** | +0.2mm diameter | Threads cut into plastic |
| **Heat-set inserts** | -0.2mm diameter | Melted into plastic |

```scad
tolerance = 0.3;   // Printer-specific; adjust per machine

// Lid that fits inside a box
lid_width = box_inner_width - tolerance;
lid_depth = box_inner_depth - tolerance;
```

### Wall Thickness

- **Minimum:** 1.2mm (3 perimeters at 0.4mm nozzle)
- **Structural:** 2-3mm
- **Heavy duty:** 4-5mm

```scad
wall = 2;  // Good default for most applications
```

### Overhangs and Bridges

- **Max overhang without support:** ~45 degrees
- **Max bridge span:** ~10-15mm (material dependent)
- **Design around supports:** Prefer chamfers over overhangs

```scad
// Chamfered overhang (printable without support)
module chamfered_shelf(width, depth, thickness) {
    cube([width, depth, thickness]);
    // 45-degree support chamfer
    translate([0, 0, -depth])
        rotate([45, 0, 0])
            cube([width, depth * sqrt(2), thickness]);
}
```

### Hole Accuracy

Circular holes are undersized due to polygon approximation. Compensate:

```scad
// Screw hole with clearance
module screw_clearance(d, h) {
    // Add tolerance and compensate for polygon inscribing
    adjusted_d = (d + 0.4) / cos(180 / $fn);
    cylinder(h=h, d=adjusted_d);
}
```

Or use the project's `lib/hardware.scad` which has pre-compensated dimensions.

### Layer Lines

- **Strength:** Parts are weakest along layer lines (Z-axis)
- **Appearance:** Visible on curved surfaces
- **Resolution:** Typical layers 0.1-0.3mm

Design with print orientation in mind:
```scad
// Orient this bracket so load is across layers, not along them
// Print flat (lying down) for maximum strength
```

## Parametric Best Practices

### All dimensions as variables

```scad
// === Parameters ===
width = 60;
depth = 40;
height = 25;
wall = 2;
corner_r = 3;
tolerance = 0.3;
screw = "M3";

// === Derived ===
eps = 0.01;
inner_w = width - wall * 2;
inner_d = depth - wall * 2;
inner_h = height - wall;
```

### Group related parameters

```scad
/* [Enclosure] */
width = 60;
depth = 40;
height = 25;

/* [Construction] */
wall = 2;
corner_r = 3;

/* [Printer Settings] */
tolerance = 0.3;
layer_h = 0.2;
nozzle_d = 0.4;
```

### Quality control

```scad
$fn = $preview ? 60 : 120;
```

This gives fast previews during design and smooth exports for printing.

### Test prints

Design test components as separate modules:

```scad
module tolerance_test() {
    // Quick print to verify fit
    difference() {
        cube([20, 20, 5]);
        for (i = [0:4]) {
            tol = 0.1 + i * 0.1;  // 0.1, 0.2, 0.3, 0.4, 0.5
            translate([4 + i * 3, 10, -eps])
                cylinder(h=5+eps*2, d=5+tol);
        }
    }
}
```

## Export Formats

### STL
- **Universal** compatibility
- No color/material data
- Larger files
- Use for: Everything, especially if slicer is older

### 3MF
- **Modern** format, recommended for new projects
- Smaller files (compressed)
- Supports color and material info
- Use for: PrusaSlicer, Cura 5+, BambuStudio

```bash
# STL export
./scripts/render.sh --stl models/part.scad

# 3MF export
./scripts/render.sh --3mf models/part.scad
```

## Common Slicer Settings

These affect how the STL is printed but are set in the slicer, not OpenSCAD:

| Setting | Typical | Notes |
|---------|---------|-------|
| Layer height | 0.2mm | Balance of speed and quality |
| Infill | 15-20% | Higher for structural parts |
| Perimeters | 3-4 | More = stronger walls |
| Top/bottom layers | 4-5 | For solid top/bottom surfaces |
| Support | As needed | For overhangs >45 degrees |
| Brim/raft | For adhesion | Small or tall parts |

## Validation Checklist

Before exporting for printing:

- [ ] Preview looks correct from multiple angles
- [ ] All holes are through-holes (no zero-thickness walls)
- [ ] Wall thickness >= 1.2mm everywhere
- [ ] Tolerances added for mating surfaces
- [ ] `$fn` is high enough for smooth curves (120+)
- [ ] Export completes without errors/warnings
- [ ] STL file opens cleanly in slicer
- [ ] No "non-manifold" warnings in slicer
- [ ] Print orientation considered for strength

## Quick Reference: OpenSCAD Studio Commands

```bash
# Preview
./scripts/render.sh models/part.scad

# High-res preview
./scripts/render.sh --hires models/part.scad

# Export STL
./scripts/render.sh --stl models/part.scad

# Export 3MF
./scripts/render.sh --3mf models/part.scad

# Override parameters
./scripts/render.sh -D 'wall=3' -D 'tolerance=0.4' models/part.scad
```
