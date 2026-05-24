# AI Integration Guide

Using OpenSCAD with LLMs, AI agents, and automated workflows.

## Why OpenSCAD + AI Works

OpenSCAD is uniquely suited for AI-assisted 3D modeling:

- **Text-based:** Models are code, which LLMs excel at generating
- **Compact vocabulary:** Small set of primitives, transforms, and boolean operations
- **Deterministic rendering:** Code always produces the same geometry
- **Parametric by nature:** Variables make designs adjustable without restructuring
- **CLI-friendly:** Headless rendering enables automated preview-iterate loops
- **Auditable:** Every design decision is visible in the source code
- **Version-controllable:** Code diffs show exactly what changed

## The AI Workflow

### Write-Render-View-Iterate Loop

1. **Write** `.scad` code based on description
2. **Render** to PNG using CLI (`openscad -o preview.png ...`)
3. **View** the PNG (AI agents with vision can interpret the render)
4. **Iterate** based on what's visible -- fix proportions, add features, correct geometry
5. **Export** STL/3MF when satisfied

This is the core loop used by OpenSCAD Studio and similar projects.

### In This Project

```bash
# Write model
cat > models/widget.scad << 'EOF'
width = 30;
height = 20;
$fn = $preview ? 60 : 120;
cube([width, width, height]);
EOF

# Render preview
./scripts/render.sh models/widget.scad

# View preview (AI reads the image)
# → previews/widget.png

# Export when ready
./scripts/render.sh --stl models/widget.scad
```

## MCP Servers

Several Model Context Protocol (MCP) servers exist for OpenSCAD, enabling structured tool-use integration:

| Project | Description |
|---------|-------------|
| [quellant/openscad-mcp](https://github.com/quellant/openscad-mcp) | Render, export, and analyze 3D models |
| [jhacksman/OpenSCAD-MCP-Server](https://github.com/jhacksman/OpenSCAD-MCP-Server) | Prompt-to-preview-and-3D-file pipeline |
| [jkoets/OpenSCAD-MCP](https://github.com/jkoets/OpenSCAD-MCP) | Create and manipulate 3D models via LLM |

MCP servers typically provide tools for:
- Creating/editing .scad files
- Rendering PNG previews
- Exporting STL/3MF/AMF
- Validating geometry
- Adjusting camera angles

### When to Use MCP vs CLI

- **MCP:** Structured tool use within AI frameworks (Claude Desktop, etc.)
- **CLI wrapper (this project):** Direct terminal integration with any AI coding agent

## LLM Benchmark Findings

From the [ModelRift OpenSCAD LLM Benchmark](https://modelrift.com/blog/openscad-llm-benchmark/) testing multiple AI systems on building a Pantheon model:

### What Works Well

1. **Tool integration:** All tested systems successfully used the OpenSCAD CLI for rendering and preview
2. **Parametric generation:** LLMs generate better code using loops and variables than hardcoded geometry
3. **Planning phase:** Systems that planned architecture before coding produced better results
4. **Research step:** Looking up real dimensions (rather than guessing) dramatically improved accuracy

### What Struggles

1. **Spatial reasoning:** Proportions and spatial relationships remain challenging
2. **Speed-quality tradeoff:** Faster generation tends to produce lower quality; deliberation helps
3. **Preview-export mismatch:** PNG preview can look correct while the STL mesh has defects
4. **Material/color logic:** Monochrome outputs lack visual hierarchy
5. **Detail omission:** Without explicit prompting, signature features get skipped

### Key Takeaways

- **Human-in-the-loop is still valuable:** Visual annotation of renders (pointing at problems) is more effective than text-only feedback
- **OpenSCAD's compact vocabulary aligns with how LLMs reason:** Nested transforms and boolean ops map well to structured text generation
- **Geometric judgment, not plumbing, is the bottleneck:** All systems handle the toolchain; quality depends on spatial reasoning

## Best Practices for AI-Generated OpenSCAD

### Code Structure

```scad
// Title — one-line description

// === Parameters ===
// Group related dimensions with comments
width = 60;      // Enclosure width
depth = 40;      // Enclosure depth
height = 25;     // Enclosure height
wall = 2;        // Wall thickness

// Quality
$fn = $preview ? 60 : 120;

// === Derived ===
eps = 0.01;
inner_w = width - wall * 2;

// === Library Imports ===
use <../lib/rounded.scad>

// === Modules ===
module component() { ... }

// === Assembly ===
component();
```

### Parametric Over Hardcoded

```scad
// BAD: Magic numbers
translate([23.5, 0, 0]) cylinder(h=15.7, r=3.2);

// GOOD: Named parameters
bolt_offset = 23.5;
boss_height = 15.7;
bolt_radius = 3.2;
translate([bolt_offset, 0, 0])
    cylinder(h=boss_height, r=bolt_radius);
```

### Always Use eps in difference()

```scad
// BAD: Surfaces may be coplanar
difference() {
    cube([20, 20, 10]);
    translate([10, 10, 0]) cylinder(h=10, r=3);
}

// GOOD: eps prevents z-fighting
eps = 0.01;
difference() {
    cube([20, 20, 10]);
    translate([10, 10, -eps]) cylinder(h=10+eps*2, r=3);
}
```

### Preview Before Export

Always render a preview PNG and inspect it before exporting STL. Use `--render` flag for accurate geometry preview:

```bash
# Quick check
./scripts/render.sh models/part.scad

# Accurate check (matches STL geometry)
openscad -o preview.png --render --autocenter --viewall models/part.scad
```

### Common AI Mistakes to Avoid

| Mistake | Fix |
|---------|-----|
| Missing semicolons | Every statement needs `;` except `module`/`if`/`for` blocks |
| `use` but accessing variables | `use` only imports modules/functions; use `include` for variables |
| No top-level geometry | File defines modules but never calls them -- add assembly at bottom |
| Zero-thickness walls | Always offset cutting shapes by `eps` in `difference()` |
| Huge `$fn` values | Cap at 120 for export, 60 for preview |
| Forgetting `center=true` | When centering matters for alignment, be explicit |
| Overlapping for rotation | Multi-axis `rotate([x,y,z])` applies X then Y then Z |
| Non-manifold geometry | Ensure exactly 2 faces per edge, no zero-thickness features |

## Claude Code Integration

This project (OpenSCAD Studio) is designed for Claude Code:

1. **CLAUDE.md** contains the project conventions and workflow
2. **Skills** provide `/render`, `/export`, and `/new-model` commands
3. **Library files** in `lib/` offer reusable modules
4. **render.sh** handles headless rendering automatically
5. **Claude's vision** can read PNG previews and describe the geometry

The key insight: Claude writes the `.scad`, renders it, reads the resulting PNG, and iterates -- a complete design loop without a GUI.
