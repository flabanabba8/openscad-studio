# Common OpenSCAD Patterns

Reference patterns for the new-model skill. Copy and adapt as needed.

## Parametric Enclosure (Box with Lid)

```openscad
// Hollow box using difference
module box(size, wall) {
    difference() {
        cube(size);
        translate([wall, wall, wall])
            cube([size[0]-wall*2, size[1]-wall*2, size[2]]);
    }
}
```

## Shell (Hollow Any Shape)

```openscad
// Hollow out a 3D shape with uniform wall thickness
module shell(thickness) {
    difference() {
        children();
        // Scale slightly smaller
        s = 1 - thickness * 2 / 100; // approximate
        scale([s, s, s]) children();
    }
}

// Better approach: use minkowski for uniform offset
module shell_exact(thickness) {
    difference() {
        children();
        minkowski() {
            children();
            sphere(r = -thickness); // negative won't work — use offset in 2D instead
        }
    }
}
```

## Fillet Between Two Surfaces

```openscad
// 2D fillet at a corner, then extrude
module fillet(r, h) {
    translate([r, r, 0])
    difference() {
        cube([r, r, h]);
        translate([0, 0, -eps])
            cylinder(h = h + eps * 2, r = r);
    }
}
```

## Living Hinge (Thin Flexible Section)

```openscad
// Serpentine cuts for a living hinge in printed parts
module living_hinge(width, length, thickness = 0.4, cuts = 8, gap = 1) {
    cut_spacing = length / cuts;
    difference() {
        cube([width, length, thickness * 3]);
        for (i = [0 : cuts - 1]) {
            offset = (i % 2 == 0) ? 0 : width * 0.3;
            translate([offset, i * cut_spacing, -eps])
                cube([width * 0.7, gap, thickness * 3 + eps * 2]);
        }
    }
}
```

## Screw Boss (Internal Mounting Post)

```openscad
use <../lib/hardware.scad>
module screw_boss(h, screw = "M3") {
    dims = metric_screw(screw);
    difference() {
        cylinder(h = h, d = dims[3] + 3);
        translate([0, 0, -eps])
            cylinder(h = h + eps * 2, d = dims[2]); // tap hole
    }
}
```

## Snap Fit Clip

```openscad
// Simple cantilever snap fit
module snap_clip(length = 10, width = 5, thickness = 1.2, overhang = 0.8) {
    // Beam
    cube([width, thickness, length]);
    // Hook at top
    translate([0, 0, length])
        cube([width, thickness + overhang, thickness]);
}
```

## Dovetail Joint

```openscad
module dovetail_2d(width = 10, height = 5, taper = 2) {
    polygon([
        [-width/2 + taper, 0],
        [width/2 - taper, 0],
        [width/2, height],
        [-width/2, height]
    ]);
}

module dovetail(width, height, length) {
    linear_extrude(height = length)
        dovetail_2d(width, height);
}
```

## Thread Profile (Simplified)

```openscad
// Simple external thread using linear_extrude with twist
module simple_thread(d, pitch, length, starts = 1) {
    segments = length / pitch * 360;
    linear_extrude(height = length, twist = -segments * starts, slices = length / pitch * 30)
        translate([d / 2 - pitch / 2, 0, 0])
            circle(d = pitch * 0.6, $fn = 3);
}
```

## Grid/Ventilation Pattern

```openscad
// Rectangular vent holes
module vent_grid(area, hole = [2, 8], spacing = [4, 10], depth = 5) {
    nx = floor(area[0] / spacing[0]);
    ny = floor(area[1] / spacing[1]);
    offset_x = (area[0] - nx * spacing[0]) / 2 + (spacing[0] - hole[0]) / 2;
    offset_y = (area[1] - ny * spacing[1]) / 2 + (spacing[1] - hole[1]) / 2;
    for (x = [0 : nx - 1], y = [0 : ny - 1]) {
        translate([offset_x + x * spacing[0], offset_y + y * spacing[1], -eps])
            cube([hole[0], hole[1], depth + eps * 2]);
    }
}
```

## Rounded Edge via Minkowski

