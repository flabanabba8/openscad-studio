# Language Fundamentals

OpenSCAD is a declarative, purely functional language for creating solid 3D CAD geometry through code. Variables are immutable constants; geometry is built by composing primitives through transformations and boolean operations.

## Data Types

### Numbers
64-bit IEEE floating-point. Decimal notation: `42`, `0.5`, `2.99792458e+8`. Hex: `0xFF` (dev versions). Constant `PI` is predefined. Special values `inf` and `nan` are computed, not literal.

```scad
x = 42;
y = 2.5e-3;
z = PI * 2;
// 1/0 = inf, 0/0 = nan, sqrt(-1) = nan
```

### Booleans
`true` and `false`. Falsy values: `false`, `0`, `-0`, `""` (empty string), `[]` (empty vector), `undef`.

### Strings
Unicode character sequences in double quotes. Indexable: `"hello"[1]` yields `"e"`.

| Escape | Meaning |
|--------|---------|
| `\"` | Quote |
| `\\` | Backslash |
| `\t` | Tab |
| `\n` | Newline |
| `\r` | Carriage return |
| `\xNN` | Hex character (01-7f) |
| `\uNNNN` | Unicode (4 digits) |
| `\UNNNNNN` | Unicode (6 digits) |

### Vectors (Lists)
Ordered collections in square brackets. Can be nested. Zero-indexed.

```scad
v = [1, 2, 3];
nested = [[1, 2], [3, 4]];
empty = [];
mixed = [1, "two", true, [3, 4]];

echo(v[0]);       // 1
echo(v.x);        // 1 (dot notation for first 3: .x .y .z)
echo(nested[1][0]); // 3
echo(len(v));     // 3
```

### Ranges
Used for iteration. Enclosed in brackets with colons.

```scad
[0:5]         // 0, 1, 2, 3, 4, 5
[0:2:10]      // 0, 2, 4, 6, 8, 10
[0:0.5:2]     // 0, 0.5, 1, 1.5, 2
```

Missing increment defaults to 1.

### Undefined
`undef` represents uninitialized or null values. All arithmetic with `undef` yields `undef`. In logical contexts, `undef` acts as `false`.

## Variables

Variables are created via assignment and are effectively constants -- they cannot be modified after assignment.

```scad
width = 50;
height = width * 2;     // Expressions allowed
name = "bracket";
```

**Key rules:**
- Valid names: `[a-zA-Z0-9_]` characters
- Last assignment wins in the same scope (with warning)
- Inner scopes cannot leak values to outer scopes
- `for` loops create a new scope per iteration

```scad
x = 5;
if (true) {
    x = 10;   // This x is local to this scope
    echo(x);  // 10
}
echo(x);      // 5 -- outer x unchanged
```

## Operators

### Arithmetic
`+` `-` `*` `/` `%` (modulo) `^` (exponentiation)

### Relational
`<` `<=` `==` `!=` `>=` `>`

### Logical
`&&` (and) `||` (or) `!` (not)

### Conditional (Ternary)
```scad
result = condition ? value_if_true : value_if_false;
wall = thick_mode ? 4 : 2;
```

### Vector Operations
Vectors support element-wise arithmetic:
```scad
[1,2,3] + [4,5,6]   // [5,7,9]
[1,2,3] * 2          // [2,4,6]
```

## Special Variables (`$`)

Variables beginning with `$` have dynamic scoping -- their values pass through the call chain rather than being lexically scoped.

### Resolution Control

| Variable | Default | Description |
|----------|---------|-------------|
| `$fn` | 0 | Fixed number of facets (overrides `$fa`/`$fs` when >0) |
| `$fa` | 12 | Minimum angle per fragment (degrees) |
| `$fs` | 2 | Minimum fragment size (mm) |

```scad
// Common pattern: low-res preview, high-res export
$fn = $preview ? 60 : 120;

// Per-shape override
sphere(r=10, $fn=100);
```

**Recommendations:** `$fn` over 128 is not recommended for performance. Minimum 5 segments when using `$fa`/`$fs`.

### Preview vs Render
```scad
$preview    // true in F5 preview, false in F6 render
```

### Animation
```scad
$t          // Animation step, ranges 0 to (1 - 1/steps)
```

### Viewport (read/write at top-level only)
```scad
$vpr        // Viewport rotation [rx, ry, rz]
$vpt        // Viewport translation [x, y, z]
$vpd        // Viewport camera distance
$vpf        // Viewport field of view
```

### Module Context
```scad
$children   // Number of child objects passed to current module
$parent_modules  // Count of modules in instantiation stack
```

## Comments

```scad
// Single-line comment

/* Multi-line
   comment */
```

## Modifier Characters

Applied as prefix to statements for debugging:

| Char | Name | Effect |
|------|------|--------|
| `*` | Disable | Ignores this subtree |
| `!` | Show Only | Shows only this subtree |
| `#` | Highlight | Renders in transparent pink for debugging |
| `%` | Transparent | Shows as transparent background |

```scad
difference() {
    cube(10);
    #translate([5,5,0]) cylinder(h=11, r=2);  // Shows hole in pink
}
```

## Constants

| Name | Value |
|------|-------|
| `PI` | 3.14159265358979... |
| `undef` | Undefined value |
| `true` | Boolean true |
| `false` | Boolean false |
