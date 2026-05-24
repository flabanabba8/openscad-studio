# Mathematical Functions

## Trigonometric Functions

All angles are in **degrees** (not radians).

| Function | Description | Example |
|----------|-------------|---------|
| `cos(deg)` | Cosine | `cos(60)` = 0.5 |
| `sin(deg)` | Sine | `sin(90)` = 1 |
| `tan(deg)` | Tangent | `tan(45)` = 1 |
| `acos(val)` | Arc cosine (degrees) | `acos(0.5)` = 60 |
| `asin(val)` | Arc sine (degrees) | `asin(1)` = 90 |
| `atan(val)` | Arc tangent, range -90..+90 | `atan(1)` = 45 |
| `atan2(y, x)` | Full-circle arc tangent, range -180..+180 | `atan2(1, 1)` = 45 |

**Note:** `atan2(y, x)` is preferred over `atan(y/x)` because it handles all quadrants and avoids division by zero.

## Rounding Functions

| Function | Description | Example |
|----------|-------------|---------|
| `abs(x)` | Absolute value | `abs(-5)` = 5 |
| `sign(x)` | Sign: returns -1, 0, or 1 | `sign(-3)` = -1 |
| `floor(x)` | Largest integer <= x | `floor(4.7)` = 4, `floor(-4.7)` = -5 |
| `ceil(x)` | Smallest integer >= x | `ceil(4.3)` = 5, `ceil(-4.3)` = -4 |
| `round(x)` | Nearest integer (0.5 away from zero) | `round(4.5)` = 5, `round(-4.5)` = -5 |

## Logarithmic & Exponential

| Function | Description | Example |
|----------|-------------|---------|
| `ln(x)` | Natural logarithm (base e) | `ln(1)` = 0 |
| `log(x)` | Logarithm base 10 | `log(100)` = 2 |
| `pow(base, exp)` | Exponentiation | `pow(2, 10)` = 1024 |
| `sqrt(x)` | Square root | `sqrt(16)` = 4 |
| `exp(x)` | e^x | `exp(1)` = 2.71828... |

## Min / Max

```scad
min(a, b)            // Minimum of two values
min(a, b, c, ...)    // Minimum of multiple values
min(vector)           // Minimum element of a vector

max(a, b)            // Maximum of two values
max(a, b, c, ...)    // Maximum of multiple values
max(vector)           // Maximum element of a vector
```

```scad
min(3, 5)         // 3
max([1, 8, 3])    // 8
min(width, 100)   // Clamp to max 100
```

## Vector Functions

| Function | Description | Example |
|----------|-------------|---------|
| `norm(v)` | Euclidean length of vector | `norm([3,4])` = 5 |
| `cross(v1, v2)` | Cross product (3D) or scalar z-component (2D) | `cross([1,0,0],[0,1,0])` = `[0,0,1]` |

```scad
// Normalize a vector to unit length
function normalize(v) = v / norm(v);
```

## Random Numbers

```scad
rands(min, max, count)
rands(min, max, count, seed)
```

Generates a vector of `count` pseudo-random doubles in the half-open interval `[min, max)`.

```scad
r = rands(0, 10, 5);         // 5 random numbers between 0 and 10
r = rands(0, 1, 3, 42);      // Seeded for reproducibility
```

## Table Lookup

```scad
lookup(key, table)
```

Performs lookup with **linear interpolation** in a sorted table of `[key, value]` pairs.

```scad
// Tapered profile
function profile(x) = lookup(x, [
    [0, 10],
    [5, 12],
    [10, 8],
    [15, 5],
    [20, 3]
]);

// Use in model
for (x = [0:20])
    translate([x, 0, 0])
        cylinder(h=profile(x), r=1);
```

## Vector/List Operations

| Function | Description | Example |
|----------|-------------|---------|
| `len(v)` | Element count (or string length) | `len([1,2,3])` = 3, `len("abc")` = 3 |
| `concat(a, b, ...)` | Concatenates vectors | `concat([1,2], [3])` = `[1,2,3]` |

**Note:** `len()` returns `undef` for non-collection types (numbers, booleans).

## Let Expression

Binds variables within an expression scope. Assignments are sequential.

```scad
let(a = 5, b = a * 2, c = a + b) echo(c);  // 15

// In list comprehension
result = [for (i = [1:5]) let (sq = i*i) [i, sq]];
```

## Special Values

| Expression | Result |
|------------|--------|
| `1/0` | `inf` |
| `-1/0` | `-inf` |
| `0/0` | `nan` |
| `sqrt(-1)` | `nan` |
| `sin(1/0)` | `nan` |
| `ln(0)` | `-inf` |
| `ln(1/0)` | `inf` |

`nan` is the only value not equal to itself: `nan != nan` is `true`.

## Useful Derived Functions

```scad
// Clamp value to range
function clamp(val, lo, hi) = max(lo, min(hi, val));

// Linear interpolation
function lerp(a, b, t) = a + (b - a) * t;

// Map value from one range to another
function map(val, in_min, in_max, out_min, out_max) =
    (val - in_min) / (in_max - in_min) * (out_max - out_min) + out_min;

// Degrees to radians (rarely needed since OpenSCAD uses degrees)
function deg2rad(d) = d * PI / 180;
function rad2deg(r) = r * 180 / PI;
```