```openscad
// Add rounded edges to any 2D shape, then extrude
module rounded_extrude(height, r) {
    minkowski() {
        linear_extrude(height = height - r)
            offset(r = -r)
                children();
        sphere(r = r);
    }
}
```

## PCB Standoff Layout

```openscad
use <../lib/hardware.scad>
// Mount a PCB with given hole positions
module pcb_standoffs(holes, h = 5, screw = "M2.5") {
    for (pos = holes) {
        translate([pos[0], pos[1], 0])
            standoff(h = h, outer_d = 5, inner_d = metric_screw(screw)[2]);
    }
}

// Example: Arduino Uno mounting holes
// pcb_standoffs([[14, 2.54], [66.04, 7.62], [66.04, 35.56], [15.24, 50.8]]);
```

---

## Print-Specific Patterns

### Elephant Foot Chamfer

```openscad
// Apply to bottom edges of any bed-contact face
chamfer = 0.4;  // Match first layer height

// Simple version for cubes
module chamfered_cube(size, chamfer) {
    hull() {
        translate([0, 0, chamfer])
            cube([size[0], size[1], size[2] - chamfer]);
        translate([chamfer, chamfer, 0])
            cube([size[0] - chamfer*2, size[1] - chamfer*2, size[2]]);
    }
}
```

### Teardrop Hole (Support-Free Horizontal Holes)

```openscad
// Use instead of cylinder for horizontal through-holes
// The pointed top avoids the need for support material
module teardrop(d, h) {
    rotate([90, 0, 0])
    union() {
        cylinder(h = h, d = d, center = true);
        translate([0, d/4, 0])
            rotate([0, 0, 45])
                cube([d/sqrt(2)/2, d/sqrt(2)/2, h], center = true);
    }
}
```

### Alignment Pins for Multi-Part Models

```openscad
// Add to split faces of multi-part assemblies
pin_d   = 4;
pin_h   = 5;
pin_tol = 0.2;

module alignment_pin() {
    // Slight taper for easy insertion
    cylinder(h = pin_h, d1 = pin_d, d2 = pin_d - 0.3);
}

module alignment_socket(depth = 0) {
    d = depth > 0 ? depth : pin_h + 0.5;
    cylinder(h = d, d = pin_d + pin_tol * 2);
}
```

### Support Rib (Structural Reinforcement)

```openscad
// Triangular support rib — avoids overhangs > 45deg
module support_rib(height, depth, thickness = 2) {
    linear_extrude(height = thickness)
        polygon([[0, 0], [depth, 0], [0, height]]);
}

// Example: reinforce a shelf bracket
// translate([0, 0, 0]) support_rib(20, 20, 3);
```

### Captive Nut Slot (Insert from Side)

```openscad
use <../lib/hardware.scad>
// Drop-in nut trap with insertion channel
module captive_nut(size = "M3", wall = 2) {
    dims = metric_screw(size);
    w = dims[5] / cos(30) + 0.3;  // hex diameter
    h = dims[6] + 0.2;            // nut height + clearance
    // Hex pocket
    cylinder(h = h, d = w, $fn = 6);
    // Insertion slot (open one side)
    translate([0, -w/2, 0])
        cube([wall + w, w, h]);
}
```

### Print-in-Place Hinge

```openscad
// Two-part hinge that prints assembled with clearance
module print_in_place_hinge(pin_d = 4, length = 10, gap = 0.3) {
    // Pin (inner part)
    cylinder(h = length, d = pin_d);
    // Socket (outer part)
    difference() {
        cylinder(h = length, d = pin_d + gap*2 + 2);
        translate([0, 0, -eps])
            cylinder(h = length + eps*2, d = pin_d + gap*2);
    }
}
```

### Text Engraving (Print-Optimized)

```openscad
// Engraved text sized for FDM readability
// min_size: 8mm for 0.4mm nozzle, 6mm for 0.25mm nozzle
module print_label(txt, size = 8, depth = 0.6) {
    // Use difference() with parent:
    // difference() { parent(); translate(...) print_label("V1"); }
    linear_extrude(height = depth + eps)
        text(txt, size = size, font = "Liberation Sans:style=Bold",
             halign = "center", valign = "center");
}
```
