# Extrusion

Extrusion creates 3D solids from 2D shapes. OpenSCAD provides two extrusion commands plus supporting operations.

## linear_extrude

Pushes a 2D shape along a vector (default: Z axis) to create a 3D solid.

```scad
linear_extrude(height, center, convexity, twist, slices, scale, $fn) { 2D_shape; }
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `height` | - | Extrusion distance (must be positive) |
| `center` | `false` | `true`: centers on z=0; `false`: z=0 to height |
| `convexity` | 1 | Max transparency intersections (for preview); use 10 |
| `twist` | 0 | Degrees of rotation during extrusion; 360=one revolution |
| `slices` | auto | Intermediate Z-axis layers (increases with twist) |
| `scale` | 1 | Scale factor at top; scalar or `[sx, sy]` vector |
| `segments` | - | Adds polygon vertices for smoother twisted geometry |
| `v` | `[0,0,1]` | Extrusion direction vector (dev snapshot only) |
| `$fn` | - | Resolution control for curved 2D shapes |

### Basic extrusion
```scad
linear_extrude(10)
    circle(r=5);

linear_extrude(20, center=true)
    square([10, 15], center=true);
```

### Twist
Rotates the 2D shape as it extrudes. Follows the left-hand rule.

```scad
// Twisted column
linear_extrude(height=50, twist=360, slices=100)
    square([10, 10], center=true);

// Half-twist ribbon
linear_extrude(height=30, twist=180, slices=50)
    square([20, 2], center=true);
```

### Scale
Tapers the extrusion. Scalar applies uniformly; vector scales X and Y independently.

```scad
// Pyramid from square
linear_extrude(height=20, scale=0)
    square(10, center=true);

// Flared shape
linear_extrude(height=15, scale=2)
    circle(r=5);

// Asymmetric taper
linear_extrude(height=20, scale=[1, 3])
    square([10, 5], center=true);
```

### Combined twist + scale
```scad
linear_extrude(height=40, twist=90, scale=0.5, slices=50)
    square([15, 15], center=true);
```

**Important:** Extrusion always operates on the XY projection (shadow) of the 2D shape. Z-coordinate information in 2D shapes is ignored.

## rotate_extrude

Spins a 2D shape around the Z-axis to create a solid of revolution (like a lathe).

```scad
rotate_extrude(angle, convexity, $fn) { 2D_shape; }
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `angle` | 360 | Sweep degrees (v2019.05+) |
| `start` | 0 | Starting angle (dev snapshot) |
| `convexity` | 1 | Max transparency intersections; use 10 |
| `$fn`/`$fa`/`$fs` | - | Resolution of the revolution |

### Constraints
- The 2D shape **must** lie entirely on one side of the Y-axis (all x >= 0 or all x <= 0)
- Shapes crossing the Y-axis cause a warning and are ignored
- Touching the Y-axis is allowed only as a line, not a point (no zero-thickness edges)

### Basic revolution
```scad
// Donut/torus
rotate_extrude($fn=60)
    translate([15, 0])
        circle(r=5);

// Bowl shape
rotate_extrude()
    polygon([[0,0], [20,0], [20,5], [18,5], [18,2], [0,2]]);
```

### Partial revolution
```scad
// Quarter pipe
rotate_extrude(angle=90, $fn=60)
    translate([20, 0])
        circle(r=5);

// Half ring
rotate_extrude(angle=180)
    translate([10, 0])
        square([3, 5]);
```

### Transformation effects on 2D shapes before rotate_extrude
- **translate X**: Changes diameter of revolution
- **translate Y**: Shifts result in Z direction
- **translate Z**: No effect (projected to XY)
- **rotate X/Y**: Distorts cross-section (projected shadow used)
- **rotate Z**: Rotates the cross-section

```scad
// Vase profile
rotate_extrude($fn=80)
    polygon([
        [0, 0], [15, 0], [12, 5], [10, 15],
        [11, 25], [14, 35], [13, 40],
        [0, 40]
    ]);
```

**Cannot produce:** Helixes, screws, or spiral shapes. Use `linear_extrude` with `twist` for those.

## surface

Creates 3D geometry from heightmap data.

```scad
surface(file, center, invert, convexity);
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `file` | - | Path to heightmap file (text or PNG) |
| `center` | `false` | Center the surface on XY origin |
| `invert` | `false` | Invert height values |
| `convexity` | 1 | Preview transparency setting |

### Text format
Space or tab-separated numbers. Lines starting with `#` are comments. Empty lines ignored.

```
# heightmap.dat
10 9 8 7 6
9 8 7 6 5
8 7 6 5 4
```

### PNG format
Grayscale values scaled to 0-100 range. Height = 0.2126R + 0.7152G + 0.0722B.

```scad
surface(file="terrain.png", center=true);
```

## projection

Projects 3D geometry onto the XY plane to create a 2D shape. See [2D Primitives](primitives-2d.md#projection).

```scad
projection(cut=false) { ... }   // Silhouette
projection(cut=true) { ... }    // Cross-section at z=0
```
