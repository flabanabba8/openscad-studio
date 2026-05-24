# Transformations

Transformations modify child geometry. They are applied right-to-left when stacked, and can be nested for cascading effects.

## translate

Moves objects along a displacement vector.

```scad
translate([x, y, z]) { ... }
translate(v) children();        // v is [x,y,z]
```

```scad
translate([10, 0, 5]) cube(5);
translate([0, 20, 0]) {
    sphere(5);
    cylinder(h=10, r=2);
}
```

## rotate

Rotates objects by degrees. Uses the **right-hand rule**: thumb along positive axis, fingers show rotation direction.

```scad
// Multi-axis rotation (applied X, then Y, then Z)
rotate([deg_x, deg_y, deg_z]) { ... }

// Rotation around arbitrary axis
rotate(a=angle, v=[x, y, z]) { ... }

// 2D: rotates around Z only
rotate(angle) { ... }
```

```scad
rotate([90, 0, 0]) cube(10);           // Rotate 90 around X
rotate(45, [0, 0, 1]) cube(10);        // 45 degrees around Z
rotate([0, 0, 45]) square(10);         // 2D rotation
```

**Important:** Multi-axis `rotate([x,y,z])` applies rotations in order X, then Y, then Z. This is not the same as three separate rotations.

## scale

Multiplies object dimensions by scale factors. This is multiplicative, not absolute.

```scad
scale([sx, sy, sz]) { ... }
```

```scad
scale([2, 1, 0.5]) sphere(10);     // Ellipsoid
scale([1, 1, 3]) cylinder(h=5, r=3); // Stretched cylinder
```

**Note:** Using 0 for any axis creates a 2D projection. Negative values mirror.

## resize

Sets **absolute** dimensions (unlike scale which is multiplicative). Slower than `scale()`.

```scad
resize([x, y, z]) { ... }
resize([x, y, z], auto=true) { ... }
resize([x, y, z], auto=[true, true, false]) { ... }
```

| Parameter | Description |
|-----------|-------------|
| `newsize` | Target dimensions; 0 = unchanged |
| `auto` | Auto-scale zero dimensions proportionally |

```scad
resize([30, 0, 0]) sphere(10);                    // X=30, Y/Z unchanged
resize([30, 0, 0], auto=true) sphere(10);          // X=30, Y/Z scaled proportionally
resize([30, 60, 0], auto=[false,false,true]) cube(10); // Z auto-scaled
```

## mirror

Creates a mirror image across a plane through the origin. The argument is the **normal vector** of the mirror plane.

```scad
mirror([x, y, z]) { ... }
```

```scad
mirror([1, 0, 0]) cube(10);     // Mirror across YZ plane (flip X)
mirror([0, 1, 0]) cube(10);     // Mirror across XZ plane (flip Y)
mirror([1, 1, 0]) cube(10);     // Mirror across diagonal plane
```

**Note:** `mirror` replaces the original. To keep both, use a helper module:
```scad
module mirror_copy(v) {
    children();
    mirror(v) children();
}
```

## multmatrix

Applies a 4x4 affine transformation matrix. Supports shearing (unique to this transform).

```scad
multmatrix(m) { ... }
```

Matrix structure (4x3 or 4x4):
```
[[scaleX,  shearXY, shearXZ, transX],
 [shearYX, scaleY,  shearYZ, transY],
 [shearZX, shearZY, scaleZ,  transZ],
 [0,       0,       0,       1     ]]   // Optional row
```

```scad
// Rotation + translation via matrix
angle = 45;
multmatrix([
    [cos(angle), -sin(angle), 0, 10],
    [sin(angle),  cos(angle), 0, 20],
    [0,           0,          1, 30]
]) cylinder(r=10, h=10);

// Shear in XY
multmatrix([
    [1, 0.5, 0, 0],
    [0, 1,   0, 0],
    [0, 0,   1, 0]
]) cube(10);
```

## color

