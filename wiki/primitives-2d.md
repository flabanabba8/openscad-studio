# 2D Primitives

All 2D primitives exist on the XY plane and render with 1-unit visual thickness in preview. They are typically used with `linear_extrude()` or `rotate_extrude()` to create 3D geometry.

## square

Creates a rectangle.

```scad
square(size);                    // Scalar: square
square([width, height]);         // Vector: rectangle
square(size, center=true);       // Centered at origin
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `size` | `[1,1]` | Scalar or `[x,y]` vector |
| `center` | `false` | `false`: corner at origin; `true`: centered |

```scad
square(10);                  // 10x10 square
square([30, 20]);            // 30x20 rectangle
square([30, 20], true);      // Centered rectangle
```

## circle

Creates a circle at the origin.

```scad
circle(r=radius);
circle(d=diameter);           // v2014.03+, must be named
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `r` | 1 | Radius |
| `d` | - | Diameter (named only) |
| `$fn`/`$fa`/`$fs` | - | Resolution control |

**Regular polygons via `$fn`:**
```scad
circle(r=10, $fn=3);    // Triangle
circle(r=10, $fn=4);    // Diamond (45-degree square)
circle(r=10, $fn=5);    // Pentagon
circle(r=10, $fn=6);    // Hexagon
circle(r=10, $fn=8);    // Octagon
```

**Ellipses:**
```scad
scale([2, 1]) circle(r=10);          // 2:1 ellipse
resize([40, 20]) circle(r=1);        // Exact dimensions
```

## polygon

Creates arbitrary 2D shapes, including concave shapes and shapes with holes.

```scad
polygon(points);
polygon(points, paths);
polygon(points, paths, convexity);
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `points` | `undef` | Vector of `[x,y]` coordinates |
| `paths` | `undef` | Traversal order; multiple paths create holes |
| `convexity` | 1 | Max inward curves; set to 10 for complex shapes |

### Simple polygon (no paths)
```scad
// Triangle
polygon([[0,0], [10,0], [5,10]]);

// L-shape
polygon([[0,0], [20,0], [20,10], [10,10], [10,20], [0,20]]);
```

### Polygon with holes
```scad
// Square with circular hole approximation
polygon(
    points = [
        // Outer square (0-3)
        [0,0], [20,0], [20,20], [0,20],
        // Inner circle points (4-11)
        [10+4,10], [10+2.83,10+2.83], [10,10+4], [10-2.83,10+2.83],
        [10-4,10], [10-2.83,10-2.83], [10,10-4], [10+2.83,10-2.83]
    ],
    paths = [
        [0,1,2,3],           // Outer path
        [4,5,6,7,8,9,10,11]  // Inner path (hole)
    ]
);
```

## text

Creates 2D text geometry.

```scad
text(text, size, font, halign, valign, spacing, direction, language, script);
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `text` | - | String to render |
| `size` | 10 | Font size (ascent height in units) |
| `font` | - | Font name with optional style (e.g., `"Liberation Sans:style=Bold"`) |
| `halign` | `"left"` | Horizontal: `"left"`, `"center"`, `"right"` |
| `valign` | `"baseline"` | Vertical: `"top"`, `"center"`, `"baseline"`, `"bottom"` |
| `spacing` | 1 | Character spacing multiplier |
| `direction` | `"ltr"` | `"ltr"`, `"rtl"`, `"ttb"`, `"btt"` |
| `language` | `"en"` | Language for text shaping |
| `script` | `"latin"` | Script for text shaping |
| `$fn` | - | Resolution for curved characters |

```scad
// Simple text
text("Hello");

// Styled text
text("OpenSCAD", size=20, font="Liberation Sans:style=Bold",
     halign="center", valign="center");

// Embossed text on a surface
linear_extrude(2)
    text("Label", size=8, halign="center", valign="center");
```

**Available fonts:** Use `Help > Font List` in OpenSCAD GUI, or check system fonts. Common cross-platform fonts: `Liberation Sans`, `Liberation Mono`, `Liberation Serif`.

## import (2D)

Imports 2D geometry from external files.

```scad
import("file.svg");
import("file.dxf");
import("file.dxf", layer="layer_name");
```

| Format | Description |
|--------|-------------|
| SVG | Scalable Vector Graphics |
| DXF | AutoCAD Drawing Exchange Format |

**DXF-specific:** Use `layer` parameter to select a specific layer.

## projection

Projects 3D geometry onto the XY plane (creates 2D from 3D).

```scad
projection(cut=false) { ... }   // Shadow/silhouette
projection(cut=true) { ... }    // Cross-section at z=0
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `cut` | `false` | `false`: project silhouette; `true`: slice at z=0 |

```scad
// Get the footprint of a 3D object
projection() sphere(10);

// Cross-section through a shape
projection(cut=true)
    translate([0, 0, -5])
        sphere(10);
```
