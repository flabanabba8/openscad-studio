# Command-Line Reference

Complete reference for running OpenSCAD from the terminal.

## Synopsis

```
openscad [options] [file.scad]
```

No `-o` option launches the GUI. With `-o`, OpenSCAD runs in batch mode (no GUI).

## Output & Export

| Flag | Description |
|------|-------------|
| `-o file` | Export to file (format from extension). May be used multiple times. Use `-` for stdout. |
| `--export-format fmt` | Override format: `asciistl`, `binstl`, `off`, `amf`, `3mf`, `csg`, `dxf`, `svg`, `pdf`, `png`, `echo`, `ast`, `term`, `nef3`, `nefdbg`, `param`, `pov` |
| `-O section/key=val` | Export settings (e.g., `export-pdf/paper-size=a3`). Use `--help-export` to list all. |

### Supported Export Formats

| Extension | Format | Use Case |
|-----------|--------|----------|
| `.stl` | Stereolithography | 3D printing (universal) |
| `.3mf` | 3D Manufacturing | 3D printing (modern, smaller, colors) |
| `.amf` | Additive Manufacturing | 3D printing (XML-based) |
| `.off` | Object File Format | Mesh interchange |
| `.obj` | Wavefront OBJ | 3D modeling interchange |
| `.wrl` | VRML | Web 3D, visualization |
| `.dxf` | Drawing Exchange | Laser cutting, 2D CAD |
| `.svg` | Scalable Vector Graphics | Laser cutting, web |
| `.pdf` | PDF | Documentation |
| `.png` | Image | Preview, documentation |
| `.csg` | CSG Tree | Debug (OpenSCAD internal) |
| `.pov` | POV-Ray | Ray tracing |

### Multiple exports in one command
```bash
openscad model.scad -o model.stl -o model.3mf -o preview.png
```

### Stdout export
```bash
openscad model.scad -o - --export-format binstl > model.stl
```

## Variables & Parameters

| Flag | Description |
|------|-------------|
| `-D var=val` | Pre-define variable. Can be used multiple times. RHS accepts full OpenSCAD expressions. |
| `-p file.json` | Load customizer parameter file |
| `-P setname` | Select parameter set from JSON file |

```bash
# Override a number
openscad -o out.stl -D 'wall=3' model.scad

# Override a string (note quoting)
openscad -o out.stl -D 'mode="parts"' model.scad

# Multiple overrides
openscad -o out.stl -D 'wall=3' -D 'height=50' -D 'with_lid=true' model.scad

# Use customizer preset
openscad -o out.stl -p params.json -P "Large" model.scad
```

## Camera & Image Options

| Flag | Description |
|------|-------------|
| `--camera tx,ty,tz,rx,ry,rz,dist` | Gimbal camera (translate, rotate, distance) |
| `--camera ex,ey,ez,cx,cy,cz` | Vector camera (eye position, center position) |
| `--autocenter` | Center camera on object |
| `--viewall` | Fit camera to view entire object |
| `--imgsize W,H` | PNG dimensions in pixels |
| `--projection p\|o` | `p`erspective or `o`rthographic |
| `--colorscheme name` | Color scheme for PNG |

### Color Schemes
`Cornfield` (default), `Metallic`, `Sunset`, `Starnight`, `BeforeDawn`, `Nature`, `DeepOcean`, `Solarized`, `Tomorrow`, `Tomorrow Night`, `ClearSky`, `Monotone`

### Camera Examples
```bash
# Default auto-framing (recommended)
openscad -o preview.png --autocenter --viewall model.scad

# Top-down view
openscad -o top.png --camera=0,0,0,0,0,0,200 model.scad

# Front-side 3/4 view
openscad -o view.png --camera=25,0,25,0,0,0,200 model.scad

# High-resolution render
openscad -o hires.png --imgsize=1920,1440 --render model.scad

# Custom color scheme
openscad -o dark.png --colorscheme="Tomorrow Night" model.scad
```