Applies RGBA color. **Preview only** -- ignored in STL/3MF export.

```scad
color("name") { ... }
color("name", alpha) { ... }
color([r, g, b]) { ... }           // 0.0 to 1.0
color([r, g, b, a]) { ... }
color("#rrggbb") { ... }
color("#rrggbbaa") { ... }
color("#rgb") { ... }
```

```scad
color("red") cube(10);
color([0.5, 0.5, 0.5]) sphere(5);
color("#FF6600", 0.5) cylinder(h=10, r=5);
color([255, 128, 0] / 255) cube(5);    // Convert 0-255 to 0-1
```

**Named colors:** All CSS/SVG color names (case-insensitive): `red`, `green`, `blue`, `yellow`, `cyan`, `magenta`, `white`, `black`, `orange`, `purple`, `pink`, `gray`/`grey`, `brown`, `gold`, `silver`, `navy`, `teal`, `maroon`, `olive`, `lime`, `aqua`, `fuchsia`, `coral`, `salmon`, `khaki`, `indigo`, `violet`, `plum`, `orchid`, `sienna`, `peru`, `tan`, `linen`, `ivory`, `snow`, `honeydew`, `azure`, `lavender`, `thistle`, `wheat`, and many more. OpenSCAD adds `"transparent"` = `[0,0,0,0]`.

**Tip:** Draw transparent shapes after opaque ones so opaque shapes remain visible through them.

## offset (2D only)

Creates an interior or exterior outline of 2D shapes.

```scad
offset(r=value) { ... }             // Rounded corners
offset(delta=value) { ... }         // Angled corners
offset(delta=value, chamfer=true) { ... }  // Chamfered corners
```

| Parameter | Description |
|-----------|-------------|
| `r` | Radius mode: positive=outward, negative=inward (rounded) |
| `delta` | Distance mode: positive=outward, negative=inward (sharp) |
| `chamfer` | Boolean, only with `delta` mode |

**Fillet and round patterns:**
```scad
// Fillet interior corners
offset(r=-3) offset(delta=+3) square(20);

// Round exterior corners
offset(r=+3) offset(delta=-3) square(20);
```

## hull

Computes the convex hull of all child objects. Very useful for creating smooth transitions.

```scad
hull() { object1; object2; ... }
```

```scad
// Rounded rectangle via hull of 4 circles
hull() {
    translate([5, 5]) circle(5);
    translate([25, 5]) circle(5);
    translate([25, 15]) circle(5);
    translate([5, 15]) circle(5);
}

// Smooth transition between shapes
hull() {
    cube([20, 20, 1]);
    translate([5, 5, 30]) cube([10, 10, 1]);
}
```

**Performance tip:** For 3D shapes, it's more efficient to hull 2D circles and then `linear_extrude()` the result.

## minkowski

Computes the Minkowski sum of child objects. Effectively "traces" the second shape around the boundary of the first.

```scad
minkowski() { base_shape; tool_shape; }
```

```scad
// Cube with rounded edges
minkowski() {
    cube([10, 10, 2]);
    sphere(r=1);       // Adds 1mm rounding to all edges
}

// Cube with rounded vertical edges only
minkowski() {
    cube([10, 10, 2]);
    cylinder(r=2, h=0.01);  // Thin cylinder rounds only XY edges
}
```

**Performance warning:** CPU usage multiplies. For `$fn=100` with two cylinders: 100 x 100 = 10,000 operations. Keep `$fn` low for minkowski operations.

**Tip:** Subtract the tool shape dimensions from the base to maintain overall size:
```scad
// 20x20x5 box with 2mm rounded edges
minkowski() {
    cube([16, 16, 3]);   // 20-2*2, 20-2*2, 5-2*1
    sphere(r=2);
}
```

## fill (development snapshot)

Removes interior holes from 2D polygons without changing the outline.

```scad
fill() { ... }
```

```scad
linear_extrude(5) fill() text("O", size=20);  // Fills the hole in "O"
```
