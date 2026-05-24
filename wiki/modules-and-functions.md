# Modules & Functions

## User-Defined Modules

Modules are reusable geometry generators. They produce 3D/2D shapes and accept parameters and children.

```scad
module name(param1, param2=default, ...) {
    // geometry statements
}

// Call
name(value1, value2);
name(param1=value1);
```

### Basic module
```scad
module rounded_box(size, r=2) {
    hull() {
        for (x = [r, size[0]-r], y = [r, size[1]-r])
            translate([x, y, 0])
                cylinder(h=size[2], r=r);
    }
}

rounded_box([30, 20, 10]);
rounded_box([50, 30, 5], r=5);
```

### Modules with children

Modules can accept child objects using the `children()` accessor.

```scad
module center_on(pos) {
    translate(pos)
        children();
}

center_on([10, 20, 0])
    cube(5);
```

#### children()
```scad
children()      // All children
children(0)     // First child
children(i)     // i-th child (0-indexed)
$children       // Number of children passed
```

```scad
// Apply operation to all children
module double() {
    children();
    translate([20, 0, 0]) children();
}

// Process children individually
module stack(spacing=10) {
    for (i = [0:$children-1])
        translate([0, 0, i * spacing])
            children(i);
}

stack(spacing=15) {
    cube(10);
    sphere(5);
    cylinder(h=8, r=3);
}
```

### Mirror-copy pattern
```scad
module mirror_copy(v=[1,0,0]) {
    children();
    mirror(v) children();
}

mirror_copy([1,0,0])
    translate([5, 0, 0])
        cylinder(h=10, r=3);
```

## User-Defined Functions

Functions compute and return values. They are pure expressions (no geometry, no side effects).

```scad
function name(param1, param2=default, ...) = expression;
```

```scad
function area(r) = PI * r * r;
function hyp(a, b) = sqrt(a*a + b*b);
function clamp(val, lo, hi) = max(lo, min(hi, val));

echo(area(5));        // 78.5398
echo(hyp(3, 4));      // 5
echo(clamp(15, 0, 10)); // 10
```

### Recursive functions
```scad
function factorial(n) = n <= 1 ? 1 : n * factorial(n-1);
function sum(v, i=0) = i >= len(v) ? 0 : v[i] + sum(v, i+1);
function reverse(v) = [for (i = [len(v)-1:-1:0]) v[i]];

echo(factorial(5));         // 120
echo(sum([1, 2, 3, 4]));   // 10
```

### Function literals (v2021.01+)
```scad
add = function(a, b) a + b;
echo(add(3, 4));  // 7

// Higher-order functions
function apply(f, v) = [for (x = v) f(x)];
echo(apply(function(x) x*x, [1,2,3,4]));  // [1, 4, 9, 16]
```

## include vs use

Both import code from other `.scad` files, but with different behaviors.

### include

Inlines the entire file -- variables, modules, functions, **and** geometry.

```scad
include <filename.scad>
include <../lib/helpers.scad>
```

- Executes all code in the included file
- Variables from the included file are available
- Any top-level geometry in the included file is rendered

### use

Imports only modules and functions. Variables and top-level geometry are **not** executed.

```scad
use <filename.scad>
use <../lib/hardware.scad>
```

- Only module and function definitions are imported
- Variables defined in the used file are **not** available
- Top-level geometry in the used file is **not** rendered
- This is the preferred method for library imports

### When to use which

| Need | Use |
|------|-----|
| Library of modules/functions | `use` |
| Shared constants/variables | `include` |
| Config file with parameters | `include` |
| Reusable components | `use` |
| Assembly file pulling in parts | `include` |

### Library search path

OpenSCAD searches for included/used files in this order:
1. Same directory as the calling file
2. Directories specified with `-I` on the command line
3. User library path (`~/.local/share/OpenSCAD/libraries/` on Linux)
4. System library path

In this project, `render.sh` passes `-I lib/` so library files can be referenced as:
```scad
use <rounded.scad>       // Finds lib/rounded.scad
use <hardware.scad>      // Finds lib/hardware.scad
```

Or with explicit relative paths:
```scad
use <../lib/rounded.scad>
```

## echo

Debug output to the console. Rounds values to 5 significant digits.

```scad
echo("message");
echo("x =", x, "y =", y);
echo(width=width, height=height);  // Named output
```

### Echo function (v2019.05+)
Can be used inline in expressions for debugging:
```scad
r = echo("computing r:", a, b) a * b;
```

## render

Forces full CGAL geometry evaluation in preview mode. Useful for:
- Performance with complex assemblies (caches the result)
- Fixing convexity artifacts in preview
- Preventing z-fighting visual issues

```scad
render(convexity=2) {
    difference() {
        cube(20);
        sphere(12);
    }
}
```

## Parent Module Inspection

```scad
$parent_modules    // Count of modules in the instantiation stack
parent_module(n)   // Name of module n levels up (0 = immediate parent)
```

```scad
module outer() {
    inner();
}

module inner() {
    echo(parent_module(0));  // "outer"
    echo($parent_modules);   // 2
}
```

## version

```scad
version()          // Returns [YYYY, M, D] vector
version_num()      // Returns YYYYMMDD integer
```

```scad
if (version_num() >= 20190500)
    echo("Using 2019.05 or later features");
```