## Rendering

| Flag | Description |
|------|-------------|
| `--render` | Full CGAL geometry evaluation (default for mesh exports) |
| `--preview` | OpenCSG preview (fast, default for PNG) |
| `--preview=throwntogether` | Simple preview without CSG |
| `--backend cgal` | CGAL backend: exact arithmetic, robust, slower |
| `--backend manifold` | Manifold backend: fast mesh ops, parallel processing |

```bash
# Quick preview PNG (default)
openscad -o preview.png model.scad

# Full render PNG (slower, accurate)
openscad -o render.png --render model.scad

# Fast backend for STL
openscad -o model.stl --backend manifold model.scad
```

## Animation

| Flag | Description |
|------|-------------|
| `--animate N` | Export N animation frames as PNG |
| `--animate_sharding s/n` | Distribute across processes (shard s of n) |

Frames are named with 5-digit zero-padded indices: `frame00000.png`.

```bash
# 60 frames of animation
openscad -o frame.png --animate 60 model.scad

# Parallel rendering: shard 1 of 4
openscad -o frame.png --animate 60 --animate_sharding 1/4 model.scad
```

## View Options

| Flag | Description |
|------|-------------|
| `--view axes` | Show coordinate axes |
| `--view crosshairs` | Show center crosshairs |
| `--view edges` | Show geometry edges |
| `--view scales` | Show axis measurements |
| `--view wireframe` | Wireframe mode |

Multiple values: `--view axes,scales,edges`

## Diagnostics

| Flag | Description |
|------|-------------|
| `--summary all` | Output all render statistics |
| `--summary cache\|time\|camera\|geometry\|bounding-box\|area` | Specific statistics |
| `--summary-file file` | Write summary as JSON (use `-` for stdout) |
| `--debug all` | Full debug output |
| `--hardwarnings` | Halt on first warning |
| `-q` / `--quiet` | Suppress non-error output |

## Build Dependencies

| Flag | Description |
|------|-------------|
| `-d file` | Generate Makefile-compatible dependency file |
| `-m cmd` | Run make command if dependencies missing |

```bash
# Generate deps for build system
openscad -o model.stl -d model.deps model.scad
```

## Feature Flags

| Flag | Description |
|------|-------------|
| `--enable feature` | Enable experimental feature |

Available features: `roof`, `input-driver-dbus`, `lazy-union`, `vertex-object-renderers-indexing`, `textmetrics`, `import-function`, `predictible-output`. Use `all` for everything.

## Information

| Flag | Description |
|------|-------------|
| `-h` / `--help` | Help message |
| `--help-export` | List all export settings for `-O` |
| `-v` / `--version` | Version info |
| `--info` | Build details, library versions, OpenGL info |

## Environment Variables

| Variable | Description |
|----------|-------------|
| `OPENSCAD_BIN` | Override openscad binary path (used by render.sh) |
| `OPENSCADPATH` | Library search path for MCAD and custom modules |
| `OPENSCAD_BINPATH` | Path to OpenSCAD executable (test suite) |

## Library Path

```bash
# Add library search path
openscad -I /path/to/libs -o out.stl model.scad

# Multiple paths
openscad -I lib/ -I /usr/share/openscad/libraries model.scad
```

## Common Recipes

```bash
# Quick preview
openscad -o preview.png --autocenter --viewall model.scad

# Production STL
openscad -o model.stl model.scad

# Batch parameter sweep
for w in 40 50 60 70 80; do
    openscad -o "box_w${w}.stl" -D "width=$w" model.scad
done

# High-quality render with specific camera
openscad -o beauty.png \
    --imgsize=3840,2160 \
    --render \
    --camera=50,30,40,30,0,20,300 \
    --colorscheme=Sunset \
    model.scad

# Export STL and preview in one command
openscad model.scad -o exports/model.stl -o previews/model.png

# Validate model (check for errors without exporting)
openscad -o /dev/null --render model.scad 2>&1
```
