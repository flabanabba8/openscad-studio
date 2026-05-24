# 3D Print Design Guidelines

Comprehensive reference for designing printable models. Apply these rules when creating any model intended for FDM or resin printing.

## FDM Printer Constraints

### Wall Thickness
| Nozzle | Min Wall | Recommended | Structural |
|--------|----------|-------------|------------|
| 0.4mm  | 0.8mm   | 1.2mm       | 1.6mm+     |
| 0.6mm  | 1.2mm   | 1.8mm       | 2.4mm+     |
| 0.8mm  | 1.6mm   | 2.4mm       | 3.2mm+     |

Rule: minimum wall = 2x nozzle diameter. Recommended = 3x. Structural = 4x.

### Tolerances
```openscad
// Standard tolerance variables — tune per printer
tolerance  = 0.3;   // Parts that mate (lid/base, insert/socket)
press_fit  = 0.1;   // Tight interference fit (bearing press-in)
loose_fit  = 0.5;   // Sliding or easy-assembly fit
thread_tol = 0.4;   // Printed threads (larger due to layer lines)
```

Test with a tolerance calibration model first. PLA shrinks ~0.3-0.5%, PETG ~0.5-0.8%, ABS ~0.7-1.0%.

### Overhangs & Supports
- **0-45 deg from vertical:** Prints fine unsupported
- **45-60 deg:** May print but with surface quality loss
- **60-90 deg (horizontal):** Requires support or redesign

**Strategies to avoid supports:**
- Chamfer bottom edges of overhangs at 45 deg
- Use teardrop profiles for horizontal holes (pointed top instead of round)
- Split model so overhangs become flat-on-bed surfaces
- Add 45-deg support ribs built into the design

```openscad
// Teardrop hole — prints without support unlike circular holes
module teardrop_hole(d, h) {
    union() {
        cylinder(h = h, d = d);
        // 45-deg peak fills the top overhang
        translate([0, 0, h/2])
            rotate([0, 0, 45])
                cylinder(h = h, d1 = d/sqrt(2), d2 = 0, $fn = 4);
    }
}
```

### Bridging
- **Max clean bridge:** ~40-60mm depending on material and cooling
- **Longer bridges:** Add support pillars, split into sections, or use ribs underneath
- **Bridge direction:** Perpendicular to the longest span is strongest

### Elephant Foot Compensation
First layer squishes wider than designed. Compensate with a bottom-edge chamfer:

```openscad
chamfer = 0.4;  // Match your first layer height

module elephant_foot_chamfer(size, chamfer) {
    difference() {
        children();
        // Cut a 45-deg chamfer ring around the bottom edge
        translate([0, 0, -eps])
            difference() {
                cube([size[0] + eps*2, size[1] + eps*2, chamfer + eps]);
                translate([chamfer, chamfer, 0])
                    cube([size[0] - chamfer*2, size[1] - chamfer*2, chamfer*2]);
            }
    }
}
```

### Minimum Feature Sizes
| Feature | Minimum (0.4mm nozzle) |
|---------|----------------------|
| Wall thickness | 0.8mm |
| Hole diameter | 1.5mm (drill out smaller) |
| Embossed text height | 0.6mm raised |
| Engraved text depth | 0.5mm deep |
| Pin/peg diameter | 2.0mm |
| Slot width | 1.0mm |
| Detail/emboss | 0.4mm (1 nozzle width) |

### Layer Height Impact
| Layer Height | Use Case | Detail Level |
|-------------|----------|-------------|
| 0.08-0.12mm | Fine detail, text, miniatures | Excellent |
| 0.16-0.20mm | General purpose, functional parts | Good |
| 0.24-0.28mm | Fast prototypes, structural parts | Adequate |
| 0.32mm+ | Draft/test prints only | Low |

## Resin Printer Considerations

Resin printers have different constraints:
- **Min wall:** 0.5mm (much thinner than FDM)
- **No overhang limit** (but needs support contact points)
- **Drainage holes required** for hollow models (1.5mm+ diameter)
- **Suction cups:** Avoid large flat surfaces parallel to the build plate
- **Tolerances tighter:** 0.1-0.15mm typical
- **Cure shrinkage:** ~0.1-0.3% depending on resin

## Print Orientation Strategy

Choose orientation based on priority:

| Priority | Orientation Rule |
|----------|-----------------|
| Strength | Layer lines perpendicular to stress direction |
| Surface quality | Visible faces away from supports |
| Accuracy | Critical dimensions on X/Y axis (not Z) |
| Speed | Minimize height, maximize bed contact |
| No supports | Overhangs under 45deg, flat bottom |

**Common orientations:**
- **Enclosures:** Open face up (no supports needed for cavity)
- **Brackets:** Standing on the mounting face
- **Cylinders:** Standing upright (round cross-section preserved)
- **Complex parts:** Tilted 30-45deg to balance all factors

## Multi-Part Design

When a model exceeds bed size or benefits from assembly:

```openscad
// Alignment pin and socket for multi-part assembly
pin_d = 4;
pin_h = 5;
pin_tol = 0.2;

module alignment_pin() {
    cylinder(h = pin_h, d = pin_d);
}

module alignment_socket() {
    cylinder(h = pin_h + 0.5, d = pin_d + pin_tol * 2);
}
```

**Splitting rules:**
- Split along flat planes (not curved surfaces)
- Add 2+ alignment pins per joint for rotation prevention
- Add screw bosses or glue channels for permanent assembly
- Mark split faces with engraved part numbers

## Material-Specific Notes

| Material | Shrinkage | Tolerance Add | Strengths | Weaknesses |
|----------|-----------|---------------|-----------|------------|
| PLA | 0.3-0.5% | +0.1mm | Easy, rigid, detail | Brittle, heat-sensitive |
| PETG | 0.5-0.8% | +0.15mm | Tough, water-resistant | Strings, slight flex |
| ABS | 0.7-1.0% | +0.2mm | Heat-resistant, strong | Warps, needs enclosure |
| TPU | 1-2% | +0.3mm | Flexible, durable | Hard to print, slow |
| ASA | 0.7-1.0% | +0.2mm | UV-resistant, like ABS | Fumes, needs enclosure |
