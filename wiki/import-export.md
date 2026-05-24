# Import & Export

## Importing Geometry

### import() function

```scad
import("filename", convexity=1);
import("filename", layer="layer_name");  // DXF only
```

| Format | Dimension | Description |
|--------|-----------|-------------|
| STL | 3D | Triangle mesh (ASCII or binary) |
| OFF | 3D | Object File Format |
| AMF | 3D | Additive Manufacturing Format |
| 3MF | 3D | 3D Manufacturing Format |
| DXF | 2D | Drawing Exchange Format (with optional layer selection) |
| SVG | 2D | Scalable Vector Graphics |

```scad
// Import a 3D mesh
import("bracket.stl");

// Import with convexity for proper preview
import("complex_part.stl", convexity=10);

// Import 2D DXF for extrusion
linear_extrude(5)
    import("profile.dxf");

// Import specific DXF layer
linear_extrude(10)
    import("drawing.dxf", layer="outline");

// Import SVG
linear_extrude(3)
    import("logo.svg");
```

### surface() function

Import heightmap data as 3D terrain.

```scad
surface(file="terrain.dat");              // Text heightmap
surface(file="terrain.png", center=true); // PNG heightmap
```

See [Extrusion > surface](extrusion.md#surface) for details.

### DXF Functions

```scad
// Read a point from a DXF cross marker
pos = dxf_cross(file="layout.dxf", layer="points", origin=[0,0]);

// Read a dimension from a DXF file
length = dxf_dim(file="layout.dxf", name="width");
```

## Exporting

Export is done via the CLI (not from within .scad code).

### STL (3D Printing - Universal)

```bash
openscad -o model.stl model.scad

# ASCII STL (larger but human-readable)
openscad -o model.stl --export-format asciistl model.scad

# Binary STL (smaller, default)
openscad -o model.stl --export-format binstl model.scad
```

**Notes:**
- STL does not support color/material information
- All geometry must be manifold (watertight)
- Compatible with every 3D printer slicer

### 3MF (3D Printing - Modern)

```bash
openscad -o model.3mf model.scad
```

**Advantages over STL:**
- Smaller file sizes (compressed)
- Supports colors and materials
- Supports multiple objects
- Most modern slicers support it

### AMF (3D Printing - XML)

```bash
openscad -o model.amf model.scad
```

### DXF/SVG (2D - Laser Cutting)

```bash
# DXF export (from 2D geometry or projection)
openscad -o cutfile.dxf model.scad

# SVG export
openscad -o cutfile.svg model.scad
```

### PNG (Preview Images)

```bash
# Quick preview
openscad -o preview.png --autocenter --viewall model.scad

# Full render (accurate geometry)
openscad -o render.png --render --autocenter --viewall model.scad

# High resolution
openscad -o hires.png --imgsize=1920,1440 --render model.scad
```

### PDF

```bash
openscad -o output.pdf model.scad

# Custom paper size
openscad -o output.pdf -O export-pdf/paper-size=a3 model.scad
```

## Mesh Validation

### Common Issues

| Issue | Symptom | Fix |
|-------|---------|-----|
| Non-manifold | Export errors, slicer warnings | Ensure exactly 2 faces meet at every edge |
| Zero-thickness | Missing faces, holes in mesh | Use `eps` offset in `difference()` |
| Self-intersecting | Slicer artifacts | Simplify geometry, check boolean ops |
| Inside-out faces | Wrong normals in slicer preview | Check polyhedron winding order |

### Debugging Export Issues

```bash
# Check for warnings during export
openscad -o model.stl model.scad 2>&1 | grep -i "warning\|error"

# Export summary with geometry stats
openscad -o model.stl --summary geometry model.scad

# Full diagnostics
openscad -o model.stl --summary all --summary-file stats.json model.scad
```

### Preview vs Export Mismatch

PNG preview and STL export can differ because:
- Preview uses OpenCSG (approximate) while export uses CGAL (exact)
- Preview may hide non-manifold issues that break export
- `--render` flag on PNG uses the same CGAL pipeline as STL, giving accurate previews

**Always test with `--render` before final STL export for complex models.**

## File Organization

```
models/
    bracket.scad          # Source (version controlled)
previews/
    bracket.png           # Preview render (gitignored, regenerated)
exports/
    bracket.stl           # Print-ready mesh (gitignored)
    bracket.3mf           # Alternative format
```
