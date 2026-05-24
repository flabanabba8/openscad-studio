# Boolean Operations (CSG)

Constructive Solid Geometry (CSG) combines 3D shapes using set operations. These are the fundamental building blocks of OpenSCAD modeling.

## union

Merges all children into a single solid. This is the default behavior when objects are placed together without an explicit boolean operation.

```scad
union() {
    cube([20, 10, 10]);
    translate([10, 0, 0])
        cylinder(h=10, r=5);
}
```

**Note:** An implicit `union()` wraps all top-level geometry. Explicit `union()` is rarely needed unless you want to group objects for a compound minkowski/hull input.

## difference

Subtracts all subsequent children from the first child. This is the most commonly used CSG operation for creating holes, cutouts, and cavities.

```scad
difference() {
    cube([20, 20, 10]);                          // Base shape (kept)
    translate([10, 10, -0.01])                   // Subtracted shapes
        cylinder(h=10.02, r=4);
}
```

**Critical: Use `eps` offset to prevent z-fighting.**

When the subtraction surface is coplanar (exactly touching) the base surface, OpenSCAD can produce rendering artifacts -- thin "skin" remnants or flickering faces. Always extend the cutting shape slightly beyond the base:

```scad
eps = 0.01;
difference() {
    cube([20, 20, 10]);
    translate([10, 10, -eps])
        cylinder(h=10 + eps*2, r=4);   // Extends 0.01 beyond both faces
}
```

**Multiple subtractions:**
```scad
difference() {
    cube([30, 30, 5]);                  // First child: base
    translate([5, 5, -eps])             // Second child: subtracted
        cylinder(h=5+eps*2, r=3);
    translate([25, 5, -eps])            // Third child: also subtracted
        cylinder(h=5+eps*2, r=3);
    translate([15, 25, -eps])           // Fourth child: also subtracted
        cylinder(h=5+eps*2, r=3);
}
```

## intersection

Keeps only the volume shared by all children. Useful for complex shapes that are hard to build additively.

```scad
intersection() {
    cube(15, center=true);
    sphere(r=10);
}
// Result: a cube with rounded corners (sphere-clipped cube)
```

```scad
// Lens shape
intersection() {
    sphere(r=10);
    translate([7, 0, 0]) sphere(r=10);
}
```

## intersection_for

Performs an intersection across iterations. Each iteration creates a child, and the result is the intersection of all iterations.

```scad
intersection_for(i = [0 : 2]) {
    rotate([0, 0, i * 60])
        cube([100, 20, 20], center=true);
}
// Result: hexagonal prism-like shape
```

## Modifier Characters for Debugging

These prefixes help debug complex CSG trees:

### `#` Highlight (Debug)
Shows the subtree in transparent pink, overlaid on the final render. Essential for debugging `difference()` operations.

```scad
difference() {
    cube(20);
    #translate([10, 10, -1])     // Shows the cylinder in pink
        cylinder(h=22, r=5);
}
```

### `%` Transparent (Background)
Renders the subtree as a transparent ghost. Does not contribute to the final geometry.

```scad
%cube(20);                       // Ghost cube for reference
sphere(r=12);                    // Solid sphere
```

### `*` Disable
Completely ignores the subtree.

```scad
difference() {
    cube(20);
    *translate([10,10,-1]) cylinder(h=22, r=5);  // Hole disabled
}
```

### `!` Show Only (Root)
Renders only this subtree, ignoring everything else. Useful to isolate a component.

```scad
difference() {
    cube(20);
    !translate([10,10,0]) cylinder(h=22, r=5);   // Shows only the cylinder
}
```

## Common Patterns

### Hollowing (Shell)
```scad
wall = 2;
difference() {
    cube([30, 20, 15]);
    translate([wall, wall, wall])
        cube([30-wall*2, 20-wall*2, 15]);   // Open top
}
```

### Through-hole
```scad
eps = 0.01;
difference() {
    cube([20, 20, 10]);
    translate([10, 10, -eps])
        cylinder(h=10+eps*2, d=6);
}
```

### Slot / Channel
```scad
eps = 0.01;
difference() {
    cube([40, 20, 10]);
    translate([10, -eps, 5])
        cube([20, 20+eps*2, 6]);    // Through-slot in Y direction
}
```

### Combining Operations
```scad
eps = 0.01;
difference() {
    union() {
        cube([30, 30, 5]);                // Base plate
        translate([15, 15, 5])
            cylinder(h=10, r=8);          // Boss on top
    }
    translate([15, 15, -eps])
        cylinder(h=15+eps*2, r=3);        // Through-hole
}
```
