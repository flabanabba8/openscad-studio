# Control Flow & List Comprehensions

## for Loop

Iterates over ranges or lists, creating geometry for each iteration. Each iteration creates a new scope.

```scad
// Range-based
for (i = [0:4]) { ... }             // 0, 1, 2, 3, 4
for (i = [0:2:10]) { ... }          // 0, 2, 4, 6, 8, 10
for (i = [0:0.5:2]) { ... }         // 0, 0.5, 1, 1.5, 2

// List-based
for (size = [10, 20, 30]) { ... }
for (pos = [[0,0], [10,0], [20,0]]) { ... }

// Nested (flat result)
for (x = [0:2], y = [0:2]) { ... }  // 9 iterations total
```

```scad
// Row of spheres
for (i = [0:4])
    translate([i * 15, 0, 0])
        sphere(r=5);

// Grid of cylinders
for (x = [0:3], y = [0:3])
    translate([x * 10, y * 10, 0])
        cylinder(h=5, r=2);

// From a list of positions
holes = [[5,5], [15,5], [25,5], [15,15]];
for (pos = holes)
    translate([pos[0], pos[1], 0])
        cylinder(h=10, r=2);
```

## if / else

Conditional geometry or assignments.

```scad
if (condition) { ... }
if (condition) { ... } else { ... }
if (cond1) { ... } else if (cond2) { ... } else { ... }
```

```scad
// Conditional geometry
if (with_handle) {
    translate([0, 0, height])
        cube([10, 2, 5]);
}

// Conditional in modules
module mount(type="screw") {
    if (type == "screw") {
        cylinder(h=10, d=3.4);
    } else if (type == "snap") {
        cube([5, 2, 8]);
    } else {
        echo("Unknown mount type");
    }
}
```

**Important:** `if` in OpenSCAD is a geometry statement, not an imperative control flow. You cannot use it to conditionally assign variables in the enclosing scope (inner scope values don't leak out).

## let

Binds variables within a scope. Assignments are sequential (later variables can reference earlier ones).

```scad
let(a = 5, b = a * 2, c = a + b) { ... }
```

```scad
// In modules
module bracket(w, d, h) {
    let(wall = 2, inner_w = w - wall*2) {
        difference() {
            cube([w, d, h]);
            translate([wall, wall, wall])
                cube([inner_w, d, h]);
        }
    }
}

// In expressions
x = let(a = 3, b = 4) sqrt(a*a + b*b);  // 5
```

## intersection_for

Creates the intersection of geometry across all iterations.

```scad
intersection_for(i = [0:2]) {
    rotate([0, 0, i * 60])
        cube([100, 20, 20], center=true);
}
```

## List Comprehensions

Generate vectors using functional expressions. Requires v2015.03+.

### Basic generation
```scad
[for (i = [0:4]) i]                    // [0, 1, 2, 3, 4]
[for (i = [0:4]) i * i]               // [0, 1, 4, 9, 16]
[for (i = [1:5]) [i, i*i]]            // [[1,1], [2,4], [3,9], [4,16], [5,25]]
```

### Filtering with if
```scad
[for (i = [1:10]) if (i % 2 == 0) i]  // [2, 4, 6, 8, 10]
[for (i = [1:20]) if (i % 3 == 0) i]  // [3, 6, 9, 12, 15, 18]
```

### If-else (v2019.05+)
```scad
[for (i = [1:5]) if (i % 2 == 0) i else -i]  // [-1, 2, -3, 4, -5]
```

### Let in comprehensions
```scad
[for (i = [1:5]) let(sq = i*i, cb = i*i*i) [i, sq, cb]]
// [[1,1,1], [2,4,8], [3,9,27], [4,16,64], [5,25,125]]
```

### each keyword (v2019.05+)

Flattens/unwraps nested lists within a comprehension.

```scad
[for (a = [1:3]) each [a, a*10]]       // [1, 10, 2, 20, 3, 30]
[each [1,2], each [3,4]]               // [1, 2, 3, 4]
```

### Nested comprehensions

**Flat result (single for with multiple variables):**
```scad
[for (x = [0:2], y = [0:2]) [x, y]]
// [[0,0], [0,1], [0,2], [1,0], [1,1], [1,2], [2,0], [2,1], [2,2]]
```

**Nested structure (nested brackets):**
```scad
[for (x = [0:2]) [for (y = [0:2]) [x, y]]]
// [[[0,0],[0,1],[0,2]], [[1,0],[1,1],[1,2]], [[2,0],[2,1],[2,2]]]
```

### String iteration (v2019.05+)
```scad
[for (c = "Hello") c]                 // ["H", "e", "l", "l", "o"]
```

### C-style recursive for (v2019.05+)
```scad
// Fibonacci sequence
[for (a=0, b=1; a < 1000; x=a+b, a=b, b=x) a]
// [0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 610, 987]
```

### Multiple generators (v2019.05+)

Combine independent comprehensions without `concat()`:

```scad
points = [
    for (a = [0:10]) [a, sin(a*36)],
    for (a = [10:-1:0]) [a, cos(a*36)],
    [0, 0]
];
```

### Identity matrix
```scad
[for (a = [0:2]) [for (b = [0:2]) a == b ? 1 : 0]]
// [[1,0,0], [0,1,0], [0,0,1]]
```

## Useful Patterns

### Flatten nested vector
```scad
function flatten(l) = [for (a = l) for (b = a) b];
flatten([[1,2], [3,4], [5]])  // [1, 2, 3, 4, 5]
```

### Select by indices
```scad
function select(v, indices) = [for (i = indices) v[i]];
select(["a","b","c","d"], [3, 0, 2])  // ["d", "a", "c"]
```

### Quicksort
```scad
function quicksort(arr) =
    len(arr) <= 1 ? arr :
    let(
        pivot = arr[floor(len(arr)/2)],
        lesser = [for (x = arr) if (x < pivot) x],
        equal = [for (x = arr) if (x == pivot) x],
        greater = [for (x = arr) if (x > pivot) x]
    )
    concat(quicksort(lesser), equal, quicksort(greater));
```

### Generate circle points
```scad
function circle_points(r, n) =
    [for (i = [0:n-1]) let(a = i * 360/n) [r*cos(a), r*sin(a)]];
```

## assert

Halts rendering if a condition is false. Useful for parameter validation (v2019.05+).

```scad
assert(condition);
assert(condition, "error message");
```

```scad
module box(size, wall) {
    assert(wall > 0, "Wall thickness must be positive");
    assert(wall < min(size)/2, "Wall too thick for given size");
    difference() {
        cube(size);
        translate([wall, wall, wall])
            cube(size - [wall*2, wall*2, 0]);
    }
}
```
