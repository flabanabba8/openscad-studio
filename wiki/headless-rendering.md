# Headless Rendering

OpenSCAD requires an OpenGL context for PNG rendering. On headless servers (no display), use Xvfb to provide a virtual framebuffer.

## Xvfb Setup

### Install
```bash
sudo apt-get install xvfb openscad
```

### Using xvfb-run (recommended)
```bash
xvfb-run --auto-servernum --server-args="-screen 0 1920x1440x24" \
    openscad -o preview.png --autocenter --viewall model.scad
```

### Manual Xvfb server
```bash
# Start a virtual display
Xvfb :5 -screen 0 1920x1440x24 &
export DISPLAY=:5

# Now run openscad normally
openscad -o preview.png model.scad

# Clean up
kill %1
```

## How render.sh Handles This

The project's `render.sh` automatically detects headless environments and uses `xvfb-run`:

```bash
# From render.sh:
if [[ "$NEEDS_DISPLAY" == true && -z "${DISPLAY:-}" ]]; then
    if command -v xvfb-run &>/dev/null; then
        CMD=("xvfb-run" "--auto-servernum"
             "--server-args=-screen 0 1920x1440x24" "${CMD[@]}")
    fi
fi
```

This means:
- **PNG rendering** (preview/hires): Needs display, auto-uses Xvfb
- **STL/3MF export**: No display needed (pure geometry computation)

## CI/CD Integration

### GitHub Actions
```yaml
jobs:
  render:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install OpenSCAD
        run: |
          sudo apt-get update
          sudo apt-get install -y openscad xvfb
      - name: Render previews
        run: |
          for f in models/*.scad; do
            xvfb-run --auto-servernum openscad \
              -o "previews/$(basename "$f" .scad).png" \
              --autocenter --viewall --render "$f"
          done
      - uses: actions/upload-artifact@v4
        with:
          name: previews
          path: previews/*.png
```

### Docker
```dockerfile
FROM ubuntu:22.04
RUN apt-get update && apt-get install -y openscad xvfb
COPY . /app
WORKDIR /app
CMD ["xvfb-run", "--auto-servernum", "./scripts/render.sh", "models/model.scad"]
```

## Batch Rendering

### All models in a directory
```bash
for f in models/*.scad; do
    ./scripts/render.sh "$f"
done
```

### Parameter sweep
```bash
for wall in 1 2 3 4 5; do
    openscad -o "exports/box_wall${wall}.stl" \
             -D "wall=$wall" \
             models/box.scad
done
```

### Parallel rendering with xargs
```bash
find models/ -name "*.scad" | xargs -P4 -I{} ./scripts/render.sh {}
```

## Rendering Performance

### Backend selection
- **CGAL** (default): Exact arithmetic, robust, slower. Best for complex boolean operations.
- **Manifold** (`--backend manifold`): Fast mesh operations, parallel processing. 2-10x faster for many models.

```bash
# Fast export with Manifold backend
openscad -o model.stl --backend manifold model.scad
```

### Resolution control
```scad
// In .scad file: lower resolution for preview, higher for export
$fn = $preview ? 60 : 120;
```

Or override via CLI:
```bash
# Quick preview (low res)
openscad -o preview.png -D '$fn=30' model.scad

# Production export (high res)
openscad -o model.stl -D '$fn=200' model.scad
```

## Troubleshooting

| Problem | Cause | Fix |
|---------|-------|-----|
| `GLSL error` or blank PNG | No OpenGL context | Install and use xvfb |
| `Cannot open display` | No DISPLAY variable | Use `xvfb-run` or set `DISPLAY` |
| Very slow PNG render | Full `--render` mode | Omit `--render` for preview mode |
| STL export hangs | Complex geometry + high `$fn` | Lower `$fn`, simplify geometry, try `--backend manifold` |
| `CGAL error: non-manifold` | Invalid geometry | Check for zero-thickness walls, coincident faces |
| Black/empty render | Object too small/large | Use `--autocenter --viewall` |

## Future: EGL Support

OpenSCAD currently uses GLX (X11) for OpenGL context creation. A potential future solution is EGL+Mesa for offscreen contexts without X11. Track [openscad/openscad#3857](https://github.com/openscad/openscad/issues/3857) for progress.
