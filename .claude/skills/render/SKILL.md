---
name: render
description: Render an OpenSCAD model to PNG preview and view the result. Use when user wants to see, preview, or check a model.
user_invocable: true
argument-hint: "models/filename.scad [--hires] [--camera=x,y,z,tx,ty,tz,d]"
---

# Render Preview

Render a `.scad` file to PNG and visually inspect the result.

## Steps

1. Determine the `.scad` file:
   - If `$ARGUMENTS` provided, use that path
   - Otherwise, find the most recently modified `.scad` in `models/`
2. Run: `./scripts/render.sh $ARGUMENTS`
3. If successful, use the **Read** tool to view the output PNG at `previews/<name>.png`
4. Describe what you see: shape, proportions, features, any visible issues
5. If render fails, read the error output, diagnose, and suggest fixes

## Common Issues

- **"No top level geometry"** — the file defines modules but never calls them. Add assembly at the bottom.
- **Missing semicolon** — every statement needs `;` (except module/if/for blocks)
- **Undefined variable** — check spelling, check `use` vs `include` (use only imports modules/functions)
- **CGAL error** — usually non-manifold geometry. Check for zero-thickness walls or coincident faces.
- **Black/empty render** — object may be tiny or huge. Try `--autocenter --viewall` (default) or adjust scale.

## Visual Inspection Checklist (Print Readiness)

After viewing the render, check for these print-critical issues:

- **Z-fighting** — flickering/shimmering surfaces where faces overlap. Fix: add `eps` offsets in `difference()`.
- **Paper-thin walls** — walls thinner than 2x nozzle diameter won't print. Flag and suggest increasing.
- **Steep overhangs** — features past 45deg from vertical need supports. Suggest redesign (chamfers, teardrops for horizontal holes, angled brackets instead of 90deg).
- **Long unsupported bridges** — flat spans over ~60mm will sag. Add ribs or split into parts.
- **Floating geometry** — disconnected parts that can't print. Must be connected or split into separate files.
- **Scale mismatch** — verify overall dimensions match intended real-world size (OpenSCAD units = mm).
- **Bed contact** — check the bottom surface is flat enough. Note if elephant foot chamfer is needed.
- **Missing features** — holes not cut through, boolean operations that didn't subtract properly.

## Camera Tips

- Flat objects: `--camera=90,0,0,0,0,0,200` (top-down)
- Tall objects: `--camera=25,0,25,0,0,0,200` (front-side 3/4)
- Bottom check: `--camera=-90,0,0,0,0,0,200` (underside view — check bed contact)
- Default auto-framing works well for most models
- Render **multiple angles** for complex models to catch hidden issues
