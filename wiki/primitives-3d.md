# 3D Primitives

## cube

Creates a rectangular prism (box).

```scad
cube(size);                           // Scalar: equal sides
cube([width, depth, height]);         // Vector: rectangular
cube(size, center=true);              // Centered at origin
cube([x, y, z], center=true);
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `size` | `[1,1,1]` | Scalar or `[x,y,z]` vector |
| `center` | `false` | `false`: corner at origin; `true`: centered |

```scad
cube(10);                    // 10x10x10 cube, corner at origin
cube([30, 20, 10]);          // Rectangular box
cube([30, 20, 10], true);   // Centered at origin
```

## sphere

Creates a sphere centered at origin.

```scad
sphere(r=radius);
sphere(d=diameter);          // v2014.03+, must be named
sphere(r=5, $fn=100);       // High resolution
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `r` | 1 | Radius |
| `d` | - | Diameter (named parameter only) |
| `$fn`/`$fa`/`$fs` | - | Resolution control |

Resolution is based on sphere size and `$fa`/`$fs`/`$fn` variables.

## cylinder

Creates a cylinder, cone, or truncated cone.

```scad
cylinder(h, r);                    // Cylinder
cylinder(h, r1, r2);              // Cone/frustum
cylinder(h, d=diameter);          // Diameter form
cylinder(h, d1=bottom, d2=top);   // Diameter cone
cylinder(h, r, center=true);      // Centered on Z
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `h` | 1 | Height |
| `r` | 1 | Radius (sets both r1 and r2) |
| `r1` | 1 | Bottom radius |
| `r2` | 1 | Top radius |
| `d` | - | Diameter (sets r1=r2=d/2) |
| `d1` | - | Bottom diameter |
| `d2` | - | Top diameter |
| `center` | `false` | `false`: z 0..h; `true`: z -h/2..h/2 |

**Cones:** Set r1 or r2 to 0 for a pointed cone, or use different values for a frustum.

```scad
cylinder(h=20, r=5);                  // Standard cylinder
cylinder(h=20, r1=10, r2=5);          // Truncated cone
cylinder(h=20, r1=10, r2=0);          // Pointed cone
cylinder(h=20, d1=20, d2=0);          // Same cone, diameter form
```

**Low `$fn` creates regular polygons:**
```scad
cylinder(h=10, r=10, $fn=3);   // Triangular prism
cylinder(h=10, r=10, $fn=4);   // Square prism (diamond orientation)
cylinder(h=10, r=10, $fn=6);   // Hexagonal prism
cylinder(h=10, r=10, $fn=8);   // Octagonal prism
```

### Undersized Holes Problem

When using `cylinder()` with `difference()`, holes are undersized because OpenSCAD inscribes polygons inside the circle. The actual midpoint radius of an n-sided polygon with circumscribed radius r is:

```
r_actual = r * cos(180/n)
```

**To get a hole of exact radius r_desired:**
```scad
r_corrected = r_desired / cos(180 / $fn);
```

Or simply use a higher `$fn` value for holes.

## polyhedron

Creates arbitrary 3D geometry from vertices and faces.

```scad
polyhedron(points, faces, convexity);
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `points` | `undef` | Vector of `[x,y,z]` vertices |
| `faces` | `undef` | Vector of face definitions (vertex indices) |
| `convexity` | 1 | Max ray penetration count (for preview) |

### Winding Order

**Critical:** Face vertices must be ordered **clockwise when viewed from outside** (or use the **left-hand rule**: thumb pointing away from face, fingers curl in point order).

```scad
// Simple pyramid
polyhedron(
    points = [
        [0,0,0], [10,0,0], [10,10,0], [0,10,0],  // Base
        [5,5,10]                                     // Apex
    ],
    faces = [
        [0,1,2,3],    // Bottom (clockwise from below)
        [4,1,0],       // Front
        [4,2,1],       // Right
        [4,3,2],       // Back
        [4,0,3]        // Left
    ]
);
```

### Manifold Requirements
- Exactly two faces must meet at every edge
- Faces sharing a vertex must be in the same cycle around that vertex
- Non-manifold geometry causes rendering errors

### Debugging Tips
- Use **F12** (Thrown Together) + **F5** (Preview) to highlight wrong-facing faces in pink
- Union with a cube and render (F6) -- if it disappears, geometry is invalid
- Use "Show Edges" to track point numbering
- Non-coplanar face points are auto-triangulated
