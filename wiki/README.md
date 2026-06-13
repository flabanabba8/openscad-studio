# OpenSCAD Studio Wiki

Comprehensive reference for OpenSCAD language, CLI, and AI-assisted 3D modeling workflows.

## Getting Started

- [User Guide](user-guide.md) -- From idea to 3D print: how to describe what you need, answer design questions, and iterate
- [Measurement Guide](measurement-guide.md) -- How to measure objects, choose tolerances, and communicate specifications
- [Reference Dimensions](reference-dimensions.md) -- Standard sizes for fasteners, batteries, electronics, connectors, and common objects

## Language Reference

- [Language Fundamentals](language-fundamentals.md) -- Data types, variables, operators, scope, special `$` variables
- [3D Primitives](primitives-3d.md) -- `cube`, `sphere`, `cylinder`, `polyhedron`
- [2D Primitives](primitives-2d.md) -- `circle`, `square`, `polygon`, `text`, `import`
- [Transformations](transformations.md) -- `translate`, `rotate`, `scale`, `mirror`, `color`, `hull`, `minkowski`, `offset`
- [Boolean Operations (CSG)](boolean-operations.md) -- `union`, `difference`, `intersection`, modifier characters
- [Extrusion](extrusion.md) -- `linear_extrude`, `rotate_extrude`, `projection`, `surface`
- [Mathematical Functions](math-functions.md) -- Trig, rounding, logarithmic, vector, random
- [String Functions](string-functions.md) -- `str`, `chr`, `ord`, `search`, `concat`, `len`
- [Control Flow & List Comprehensions](control-flow.md) -- `for`, `if`, `let`, `each`, list comprehensions, `intersection_for`
- [Modules & Functions](modules-and-functions.md) -- User-defined modules, functions, `children()`, recursion, `include`/`use`
- [Customizer](customizer.md) -- Parameter annotations, JSON presets, tabs/groups, CLI usage

## CLI & Automation

- [Command-Line Reference](cli-reference.md) -- All CLI flags, export formats, camera, rendering backends
- [Headless Rendering](headless-rendering.md) -- Xvfb setup, automation scripting, CI/CD pipelines
- [Import & Export](import-export.md) -- File formats, import/export workflows, mesh validation

## AI & Workflow

- [AI Integration Guide](ai-integration.md) -- Using OpenSCAD with LLMs, MCP servers, best practices, benchmarks
- [3D Printing Workflow](3d-printing-workflow.md) -- Design-to-print pipeline, tolerances, parametric best practices
- [Design Patterns](design-patterns.md) -- Common patterns for enclosures, snap fits, hinges, threads, ventilation
- [CloakBrowser](cloakbrowser.md) -- Stealth browser for scraping bot-protected documentation and 3D model repositories

## Sources

All wiki content synthesized from:
- [OpenSCAD User Manual (Wikibooks)](https://en.wikibooks.org/wiki/OpenSCAD_User_Manual)
- [OpenSCAD Official Cheatsheet](https://openscad.org/cheatsheet/)
- [OpenSCAD Man Page](https://www.mankier.com/1/openscad)
- [OpenSCAD CLI DeepWiki](https://deepwiki.com/openscad/openscad/2.3-command-line-interface)
- [scAId OpenSCAD Guide](https://scaid.tech/openscad-guide.html)
- [ModelRift LLM Benchmark](https://modelrift.com/blog/openscad-llm-benchmark/)

Raw scraped sources are preserved in `raw/openscad-wiki/` and `raw/openscad-external/`.
