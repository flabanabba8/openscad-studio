# String Functions

## str

Converts values to string and concatenates them.

```scad
str(value1, value2, ...)
```

```scad
str("Width: ", 42)            // "Width: 42"
str("x=", x, " y=", y)       // "x=10 y=20"
str(PI)                        // "3.14159"
```

**Note:** This is the primary string concatenation method. There is no `+` operator for strings.

## chr

Returns the character(s) for given Unicode/ASCII code point(s).

```scad
chr(code)           // Single character
chr([c1, c2, ...])  // Multiple characters concatenated
```

```scad
chr(65)             // "A"
chr(97)             // "a"
chr([72,101,108])   // "Hel"
chr([65:90])        // "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
```

## ord

Returns the Unicode code point for the first character of a string.

```scad
ord(string)
```

```scad
ord("A")            // 65
ord("a")            // 97
ord("ABC")          // 65 (first character only)
```

## search

Searches for values within strings or vectors. Returns index positions.

```scad
search(match, string_or_vector)
search(match, string_or_vector, num_returns)
search(match, string_or_vector, num_returns, index_col)
```

| Parameter | Default | Description |
|-----------|---------|-------------|
| `match` | - | Value to find (string, number, or list) |
| `num_returns` | 1 | Matches per search term; 0 = all |
| `index_col` | 0 | Column index for nested list search |

### String search
```scad
search("a", "abcdabcd")           // [0]         (first match)
search("a", "abcdabcd", 0)        // [[0, 4]]    (all matches)
search("abc", "abcdef", 0)        // [[0],[1],[2]]  (each char separately)
```

### Vector search
```scad
data = [[1,"a"], [2,"b"], [3,"c"]];
search(2, data)                    // [1]  (index where 2 found in column 0)
search("b", data, 0, 1)           // [[1]] (search column 1)
```

## concat

Combines elements of multiple vectors into a single vector (also listed under [Math Functions](math-functions.md)).

```scad
concat(vector1, vector2, ...)
```

```scad
concat([1,2], [3,4])              // [1,2,3,4]
concat([1], [2], [3])             // [1,2,3]
concat([1,2], 3)                  // [1,2,3]
concat("ab", "cd")                // ["ab","cd"]  (not string concat -- use str())
```

## len

Returns element count of a vector or character count of a string.

```scad
len(vector_or_string)
```

```scad
len([1, 2, 3])       // 3
len("hello")          // 5
len([[1,2],[3,4]])    // 2  (number of outer elements)
len(42)               // undef  (not a collection)
```

## Type Test Functions

Test the type of a value. All return boolean.

| Function | Tests for |
|----------|-----------|
| `is_undef(x)` | `undef` |
| `is_bool(x)` | Boolean |
| `is_num(x)` | Number (including `inf`, but not `nan`) |
| `is_string(x)` | String |
| `is_list(x)` | Vector/list |
| `is_function(x)` | Function literal |

```scad
is_num(42)           // true
is_num("42")         // false
is_string("hello")   // true
is_list([1,2,3])     // true
is_undef(undef)      // true
is_num(0/0)          // false  (nan is not a valid number)
```

## Common String Patterns

### Building filenames
```scad
for (i = [1:5]) {
    filename = str("part_", i, ".stl");
    echo(filename);  // "part_1.stl", "part_2.stl", etc.
}
```

### Debug output
```scad
module debug_dims(label, size) {
    echo(str(label, ": ", size[0], "x", size[1], "x", size[2], "mm"));
}
```

### Character iteration
```scad
word = "HELLO";
for (i = [0:len(word)-1]) {
    echo(word[i]);  // "H", "E", "L", "L", "O"
}
```
