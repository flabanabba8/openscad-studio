# Raw Source: https://en.wikibooks.org/wiki/OpenSCAD_User_Manual/The_OpenSCAD_Language

**Status:** Immutable — do not edit after initial save.

---

This is a printable version of only **The OpenSCAD Language** Everything else is at **[OpenSCAD User Manual/Print version](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Print_version "OpenSCAD User Manual/Print version")** For the Contents governed by [hide] or [show], what you see is what gets printed. This message is not printed.

  

  

# Chapter 1 -- General

OpenSCAD User Manual/The OpenSCAD Language

| **The text in its current form is incomplete.**  
---|---  
  
OpenSCAD is a [2D](https://en.wikipedia.org/wiki/2D_computer_graphics "w:2D computer graphics")/[3D](https://en.wikipedia.org/wiki/3D_computer_graphics_software "w:3D computer graphics software") and [solid modeling](https://en.wikipedia.org/wiki/Solid_modeling "w:Solid modeling") program that is based on a [Functional programming](https://en.wikipedia.org/wiki/Functional_programming "w:Functional programming") [language](https://en.wikipedia.org/wiki/Procedural_modeling "w:Procedural modeling") used to create [models](https://en.wikipedia.org/wiki/Polygonal_modeling "w:Polygonal modeling") that are previewed on the screen, and rendered into 3D [mesh](https://en.wikipedia.org/wiki/Polygon_mesh "w:Polygon mesh") that can be exported in a variety of 2D/3D file formats. 

## Introduction to Syntax

A script in the OpenSCAD language is used to create 2D or 3D models. This script is a free format list of statements, e.g.: 
    
    
     variable = value;
     object();
     operator() object();
     operator() {
         variable = value;
         object();
     }
     operator() operator() {
         object();
         object();
     }
     operator() {
         operator() object();
         operator() {
             object();
             object();
         }
     }
    

Assignments
    Assignment statements associate a value with a name.

Objects
    Objects are the building blocks for models, created by 2D and 3D primitives and user-defined modules. Objects end in a semicolon ';'.
    Examples are: cube(), sphere(), polygon(), circle(), etc.

Operators
    Operators, or transformations, modify the location, color and other properties of objects. Operators use braces '{}' when their scope covers more than one action. More than one operator may be used for the same object or group of objects. Multiple operators are processed Right to Left, that is, the operator closest to the object is processed first.
    Examples:
    
    
       cube(5);
       x = 4+y;
       rotate(40) square(5,10);
       translate([10,5]) {
           circle(5);
           square(4);
       }
       rotate(60) color("red") {
           circle(5);
           square(4);
       }
       color("blue") {
           translate([5,3,0]) sphere(5);
           rotate([45,0,45]) {
               cylinder(10);
               cube([5,6,7]);
           }
       }
    

## Comments

Comments are a way of leaving notes within the script, or code, (either to yourself or to future programmers) describing how the code works, or what it does. Comments are not evaluated by the compiler, and should not be used to describe self-evident code. 

OpenSCAD uses C++-style comments: 
    
    
    // This is a comment
      
    myvar = 10; // The rest of the line is a comment
      
    /*
       Multi-line comments
       can span multiple lines.
    */
    

## Values and Data Types

A value in OpenSCAD is either a Number (like 42), a Boolean (like true), a String (like "foo"), a Range (like [0: 1: 10]), a Vector (like [1,2,3]), or the Undefined value (undef). Values can be stored in variables, passed as function arguments, and returned as function results. 

[OpenSCAD is a dynamically typed language with a fixed set of data types. There are no type names, and no user defined types.] 

### Numbers

Numbers are the most important type of value in OpenSCAD, and they are written in the familiar decimal notation used in other languages, e.g., -1, 42, 0.5, 2.99792458e+8. 

[Note: Requires version Development snapshot] Hexadecimal constants are allowed in the C style, `0x` followed by hexadecimal digits. [OpenSCAD does not support octal notation for numbers.] 

In addition to decimal numerals, the following name for a special number is defined: 

  * `PI`

OpenSCAD has only a single kind of number, which is a 64 bit IEEE floating point number. OpenSCAD does not distinguish integers and floating point numbers as two different types, nor does it support complex numbers. Because OpenSCAD uses the IEEE floating point standard, there are a few deviations from the behavior of numbers in mathematics: 

  * We use binary floating point. A fractional number is not represented exactly unless the denominator is a power of 2. For example, 0.2 (2/10) does not have an exact internal representation, but 0.25 (1/4) and 0.375 (3/8) are represented exactly.
  * The largest representable number is about 1e308. If a numeric result is too large, then the result can be infinity (printed as inf by echo).
  * The smallest representable number is about -1e308. If a numeric result is too small, then the result can be -infinity (printed as -inf by echo).
  * Values are precise to about 16 decimal digits.
  * If a numeric result is invalid, then the result can be Not A Number (printed as nan by echo).
  * If a non-zero numeric result is too close to zero to be representable, then the result is -0 if the result is negative, otherwise it is 0. Zero (0) and negative zero (-0) are treated as two distinct numbers by some of the math operations, and are printed differently by 'echo', although they compare as equal.

The constants `inf` and `nan` are not supported as numeric constants by OpenSCAD, even though you can compute numbers that are printed this way by 'echo'. You can define variables with these values by using: 
    
    
    inf = 1e200 * 1e200;
    nan = 0 / 0;
    echo(inf,nan);
    

The value `nan` is the only OpenSCAD value that is not equal to any other value, including itself. Although you can test if a variable 'x' has the undefined value using 'x == undef', you can't use 'x == 0/0' to test if x is Not A Number. Instead, you must use 'x != x' to test if x is nan. 

### Boolean values

Booleans are variables with two states, typically denoted in OpenSCAD as true and false. Boolean variables are typically generated by conditional tests and are employed by conditional statement 'if()'. conditional operator '? :', and generated by logical operators `!` (not), `&&` (and), and `||` (or). Statements such as `if()` actually accept non-boolean variables, but most values are converted to `true` in a boolean context. The values that count as `false` are: 

  * `false`
  * `0` and `-0`
  * `""`
  * `[]`
  * `undef`

Note that `"false"` (the string), `[0]` (a numeric vector), `[ [] ]` (a vector containing an empty vector), `[false]` (a vector containing the Boolean value false) and `0/0` (not a number) all count as true. 

### Strings

A string is a sequence of zero or more unicode characters. String values are used to specify file names when importing a file, and to display text for debugging purposes when using echo(). Strings can also be used with the [**text()** primitive](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Text "OpenSCAD User Manual/Text"), added in version **2015.03**. 

A string literal is written as a sequence of characters enclosed in quotation marks `"`, like this: `""` (an empty string), or `"this is a string"`. 

To include a `"` character in a string literal, use `\"`. To include a `\` character in a string literal, use `\\`. The following escape sequences beginning with `\` can be used within string literals: 

  * \" → "
  * \\\ → \
  * \t → tab
  * \n → newline
  * \r → carriage return
  * \x21 → ! - valid only in the range from \x01 to \x7f, \x00 produces a space
  * \u03a9 → Ω - 4 digit unicode code point, see **text()** for further information on unicode characters
  * \U01f600 → 😀 - 6 digit unicode code point

This behavior is new since OpenSCAD-2011.04. You can upgrade old files using the following sed command: `sed 's/\\/\\\\/g' non-escaped.scad > escaped.scad`

**Example:**
    
    
     echo("The quick brown fox \tjumps \"over\" the lazy dog.\rThe quick brown fox.\nThe \\lazy\\ dog.");
      
     **result**  
    
       ECHO: "The quick brown fox     jumps "over" the lazy dog.
       The quick brown fox.
       The \lazy\ dog."
      
     **old result**
       ECHO: "The quick brown fox \tjumps \"over\" the lazy dog.
       The quick brown fox.\nThe \\lazy\\ dog."
    

### Ranges

Ranges are used by [ for() loops](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Conditional_and_Iterator_Functions#For_Loop "OpenSCAD User Manual/Conditional and Iterator Functions") and [children()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/User-Defined_Functions_and_Modules#Children "OpenSCAD User Manual/User-Defined Functions and Modules"). They have 2 varieties: 

    [<_start_ >:<_end_ >]
    [<_start_ >:<_increment_ >:<_end_ >]

A missing <_increment_ > defaults to 1. 

Although enclosed in square brackets [] , they are not vectors. They use colons : for separators rather than commas. 
    
    
    r1 = [0:10];
    r2 = [0.5:2.5:20];
    echo(r1); // ECHO: [0: 1: 10]
    echo(r2); // ECHO: [0.5: 2.5: 20]
    

**In version 2021.01 and earlier** , a range in the form [<_start_ >:<_end_ >] with <_start_ > greater than <_end_ > generates a warning and is equivalent to [<_end_ >: 1: <_start_ >]. 

A range in the form [<_start_ >:1:<_end_ >] with <_start_ > greater than <_end_ > does not generate a warning and is equivalent to []. [Note: Requires version Development snapshot] This also applies when the increment is omitted. 

The <_increment_ > in a range may be negative (for versions after 2014). A start value less than the end value, with a negative increment, does not generate a warning and is equivalent to []. 

You should take care with step values that cannot be represented exactly as binary floating point numbers. Integers are okay, as are fractional values whose denominator is a power of two. For example, 0.25 (1/4) and 0.375 (3/8) are safe, but 0.2 (2/10) may cause problems. The problem with these step values is that your range may have more or fewer elements than you expect, due to inexact arithmetic. 

### The Undefined Value

The undefined value is a special value written as `undef`. It is the initial value of a variable that hasn't been assigned a value, and it is often returned as a result by functions or operations that are passed illegal arguments. Finally, `undef` can be used as a null value, equivalent to `null` or `NULL` in other programming languages. 

All arithmetic expressions containing `undef` values evaluate as `undef`. In logical expressions, `undef` is equivalent to `false`. Relational operator expressions with `undef` evaluate as `false` except for `undef==undef`, which is `true`. 

Note that numeric operations may also return 'nan' (not-a-number) to indicate an illegal argument. For example, `0/false` is `undef`, but `0/0` is 'nan'. Relational operators like < and > return `false` if passed illegal arguments. Although `undef` is a language value, 'nan' is not. 

## Variables

OpenSCAD variables are created by a statement with a name or [identifier](https://en.wikipedia.org/wiki/Identifier_\(computer_programming\) "w:Identifier \(computer programming\)"), assignment via an expression and a semicolon. The role of arrays, found in many imperative languages, is handled in OpenSCAD via vectors. Valid identifiers are composed of simple characters and underscores [a-zA-Z0-9_]. High_ASCII and Unicode characters are not allowed. 

**Before Development snapshot** , variable names can begin with digits. In **Development snapshot** , names starting with `0x` and followed by hexadecimal digits represent a hexadecimal constant, and other variable names beginning with digits will trigger a warning. 
    
    
    var = 25;
    xx = 1.25 * cos(50);
    y = 2*xx+var;
    logic = true;
    MyString = "This is a string";
    a_vector = [1,2,3];
    rr = a_vector[2];      // member of vector
    range1 = [-1.5:0.5:3]; // for() loop range
    xx = [0:5];            // alternate for() loop range
    

OpenSCAD is a [ Functional](https://en.wikipedia.org/wiki/Functional_programming "w:Functional programming") programming language, so such [variables](https://en.wikipedia.org/wiki/Variable_\(computer_science\)\) "w:Variable \(computer science\)\)") are bound to expressions and keep a single value during their entire lifetime due to the requirements of [referential transparency](https://en.wikipedia.org/wiki/Referential_transparency_\(computer_science\) "w:Referential transparency \(computer science\)"). In [imperative languages](https://en.wikipedia.org/wiki/Imperative_programming "w:Imperative programming"), such as C, the same behavior is seen as constants, which are typically contrasted with normal variables. 

In other words, OpenSCAD variables are more like constants, but with an important difference. If variables are assigned a value multiple times, only the last assigned value is used in all places in the code. See further discussion at #Variables cannot be changed. This behavior is due to the need to supply variable input on the [command line](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Using_OpenSCAD_in_a_command_line_environment "OpenSCAD User Manual/Using OpenSCAD in a command line environment"), via the use of _-D variable=value_ option. OpenSCAD currently places that assignment at the end of the source code, and thus must allow a variable's value to be changed for this purpose. 

Values cannot be modified during run time; all variables are effectively constants that do not change once created. Each variable retains its last assigned value, in line with [Functional](https://en.wikipedia.org/wiki/Functional_programming "w:Functional programming") programming languages. Unlike [Imperative](https://en.wikipedia.org/wiki/Imperative_programming "w:Imperative programming") languages, such as C, OpenSCAD is not an iterative language, and therefore the concept of _x_ =  _x_ \+ 1 is not valid. The only way an expression like this works in OpenSCAD is if the _x_ on the right comes from a parent scope, such as an argument list, and the assignment operation creates a new _x_ in the current scope. Understanding this concept leads to understanding the beauty of OpenSCAD. 

**Before version 2015.03** , it was not possible to do assignments at any place except the file top-level and module top-level. Inside an _if/else_ or _for_ loop, assign() was needed. 

**Since version 2015.03** , variables can now be assigned in any scope. Note that assignments are valid only within the scope in which they are defined - it is still not possible to leak values to an outer scope. See Scope of variables for more details. 
    
    
    a=0;
    if (a==0) 
      {
     a=1; //  before 2015.03 this line would generate a Compile Error
          //  since 2015.03  no longer an error, but the value a=1 is confined to within the braces {}
      }
    

### Undefined variable

Referring to a variable that has not had a value assigned triggers a warning, and yields the special value **undef**. 

It is possible to detect an undefined variable using `is_undef(var)`. (Note that the simpler `var == undef` will yield a warning.) 
    
    
     **Example**
      
     echo("Variable a is ", a);                // Variable a is undef, triggers a warning
     if (is_undef(a)) {                        // does not trigger a warning
       echo("Variable a is tested undefined"); // Variable a is tested undefined
     }
    

### Scope of variables

When operators such as translate() and color() need to encompass more than one action ( actions end in ;), braces {} are needed to group the actions, creating a new, inner scope. When there is only one semicolon, braces are usually optional. 

Each pair of braces grouping "children" of an operator creates a new scope inside the scope where they were used. **Since 2015.03** , new variables can be created within this new scope. New values can be given to variables that were created in an outer scope. These variables and their values are also available to further inner scopes created within this scope, but are **not available** to anything outside this scope. Variables still have only the last value assigned within a scope. 
    
    
                           // scope 1
     a = 6;                // create a
     echo(a,b);            //                6, undef
     translate([5,0,0]){   // scope 1.1
       a= 10;
       b= 16;              // create b
       echo(a,b);          //              100, 16   a=10; was overridden by later a=100;
       color("blue") {     // scope 1.1.1
         echo(a,b);        //              100, 20
         cube();
         b=20;
       }                   // back to 1.1
       echo(a,b);          //              100, 16
       a=100;              // override a in 1.1
     }                     // back to 1   
     echo(a,b);            //                6, undef
     color("red"){         // scope 1.2
       cube();
       echo(a,b);          //                6, undef
     }                     // back to 1
     echo(a,b);            //                6, undef
      
     //In this example, scopes 1 and 1.1 are outer scopes to 1.1.1 but 1.2 is not.
    

    **Anonymous scopes** are not considered scopes:
    
    
     {
       angle = 45;
     }
     rotate(angle) square(10);
    

For() loops are not an exception to the rule about variables having only one value within a scope. A copy of loop contents is created for each pass. Each pass is given its own scope, allowing any variables to have unique values for that pass. No, you still can't do a = a + 1. 

### Variables cannot be changed

The simplest description of OpenSCAD variables is that an assignment creates a new variable in the current scope, and that it's not legal to set a variable that has already been set in the current scope. In a lot of ways, it's best to think of them as named constants, calculated on entry to the scope, but there's a catch. If you set a variable twice in the same scope, the second assignment triggers a warning (which may abort the program, depending on preferences settings). It does *not* then replace the value of the variable - rather, it replaces the original assignment, at its position in the list of assignments. The original assignment is never executed. 
    
    
    a = 1;   // never executed
    echo(a); // 2
    a = 2;   // executed at the position of the original assignment
    echo(a); // 2
    

That's still not the complete story. There are two special cases that do not trigger warnings: 

  * if the first assignment is in the top level of an `include` file, and the second assignment is in the including file.
  * If the first assignment is in the top level of the program source, and the second assignment comes from a `-D` option or from the Customizer.

While this appears to be counter-intuitive, it allows you to do some interesting things: for instance, if you set up your shared library files to have default values defined as variables at their root level, when you include that file in your own code you can 're-define' or override those constants by simply assigning a new value to them - and other variables based on that variable are based on the value from the main program. 
    
    
    // main.scad
    include <lib.scad>
    a = 2;
    echo(b);
    
    
    
    // lib.scad
    a = 1;
    b = a + 1;
    

will produce 3. 

### Special variables

Special variables provide an alternate means of passing arguments to modules and functions. All variables starting with a '$' are special variables, similar to special variables in lisp. As such they are more dynamic than regular variables. (for more details see [Other Language Features](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features#Special_variables "OpenSCAD User Manual/Other Language Features")) 

## Vectors

A vector or list is a sequence of zero or more OpenSCAD values. Vectors are collections of numeric or boolean values, variables, vectors, strings or any combination thereof. They can also be expressions that evaluate to one of these. Vectors handle the role of arrays found in many imperative languages. The information here also applies to lists and tables that use vectors for their data. 

A vector has square brackets, [] enclosing zero or more items (elements or members), separated by commas. A vector can contain vectors, which can contain vectors, etc. 

**Examples**
    
    
       [1,2,3]
       [a,5,b]
       []
       [5.643]
       ["a","b","string"]
       [[1,r],[x,y,z,4,5]]
       [3, 5, [6,7], [[8,9],[10,[11,12],13], c, "string"]
       [4/3, 6*1.5, cos(60)]
    

use in OpenSCAD: 
    
    
      cube( [width,depth,height] );           // optional spaces shown for clarity
      translate( [x,y,z] )
      polygon( [ [x0,y0],  [x1,y1],  [x2,y2] ] );
    

### Creation

Vectors are created by writing the list of elements, separated by commas, and enclosed in square brackets. Variables are replaced by their values. 
    
    
      cube([10,15,20]);
      a1 = [1,2,3];
      a2 = [4,5];
      a3 = [6,7,8,9];
      b  = [a1,a2,a3];    // [ [1,2,3], [4,5], [6,7,8,9] ]  note increased nesting depth
    

Vectors can be initialized using a for loop enclosed in square brackets. 

The following example initializes the vector _result_ with a length _n_ of 10 values to the value of _a_.
    
    
    n = 10;
    a = 0;
    
    result = [ for (i=[0:n-1]) a ];
    echo(result); //ECHO: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
    

The following example shows a vector _result_ with a _n_ length of 10 initialized with values that are alternatively _a_ or _b_ respectively if the index position _i_ is an even or an odd number.
    
    
    n = 10;
    a = 0;
    b = 1;
    result = [ for (i=[0:n-1]) (i % 2 == 0) ? a : b ];
    echo(result); //ECHO: [0, 1, 0, 1, 0, 1, 0, 1, 0, 1]

### Indexing elements within vectors

Elements within vectors are numbered from 0 to n - 1 where n is the length returned by len(). Address elements within vectors with the following notation: 
    
    
    e[5]           // element no 5 (sixth) at   1st nesting level
    e[5][2]        // element 2 of element 5    2nd nesting level
    e[5][2][0]     // element 0 of 2 of 5       3rd nesting level
    e[5][2][0][1]  // element 1 of 0 of 2 of 5  4th nesting level
    

example elements with lengths from len()
    
    
    e = [ [1], [], [3,4,5], "string", "x", [[10,11],[12,13,14],[[15,16],[17]]] ];  // length 6
    
    address       length  element
    e[0]          1       [1]
    e[1]          0       []
    e[5]          3       [ [10,11], [12,13,14], [[15,16],[17]] ]
    e[5][1]       3       [ 12, 13, 14 ]
    e[5][2]       2       [ [15,16], [17] ]
    e[5][2][0]    2       [ 15, 16 ]
    e[5][2][0][1] undef   16
        
    e[3]          6       "string"
    e[3 ][2]      1       "r"
      
    s = [2,0,5]; a = 2;
    s[a]          undef   5
    e[s[a]]       3       [ [10,11], [12,13,14], [[15,16],[17]] ]
    

#### String indexing

The elements (characters) of a string can be accessed: 
    
    
    "string"[2]    //resolves to "r"
    
    

#### Dot notation indexing

The first three elements of a vector can be accessed with an alternate dot notation: 
    
    
    e.x    //equivalent to e[0]
    e.y    //equivalent to e[1]
    e.z    //equivalent to e[2]
    

### Vector operators

#### concat

[Note: Requires version 2015.03] 

`concat()` combines the elements of 2 or more vectors into a single vector. No change in nesting level is made. 
    
    
     vector1 = [1,2,3]; vector2 = [4]; vector3 = [5,6];
     new_vector = concat(vector1, vector2, vector3); // [1,2,3,4,5,6]
      
     string_vector = concat("abc","def");                 // ["abc", "def"]
     one_string = str(string_vector[0],string_vector[1]); // "abcdef"
    

#### len

`len()` is a function that returns the length of vectors or strings. Indices of elements are from [0] to [length-1]. 

    **vector**

    Returns the number of elements at this level.
    Single values, which are **not** vectors, raise an error.
    **string**

    Returns the number of characters in a string.
    
    
     a = [1,2,3]; echo(len(a));   //  3
    

See example elements with lengths

### Matrix

A matrix is a vector of vectors. 
    
    
    Example that defines a 2D rotation matrix
    mr = [
         [cos(angle), -sin(angle)],
         [sin(angle),  cos(angle)]
        ];
    

## Objects

[Note: Requires version Development snapshot] 

Objects store collections of data, like vectors, but the individual members are accessed by string names rather than by numeric indexes. They are analogous to JavaScript objects or Python dictionaries. 

### Creating an object

The `object()` function can be used to create objects. `object()` processes its arguments left to right, adding them to the object under construction. It accepts three different styles of argument, which can be mixed as desired: 

The first form is this: 
    
    
       <name>=<value>
    

This form is convenient for cases where the name is constant and suitable for use as an identifier. 

The second form is this: 
    
    
       [
           [ <name-string>, <value> ],
           ...
       ]
    

This form allows calculated names and names that are not suitable as identifiers. It also allows lists of members that are derived from other processing - from a list comprehension, perhaps. 

The third form is this: 
    
    
       <object>
    

If an argument is itself an object, its members are added to the object under construction. 

If a member is mentioned more than once, the last mention wins. Thus you can copy an object, replacing one member, using `object(obj, name=newvalue)`. 

You can remove a member from the object under construction using the list form, supplying only a name and no value - e.g., `object(obj, [ [ "unwanted" ] ])`

### Retrieving a value from an object
    
    
       obj.name
    

Retrieves the named value from the object, for a name that is constant and syntactically suitable for use as an identifier. 
    
    
       obj["name"]
    

Retrieves the named value from the object, for a name that is an arbitrary string expression. 

Note that members with identifier-like names can be accessed using either mechanism. The choice depends on the particular use case. 

If the specified member is not present in the object, yields `undef`. 

### Iterating over object members
    
    
      for (name = obj) { ... }
    

iterates over the members of the object, in an unspecified order, setting `name` to the name of each member. It is then typically desirable to access the value using `obj[name]`. 

This construct works for [flow-control `for`](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Conditional_and_Iterator_Functions#For_Loop "OpenSCAD User Manual/Conditional and Iterator Functions"), [intersection_for()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Conditional_and_Iterator_Functions#Intersection_For_Loop "OpenSCAD User Manual/Conditional and Iterator Functions"), and [list-comprehension `for`](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/List_Comprehensions#for "OpenSCAD User Manual/List Comprehensions"). 

### Examples
    
    
       // Create an object with a few members.
       o1 = object(a = 1, b = "hello", c = true);
    
    
    
       // Retrieve a member using a constant name.
       echo(o1.b);      // "hello"
    
    
    
       // Retrieve members using a name that varies.
       for (k = [ "a", "b" ])
           echo(o1[k]);    // 1; "hello"
    
    
    
       // Copy the object, changing "c", adding "d", and removing "a".
       o2 = object(o1, c = false, d = "dog", ["a"](//en.wikibooks.org/w/index.php?title=%22a%22&action=edit&redlink=1 ""a" \(does not exist\)"));
       echo(o2);        // { b = "hello"; c = false; d = "dog"; }
    
    
    
       // Create an object, calculating the names to use.
       o3 = object([
           for (i = [1:3])
               [ str("x", i), i*i ]
       ]);
       echo(o3);        // { x1 = 1; x2 = 4; x3 = 9; }
    
    
    
       // Merge the three objects together.
       o4 = object(o1, o2, o3);
       // Separately print each member of the result
       for (name = o4)
           echo(name = name, value = o4[name]);
       // name = "a", value = 1
       // name = "b", value = "hello"
       // name = "c", value = false
       // name = "d", value = "dog"
       // name = "x1", value = 1
       // name = "x2", value = 4
       // name = "x3", value = 9
    

## Getting input

There is no mechanism for variable input from keyboard or reading from arbitrary files. There is no prompting mechanism, no input window, or input fields or any way to manually enter data while the script is running. 

Variables can be set via: 

  * assignments in the script
  * [the Customizer](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Customizer "OpenSCAD User Manual/Customizer")
  * `-D` at the [command line interface](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Using_OpenSCAD_in_a_command_line_environment "OpenSCAD User Manual/Using OpenSCAD in a command line environment")
  * accessing data in a few file formats (stl, dxf, png, etc).

With the exception of DXF files, data from files is not accessible to the script, although to a limited extent the script may be able to manipulate the data as a whole. For example, STL files can be rendered in OpenSCAD, translated, clipped, etc. But the internal data that constitutes the STL file is inaccessible. 

### Getting a point from a drawing

Getting a point is useful for reading an origin point in a 2D view in a technical drawing. The function dxf_cross reads the intersection of two lines on a layer you specify and returns the intersection point. This means that the point must be given with two lines in the DXF file, and not a point entity. 
    
    
    OriginPoint = dxf_cross(file="drawing.dxf", layer="SCAD.Origin", 
                            origin=[0, 0], scale=1);
    

### Getting a dimension value

You can read dimensions from a technical drawing. This can be useful to read a rotation angle, an extrusion height, or spacing between parts. In the drawing, create a dimension that does not show the dimension value, but an identifier. To read the value, you specify this identifier from your program: 
    
    
    TotalWidth = dxf_dim(file="drawing.dxf", name="TotalWidth",
                            layer="SCAD.Origin", origin=[0, 0], scale=1);
    

For a nice example of both functions, see Example009 and the image on the [homepage of OpenSCAD](http://www.openscad.org/). 

# Chapter 2 -- 3D Objects

OpenSCAD User Manual/The OpenSCAD Language

## [](//en.wikibooks.org/wiki/Help:Development_stages "0% developed  as of November 14, 2009") [Primitive Solids](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Primitive_Solids "OpenSCAD User Manual/Primitive Solids")

### cube

* * *

Creates a cube or rectangular prism (i.e., a "box") in the first [octant](https://en.wikipedia.org/wiki/Octant_\(solid_geometry\) "w:Octant \(solid geometry\)"). When center is true, the cube is centered on the origin. Argument names are optional if given in the order shown here. 
    
    
    cube(size = [x,y,z], center = true/false);
    cube(size =  x ,     center = true/false);
    

    **parameters** :

    

    **size**

    single value, cube with all sides this length
    3 value array [x,y,z], rectangular prism with dimensions x, y and z.
    **center**

    **false** (default), 1st (positive) octant, one corner at (0,0,0)
    **true** , cube is centered at (0,0,0)
    
    
    default values:  cube();   yields:  cube(size = [1, 1, 1], center = false);
    

    **examples** :

[](//en.wikibooks.org/wiki/File:OpenSCAD_example_Cube.jpg)
    
    
    equivalent scripts for this example
     cube(size = 18);
     cube(18);
     cube([18,18,18]);
     .
     cube(18,false);
     cube([18,18,18],false);
     cube([18,18,18],center=false);
     cube(size = [18,18,18], center = false);
     cube(center = false,size = [18,18,18] );
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_example_Box.jpg)
    
    
    equivalent scripts for this example
     cube([18,28,8],true);
     box=[18,28,8];cube(box,true);
    

### sphere

* * *

Creates a sphere at the origin of the coordinate system. The r argument name is optional. To use d instead of r, d must be named. 

**Parameters**

r
    Radius. This is the radius of the sphere.
d
    Diameter. This is the diameter of the sphere.

The resolution of the sphere is based on the size of the sphere and the **$fa** , **$fs** and **$fn** variables. For more information on these special variables see [Circle resolution: $fa, $fs, and $fn](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features#circleres "OpenSCAD User Manual/Other Language Features"). 
    
    
     default values:  sphere();   yields:   sphere($fn = 0, $fa = 12, $fs = 2, r = 1);
    

**Usage Examples**
    
    
    sphere(r = 1);
    sphere(r = 5);
    sphere(r = 10);
    sphere(d = 2);
    sphere(d = 10);
    sphere(d = 20);
    
    
    
    // this creates a high resolution sphere with a 2mm radius
    sphere(2, $fn=100); 
    
    
    
    // also creates a 2mm high resolution sphere but this one 
    // does not have as many small triangles on the poles of the sphere
    sphere(2, $fa=5, $fs=0.1); 
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_sphere_in_different_sizes.png "Sample OpenSCAD spheres, showing clearly the difference in scale.")

### cylinder

* * *

Creates a cylinder or cone centered about the z axis. When center is true, it is also centered vertically along the z axis. 

Parameter names are optional if given in the order shown here. If a parameter is named, all following parameters must also be named. 
    
    
    cylinder(h = height, r1 = BottomRadius, r2 = TopRadius, center = true/false);
    

NOTES: 

The 2nd & 3rd positional parameters are r1 & r2, if r, d, d1 or d2 are used they must be named. 

Using r1 & r2 or d1 & d2 with either value of zero will make a cone shape, a non-zero non-equal value will produce a section of a cone (a [Conical Frustum](https://en.wikipedia.org/wiki/Frustum "w:Frustum")). r1 & d1 define the base width, at [0,0,0], and r2 & d2 define the top width. 

    **Parameters**

    

    **h** : height of the cylinder or cone
    **r** : radius of cylinder. r1 = r2 = r.
    **r1** : radius, bottom of cone.
    **r2** : radius, top of cone.
    **d** : diameter of cylinder. r1 = r2 = d / 2. [Note: Requires version 2014.03]
    **d1** : diameter, bottom of cone. r1 = d1 / 2. [Note: Requires version 2014.03]
    **d2** : diameter, top of cone. r2 = d2 / 2. [Note: Requires version 2014.03]
    **center**

    **false** (default), z ranges from 0 to h
    **true** , z ranges from -h/2 to +h/2

The resolution of a cylinder is based on its radius and the **$fa** , **$fs** and **$fn** variables. For a cone, the resolution is based on the radius of the larger end. For more information on these special variables see [Circle resolution: $fa, $fs, and $fn](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features#circleres "OpenSCAD User Manual/Other Language Features"). 
    
    
    defaults: cylinder();  yields: cylinder($fn = 0, $fa = 12, $fs = 2, h = 1, r1 = 1, r2 = 1, center = false);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Cone_15x10x20.jpg)
    
    
    equivalent scripts
     cylinder(h=15, r1=9.5, r2=19.5, center=false);
     cylinder(  15,    9.5,    19.5, false);
     cylinder(  15,    9.5,    19.5);
     cylinder(  15,    9.5, d2=39  );
     cylinder(  15, d1=19,  d2=39  );
     cylinder(  15, d1=19,  r2=19.5);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Cone_15x10x0.jpg)
    
    
    equivalent scripts
     cylinder(h=15, r1=10, r2=0, center=true);
     cylinder(  15,    10,    0,        true);
     cylinder(h=15, d1=20, d2=0, center=true);
    

  * [](//en.wikibooks.org/wiki/File:OpenSCAD_Cylinder_20x10_false.jpg "center = false")

center = false

  * [](//en.wikibooks.org/wiki/File:OpenSCAD_Cylinder_20x10_true.jpg "center = true")

center = true

    
    
    equivalent scripts
     cylinder(h=20, r=10, center=true);
     cylinder(  20,   10, 10,true);
     cylinder(  20, d=20, center=true);
     cylinder(  20,r1=10, d2=20, center=true);
     cylinder(  20,r1=10, d2=2*10, center=true);
    

    **use of $fn**

Larger values of $fn create smoother, more circular, surfaces at the cost of longer rendering time. Some use medium values during development for the faster rendering, then change to a larger value for the final F6 rendering. 

However, use of small values can produce some interesting non circular objects. A few examples are show here: 

  * [](//en.wikibooks.org/wiki/File:3_sided_fiqure.jpg)

  * [](//en.wikibooks.org/wiki/File:4_sided_pyramid.jpg)

  * [](//en.wikibooks.org/wiki/File:4_sided_part_pyramid.jpg)

    
    
    scripts for these examples
     cylinder(20,20,20,$fn=3);
     cylinder(20,20,00,$fn=4);
     cylinder(20,20,10,$fn=4);
    

    **undersized holes**

Using cylinder() with difference() to place holes in objects creates undersized holes. This is because circular paths are approximated with polygons inscribed within in a circle. The points of the polygon are on the circle, but straight lines between are inside. To have all of the hole larger than the true circle, the polygon must lie wholly outside of the circle (circumscribed). [Modules for circumscribed holes](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/undersized_circular_objects "OpenSCAD User Manual/undersized circular objects")

  * [](//en.wikibooks.org/wiki/File:OpenSCAD_Under_size_hole.jpg)

    
    
    script for this example
     poly_n = 6;
     color("blue") translate([0, 0, 0.02]) linear_extrude(0.1) circle(10, $fn=poly_n);
     color("green") translate([0, 0, 0.01]) linear_extrude(0.1) circle(10, $fn=360);
     color("purple") linear_extrude(0.1) circle(10/cos(180/poly_n), $fn=poly_n);
    

In general, a polygon of radius  r {\displaystyle r} has a radius to the midpoint of any side as  r m = r cos ⁡ ( 180 / n ) {\displaystyle r_{m}=r\cos(180/n)} . If only the midpoint radius  r m {\displaystyle r_{m}} is known (for example, to fit a hex key into a hexagonal hole), then the polygon radius is  r = r m cos ⁡ ( 180 / n ) {\displaystyle r={\frac {r_{m}}{\cos(180/n)}}} . 

### polyhedron

* * *

A polyhedron is the most general 3D primitive solid. It can be used to create any regular or irregular shape including those with concave as well as convex features. Curved surfaces are approximated by a series of flat surfaces. 
    
    
    polyhedron( points = [ [X0, Y0, Z0], [X1, Y1, Z1], ... ], triangles = [ [P0, P1, P2], ... ], convexity = N);   // before 2014.03
    polyhedron( points = [ [X0, Y0, Z0], [X1, Y1, Z1], ... ], faces = [ [P0, P1, P2, P3, ...], ...], convexity = N);   // 2014.03 & later
    

    **Parameters**

    **points**

    Vector of 3d points or vertices. Each point is in turn a vector, [x,y,z], of its coordinates.
    Points may be defined in any order. N points are referenced, in the order defined, as 0 to N-1.

    

    **triangles** [Deprecated: triangles is deprecated and will be removed in a future release. Use **faces** parameter instead.**]**

    Vector of faces that collectively enclose the solid. Each face is a vector containing the indices (0 based) of 3 points from the points vector.

    

    **faces** [Note: Requires version 2014.03] 

    Vector of faces that collectively enclose the solid. Each face is a vector containing the indices (0 based) of 3 or more points from the points vector.
    Faces may be defined in any order, but the points of each face must be ordered correctly (see below). Define enough faces to fully enclose the solid, with no overlap.
    If points that describe a single face are not on the same plane, the face is automatically split into triangles as needed.

    

    **convexity**

    Integer. The convexity parameter specifies the maximum number of faces a ray intersecting the object might penetrate. This parameter is needed only for correct display of the object in OpenCSG preview mode. It has no effect on the polyhedron rendering. For display problems, setting it to 10 should work fine for most cases.
    
    
     default values: polyhedron(); yields: polyhedron(points = undef, faces = undef, convexity = 1);
    

In the list of faces, for each face it is arbitrary which point you start with, but the points of the face (referenced by the index into the list of points) must be ordered in **clockwise** direction when looking at each face from outside **inward**. The back is viewed from the back, the bottom from the bottom, etc. 

Another way to remember this ordering requirement is to use the **left-hand rule**. Using your left hand, stick your thumb up and curl your fingers as if giving the thumbs-up sign, point your thumb away from the face, and order the points in the direction your fingers curl (this is the opposite of the [STL file format](https://en.wikipedia.org/wiki/STL_\(file_format\)#Facet_normal "w:STL \(file format\)") convention, which uses a "right-hand rule"). Try this on the example below. 

    **Example 1** Using polyhedron to generate cube( [ 10, 7, 5 ] );
[](//en.wikibooks.org/wiki/File:Cube_numbers.jpg)point numbers for cube [](//en.wikibooks.org/wiki/File:Cube_flat.jpg)unfolded cube faces
    
    
      
    
    CubePoints = [
      [  0,  0,  0 ],  //0
      [ 10,  0,  0 ],  //1
      [ 10,  7,  0 ],  //2
      [  0,  7,  0 ],  //3
      [  0,  0,  5 ],  //4
      [ 10,  0,  5 ],  //5
      [ 10,  7,  5 ],  //6
      [  0,  7,  5 ]]; //7
      
    CubeFaces = [
      [0,1,2,3],  // bottom
      [4,5,1,0],  // front
      [7,6,5,4],  // top
      [5,6,2,1],  // right
      [6,7,3,2],  // back
      [7,4,0,3]]; // left
      
    polyhedron( CubePoints, CubeFaces );
    
    
    
    equivalent descriptions of the bottom face
      [0,1,2,3],
      [0,1,2,3,0],
      [1,2,3,0],
      [2,3,0,1],
      [3,0,1,2],
      [0,1,2],[2,3,0],   // 2 triangles with no overlap
      [1,2,3],[3,0,1],
      [1,2,3],[0,1,3],
    

    **Example 2** A square base pyramid:
[](//en.wikibooks.org/wiki/File:Openscad-polyhedron-squarebasepyramid.png)A simple polyhedron, square base pyramid
    
    
    polyhedron(
      points=[ [10,10,0],[10,-10,0],[-10,-10,0],[-10,10,0], // the four points at base
               [0,0,10]  ],                                 // the apex point 
      faces=[ [0,1,4],[1,2,4],[2,3,4],[3,0,4],              // each triangle side
                  [1,0,3],[2,1,3] ]                         // two triangles for square base
     );
    

    **Example 3** A triangular prism:
[](//en.wikibooks.org/wiki/File:OpenSCAD_prism_unfolded.png)A polyhedron triangular prism; prism unfolded to show external faces
    
    
    module prism(l, w, h) {
        polyhedron(// pt      0        1        2        3        4        5
                   points=[[0,0,0], [0,w,h], [l,w,h], [l,0,0], [0,w,0], [l,w,0]],
                   // top sloping face (A)
                   faces=[[0,1,2,3],
                   // vertical rectangular face (B)
                   [2,1,4,5],
                   // bottom face (C)
                   [0,3,5,4],
                   // rear triangular face (D)
                   [0,4,1],
                   // front triangular face (E)
                   [3,2,5]]
                   );}  
    prism(10, 10, 5);
    

#### Debugging polyhedra

* * *

Mistakes in defining polyhedra include not having all faces in clockwise order (viewed from outside - a bottom need to be viewed from below), overlap of faces and missing faces or portions of faces. As a general rule, the polyhedron faces should also satisfy manifold conditions: 

  * exactly two faces should meet at any polyhedron edge.
  * if two faces have a vertex in common, they should be in the same cycle face-edge around the vertex.

The first rule eliminates polyhedra like two cubes with a common edge and not watertight models; the second excludes polyhedra like two cubes with a common vertex. 

When viewed from the outside, the points describing each face must be in the same clockwise order, and provides a mechanism for detecting counterclockwise. When the thrown together view (F12) is used with F5, CCW faces are shown in pink. Reorder the points for incorrect faces. Rotate the object to view all faces. The pink view can be turned off with F10. 

OpenSCAD allows, temporarily, commenting out part of the face descriptions so that only the remaining faces are displayed. Use // to comment out the rest of the line. Use /* and */ to start and end a comment block. This can be part of a line or extend over several lines. Viewing only part of the faces can be helpful in determining the right points for an individual face. Note that a solid is not shown, only the faces. If using F12, all faces have one pink side. Commenting some faces helps also to show any internal face. 

  

[](//en.wikibooks.org/wiki/File:Cube_2_face.jpg)example 1 showing only 2 faces
    
    
    CubeFaces = [
    /* [0,1,2,3],  // bottom
       [4,5,1,0],  // front */
       [7,6,5,4],  // top
    /* [5,6,2,1],  // right
       [6,7,3,2],  // back */
       [7,4,0,3]]; // left
    

  

After defining a polyhedron, its preview may seem correct. The polyhedron alone may even render fine. However, to be sure it is a valid manifold and that it can generate a valid STL file, union it with any cube and render it (F6). If the polyhedron disappears, it means that it is not correct. Revise the winding order of all faces and the two rules stated above. 

#### Mis-ordered faces

* * *

    **Example 4** a more complex polyhedron with mis-ordered faces

When you select 'Thrown together' from the view menu and **compile (preview F5)** the design (**not** compile and render!) the preview shows the mis-oriented polygons highlighted. Unfortunately this highlighting is not possible in the OpenCSG preview mode because it would interfere with the way the OpenCSG preview mode is implemented.) 

Below you can see the code and the picture of such a problematic polyhedron, the bad polygons (faces or compositions of faces) are in pink. 
    
    
    // Bad polyhedron
    polyhedron
        (points = [
    	       [0, -10, 60], [0, 10, 60], [0, 10, 0], [0, -10, 0], [60, -10, 60], [60, 10, 60], 
    	       [10, -10, 50], [10, 10, 50], [10, 10, 30], [10, -10, 30], [30, -10, 50], [30, 10, 50]
    	       ], 
         faces = [
    		  [0,2,3],   [0,1,2],  [0,4,5],  [0,5,1],   [5,4,2],  [2,4,3],
                      [6,8,9],  [6,7,8],  [6,10,11], [6,11,7], [10,8,11],
    		  [10,9,8], [0,3,9],  [9,0,6], [10,6, 0],  [0,4,10],
                      [3,9,10], [3,10,4], [1,7,11],  [1,11,5], [1,7,8],  
                      [1,8,2],  [2,8,11], [2,11,5]
    		  ]
         );
    

[](//en.wikibooks.org/wiki/File:Openscad-bad-polyhedron.png)Polyhedron with badly oriented polygons

A correct polyhedron would be the following: 
    
    
    polyhedron
        (points = [
    	       [0, -10, 60], [0, 10, 60], [0, 10, 0], [0, -10, 0], [60, -10, 60], [60, 10, 60], 
    	       [10, -10, 50], [10, 10, 50], [10, 10, 30], [10, -10, 30], [30, -10, 50], [30, 10, 50]
    	       ], 
         faces = [
    		  [0,3,2],  [0,2,1],  [4,0,5],  [5,0,1],  [5,2,4],  [4,2,3],
                      [6,8,9],  [6,7,8],  [6,10,11],[6,11,7], [10,8,11],
    		  [10,9,8], [3,0,9],  [9,0,6],  [10,6, 0],[0,4,10],
                      [3,9,10], [3,10,4], [1,7,11], [1,11,5], [1,8,7],  
                      [2,8,1],  [8,2,11], [5,11,2]
    		  ]
         );
    

Beginner's tip

If you don't really understand "orientation", try to identify the mis-oriented pink faces and then invert the sequence of the references to the points vectors until you get it right. E.g. in the above example, the third triangle (_[0,4,5]_) was wrong and we fixed it as _[4,0,5]_. Remember that a face list is a circular list. In addition, you may select "Show Edges" from the "View Menu", print a screen capture and number both the points and the faces. In our example, the points are annotated in black and the faces in blue. Turn the object around and make a second copy from the back if needed. This way you can keep track. 

“Clockwise” technique

Orientation is determined by clockwise circular indexing. This means that if you're looking at the triangle (in this case [4,0,5]) from the outside you'll see that the path is clockwise around the center of the face. The winding order [4,0,5] is clockwise and therefore good. The winding order [0,4,5] is counter-clockwise and therefore bad. Likewise, any other clockwise order of [4,0,5] works: [5,4,0] & [0,5,4] are good too. If you use the clockwise technique, you'll always have your faces outside (outside of OpenSCAD, other programs do use counter-clockwise as the outside though). 

Think of it as a "left hand rule": 

If you place your left hand on the face with your fingers curled in the direction of the order of the points, your thumb should point outward. If your thumb points inward, you need to reverse the winding order. 

[](//en.wikibooks.org/wiki/File:Openscad-bad-polyhedron-annotated.png)Polyhedron with badly oriented polygons

Succinct description of a 'Polyhedron' 

  * Points define all of the points/vertices in the shape.
  * Faces is a list of polygons that connect up the points/vertices.

Each point, in the point list, is defined with a 3-tuple x,y,z position specification. Points in the point list are automatically enumerated starting from zero for use in the faces list (0,1,2,3,... etc). 

Each face, in the faces list, is defined by selecting 3 or more of the points (using the point order number) out of the point list. 

e.g. faces=[ [0,1,2] ] defines a triangle from the first point (points are zero referenced) to the second point and then to the third point. 

When looking at any face from the outside, the face must list all points in a clockwise order. 

#### Point repetitions in a polyhedron point list

The point list of the polyhedron definition may have repetitions. When two or more points have the same coordinates they are considered the same polyhedron vertex. So, the following polyhedron: 
    
    
    points = [[ 0, 0, 0], [10, 0, 0], [ 0,10, 0],
              [ 0, 0, 0], [10, 0, 0], [ 0,10, 0],
              [ 0,10, 0], [10, 0, 0], [ 0, 0,10],
              [ 0, 0, 0], [ 0, 0,10], [10, 0, 0],
              [ 0, 0, 0], [ 0,10, 0], [ 0, 0,10]];
    polyhedron(points, [[0,1,2], [3,4,5], [6,7,8], [9,10,11], [12,13,14]]);
    

define the same tetrahedron as: 
    
    
    points = [[0,0,0], [0,10,0], [10,0,0], [0,0,10]];
    polyhedron(points, [[0,2,1], [0,1,3], [1,2,3], [0,3,2]]);
    

## 3D to 2D Projection

Using `projection()`, you can create 2d drawings from 3d models, and export them to the dxf format. It works by projecting a 3D model to the (x,y) plane, with z at 0. If `cut=true`, only points with z=0 are considered (effectively cutting the object), with `cut=false`(_the default_), points above and below the plane are considered as well (creating a proper projection). 

**Example** : Consider example002.scad, that comes with OpenSCAD. 

[](//en.wikibooks.org/wiki/File:Openscad_projection_example_2x.png)

Then you can do a 'cut' projection, which gives you the 'slice' of the x-y plane with z=0. 
    
    
    projection(cut = true) example002();
    

[](//en.wikibooks.org/wiki/File:Openscad_projection_example_3x.png)

You can also do an 'ordinary' projection, which gives a sort of 'shadow' of the object onto the xy plane. 
    
    
    projection(cut = false) example002();
    

[](//en.wikibooks.org/wiki/File:Openscad_example_projection_8x.png)

**Another Example**

You can also use projection to get a 'side view' of an object. Let's take example002, rotate it, and move it up out of the X-Y plane: 
    
    
    translate([0,0,25]) rotate([90,0,0]) example002();
    

[](//en.wikibooks.org/wiki/File:Openscad_projection_example_4x.png)

Now we can get a side view with projection() 
    
    
    projection() translate([0,0,25]) rotate([90,0,0]) example002();
    

[](//en.wikibooks.org/wiki/File:Openscad_projection_example_5x.png)

Links: 

  * [More complicated example](http://www.gilesbathgate.com/2010/06/extracting-2d-mendel-outlines-using-openscad/) from Giles Bathgate's blog

# Chapter 3 -- 2D Objects

OpenSCAD User Manual/The OpenSCAD Language

All 2D primitives can be transformed with 3D transformations. They are usually used as part of a 3D extrusion. Although they are infinitely thin, they are rendered with a 1-unit thickness. 

**Note** : Trying to subtract with `difference()` from 3D object will lead to unexpected results in final rendering. 

### square

* * *

Creates a square or rectangle in the first quadrant. When `center` is true the square is centered on the origin. Argument names are optional if given in the order shown here. 
    
    
    square(size = [x, y], center = true/false);
    square(size =  x    , center = true/false);
    

    **parameters** :

    

    **size**

    single value, square with both sides this length
    2 value array [x,y], rectangle with dimensions x and y
    **center**

    **false** (default), 1st (positive) quadrant, one corner at (0,0)
    **true** , square is centered at (0,0)
    
    
    default values:  square();   yields:  square(size = [1, 1], center = false);
    

    **examples** :

[](//en.wikibooks.org/wiki/File:OpenScad_Square_10_x_10.jpg "10x10 square")
    
    
    equivalent scripts for this example
     square(size = 10);
     square(10);
     square([10,10]);
     .
     square(10,false);
     square([10,10],false);
     square([10,10],center=false);
     square(size = [10, 10], center = false);
     square(center = false,size = [10, 10] );
    

[](//en.wikibooks.org/wiki/File:OpenScad_Square_20x10.jpg "OpenScad square 20x10")
    
    
    equivalent scripts for this example
     square([20,10],true);
     a=[20,10];square(a,true);
    

### circle

* * *

Creates a circle at the origin. All parameters, except r, **must** be named. 
    
    
    circle(r=radius | d=diameter);
    

    **Parameters**

    **r** : circle radius. r name is the only one optional with circle. 

    circle resolution is based on size, using $fa or $fs.

    

    

    For a small, high resolution circle you can make a large circle, then scale it down, or you could set $fn or other special variables. Note: These examples exceed the resolution of a 3d printer as well as of the display screen.
    
    
    scale([1/100, 1/100, 1/100]) circle(200); // create a high resolution circle with a radius of 2.
    circle(2, $fn=50);                        // Another way.
    

    

    **d** : circle diameter (only available in versions later than 2014.03).
    **$fa** : minimum angle (in degrees) of each fragment.
    **$fs** : minimum circumferential length of each fragment.
    **$fn** : **fixed** number of fragments in 360 degrees. Values of 3 or more override $fa and $fs. 

    If they are used, $fa, $fs and $fn must be named parameters. [click here for more details,](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features "OpenSCAD User Manual/Other Language Features").
    
    
    defaults:  circle(); yields:  circle($fn = 0, $fa = 12, $fs = 2, r = 1);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Circle_10.jpg "circle for user manual description")

Equivalent scripts for this example 
    
    
     circle(10);
     circle(r=10);
     circle(d=20);
     circle(d=2+9*2);
    

#### Ellipses

* * *

An ellipse can be created from a circle by using either `scale()` or `resize()` to make the x and y dimensions unequal. See [OpenSCAD User Manual/Transformations](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Transformations "OpenSCAD User Manual/Transformations")

[](//en.wikibooks.org/wiki/File:OpenScad_Ellipse_from_circle.jpg "Ellipse from circle") [](//en.wikibooks.org/wiki/File:OpenScad_Ellipse_from_circle_top_view.jpg "Ellipse from circle top view")
    
    
    equivalent scripts for this example
     resize([30,10])circle(d=20);
     scale([1.5,.5])circle(d=20);
    

#### Regular Polygons

* * *

A regular polygon of 3 or more sides can be created by using `circle()` with $fn set to the number of sides. The following two pieces of code are equivalent. 
    
    
     circle(r=1, $fn=4);
    
    
    
     module regular_polygon(order = 4, r=1){
         angles=[ for (i = [0:order-1]) i*(360/order) ];
         coords=[ for (th=angles) [r*cos(th), r*sin(th)] ];
         polygon(coords);
     }
     regular_polygon();
    

These result in the following shapes, where the polygon is inscribed within the circle with all sides (and angles) equal. One corner points to the positive x direction. For irregular shapes see the polygon primitive below. 

[](//en.wikibooks.org/wiki/File:OpenSCAD_regular_polygon_using_circle.jpg)
    
    
    script for these examples
     translate([-42,  0]){circle(20,$fn=3);%circle(20,$fn=90);}
     translate([  0,  0]) circle(20,$fn=4);
     translate([ 42,  0]) circle(20,$fn=5);
     translate([-42,-42]) circle(20,$fn=6);
     translate([  0,-42]) circle(20,$fn=8);
     translate([ 42,-42]) circle(20,$fn=12);
     
     color("black"){
         translate([-42,  0,1])text("3",7,,center);
         translate([  0,  0,1])text("4",7,,center);
         translate([ 42,  0,1])text("5",7,,center);
         translate([-42,-42,1])text("6",7,,center);
         translate([  0,-42,1])text("8",7,,center);
         translate([ 42,-42,1])text("12",7,,center);
     }
    

### polygon

* * *

Creates a multiple sided shape from a list of x,y coordinates. A polygon is the most powerful 2D object. It can create anything that circle and squares can, as well as much more. This includes irregular shapes with both concave and convex edges. In addition it can place holes within that shape. 
    
    
    polygon(points = [ [x, y], ... ], paths = [ [p1, p2, p3..], ...], convexity = N);
    

Parameters

    **points**

    The list of x,y points of the polygon. : A vector of 2 element vectors.
    Note: points are indexed from 0 to n-1.
    **paths**

    default 

    If no path is specified, all points are used in the order listed.
    single vector 

    The order to traverse the points. Uses indices from 0 to n-1. May be in a different order and use all or part, of the points listed.
    multiple vectors 

    Creates primary and secondary shapes. Secondary shapes are subtracted from the primary shape (like `difference()`). Secondary shapes may be wholly or partially within the primary shape.

    

    A closed shape is created by returning from the last point specified to the first.

    **convexity**

    Integer number of "inward" curves, ie. expected path crossings of an arbitrary line through the polygon. See below.
    
    
    defaults:   polygon();  yields:  polygon(points = undef, paths = undef, convexity = 1);
    

#### Without holes

[](//en.wikibooks.org/wiki/File:OpenSCAD_Polygon_Example_Rhomboid.jpg)
    
    
    equivalent scripts for this example
     polygon(points=[[0,0],[100,0],[130,50],[30,50]]);
     polygon([[0,0],[100,0],[130,50],[30,50]], paths=[[0,1,2,3]]);
     polygon([[0,0],[100,0],[130,50],[30,50]],[[3,2,1,0]]);
     polygon([[0,0],[100,0],[130,50],[30,50]],[[1,0,3,2]]);
        
     a=[[0,0],[100,0],[130,50],[30,50]];
     b=[[3,0,1,2]];
     polygon(a);
     polygon(a,b);
     polygon(a,[[2,3,0,1,2]]);
    

#### One hole

[](//en.wikibooks.org/wiki/File:Openscad-polygon-example1.png)
    
    
    equivalent scripts for this example
     polygon(points=[[0,0],[100,0],[0,100],[10,10],[80,10],[10,80]], paths=[[0,1,2],[3,4,5]],convexity=10);
    
     triangle_points =[[0,0],[100,0],[0,100],[10,10],[80,10],[10,80]];
     triangle_paths =[[0,1,2],[3,4,5]];
     polygon(triangle_points,triangle_paths,10);
    

The 1st path vector, [0,1,2], selects the points, [0,0],[100,0],[0,100], for the primary shape. The 2nd path vector, [3,4,5], selects the points, [10,10],[80,10],[10,80], for the secondary shape. The secondary shape is subtracted from the primary ( think `[difference()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/CSG_Modelling#difference "OpenSCAD User Manual/CSG Modelling")` ). Since the secondary is wholly within the primary, it leaves a shape with a hole. 

#### Multi hole

[Note: Requires version 2015.03] (for use of `concat()`) 

[](//en.wikibooks.org/wiki/File:OpenSCAD_romboid_with_holes.jpg)

  

    
    
          //example polygon with multiple holes
    a0 = [[0,0],[100,0],[130,50],[30,50]];     // main
    b0 = [1,0,3,2];
    a1 = [[20,20],[40,20],[30,30]];            // hole 1
    b1 = [4,5,6];
    a2 = [[50,20],[60,20],[40,30]];            // hole 2
    b2 = [7,8,9];
    a3 = [[65,10],[80,10],[80,40],[65,40]];    // hole 3
    b3 = [10,11,12,13];
    a4 = [[98,10],[115,40],[85,40],[85,10]];   // hole 4
    b4 = [14,15,16,17];
    a  = concat (a0,a1,a2,a3,a4);
    b  = [b0,b1,b2,b3,b4];
    polygon(a,b);
          //alternate 
    polygon(a,[b0,b1,b2,b3,b4]);
    

#### Extruding a 3D shape from a polygon

[](//en.wikibooks.org/wiki/File:Example_openscad_3dshape.png)
    
    
       translate([0,-20,10]) {
           rotate([90,180,90]) {
               linear_extrude(50) {
                   polygon(
                       points = [
                          //x,y
                           /*
                                      O  .
                           */
                           [-2.8,0],
                           /*
                                    O__X  .
                           */
                           [-7.8,0],
                           /*
                                  O
                                   \
                                    X__X  .
                           */
                           [-15.3633,10.30],
                           /*
                                  X_______._____O
                                   \         
                                    X__X  .
                           */
                           [15.3633,10.30],
                           /*
                                  X_______._______X
                                   \             /
                                    X__X  .     O
                           */
                           [7.8,0],
                           /*
                                  X_______._______X
                                   \             /
                                    X__X  .  O__X
                           */
                           [2.8,0],
                           /*
                               X__________.__________X
                                \                   /
                                 \              O  /
                                  \            /  /
                                   \          /  /
                                    X__X  .  X__X
                           */
                           [5.48858,5.3],
                           /*
                               X__________.__________X
                                \                   /
                                 \   O__________X  /
                                  \            /  /
                                   \          /  /
                                    X__X  .  X__X
                           */
                           [-5.48858,5.3],
                                       ]
                                   );
                               }
           }
       }
    

#### convexity

The convexity parameter specifies the maximum number of front sides (back sides) a ray intersecting the object might penetrate. This parameter is needed only for correct display of the object in OpenCSG preview mode and has no effect on the polyhedron rendering. 

[](//en.wikibooks.org/wiki/File:Openscad_convexity.jpg)

This image shows a 2D shape with a convexity of 2, as the ray indicated in red crosses the 2D shapes outside⇒inside (or inside⇒outside) a maximum of 2 times. The convexity of a 3D shape would be determined in a similar way. Setting it to 10 should work fine for most cases. 

### import_dxf

* * *

[Deprecated: import_dxf() is deprecated and will be removed in a future release. Use [import()](https://en.wikibooks.org/wiki/OpenSCAD_User_Manual/The_OpenSCAD_Language#import) instead.**]**

Read a DXF file and create a 2D shape. 

**Example**
    
    
    linear_extrude(height = 5, center = true, convexity = 10)
    		import_dxf(file = "example009.dxf", layer = "plate");
    

## [text](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Text "OpenSCAD User Manual/Text")

## text()

The `text` module creates text as a 2D geometric object, using fonts installed on the local system or provided as separate font file. 

[Note: Requires version 2015.03] 

### Parameters

text
    String. The text to generate.

size
    Number. In a western script, capital letters will be approximately this tall. Default is 10. Sets the em size of the font to 100/72 times the value specified. See **em** and the note on font sizes below.

font
    String. The name of the font that should be used. This is not the name of the font file, but the logical font name (internally handled by the fontconfig library). This can also include a style parameter, see below. A list of installed fonts & styles can be obtained using the font list dialog (Window -> Font List). The default is "Liberation Sans".

direction
    String. Direction of the text flow. Possible values are "ltr" (left-to-right), "rtl" (right-to-left), "ttb" (top-to-bottom) and "btt" (bottom-to-top). Default is "ltr".

language
    String. The language of the text (e.g., "en", "ar", "ch"). Default is "en".

script
    String. The script of the text (e.g., "latin", "arabic", "hani"). Default is "latin".

halign
    String. The horizontal alignment for the text. Possible values are "left", "center" and "right". Default is "left".

valign
    String. The vertical alignment for the text. Possible values are "top", "center", "baseline" and "bottom". Default is "baseline".

spacing
    Number. Factor to increase/decrease the character spacing. The default value of 1 results in the normal spacing for the font, giving a value greater than 1 causes the letters to be spaced further apart.

em
    Number. Specifies the size of an em-square. This is the conventional measurement used for font sizing; see the note on font sizing below. [Note: Requires version Development snapshot]

$fn, $fs, and $fa
    used for subdividing curved segments of the glyphs.

**Example**

[](//en.wikibooks.org/wiki/File:OpenSCAD_text\(\)_example.png)Example 1: Result.
    
    
    text("OpenSCAD");
    

### Alignment

#### Vertical alignment

top
    The text is aligned so the top of the tallest character in your text is at the given Y coordinate.

center
    The text is aligned with the center of the bounding box at the given Y coordinate. This bounding box is based on the actual sizes of the letters, so taller letters and descenders will affect the positioning.

baseline
    The text is aligned with the font baseline at the given Y coordinate. This is the default, and is the only option that makes _different_ pieces of text align vertically, as if they were written on lined paper, regardless of character heights and descenders.

bottom
    The text is aligned so the bottom of the lowest-reaching character in your text is at the given Y coordinate.
[](//en.wikibooks.org/wiki/File:OpenSCAD_text_align_vertical.png)OpenSCAD vertical text alignment
    
    
     text = "Align";
     font = "Liberation Sans";
     
     valign = [
       [  0, "top"],
       [ 40, "center"],
       [ 75, "baseline"],
       [110, "bottom"]
     ];
     
     for (a = valign) {
       translate([10, 120 - a[0], 0]) {
         color("red") cube([135, 1, 0.1]);
         color("blue") cube([1, 20, 0.1]);
         linear_extrude(height = 0.5) {
           text(text = str(text,"_",a[1]), font = font, size = 20, valign = a[1]);
         }
       }
     }
    

The `text()` module doesn't support multi-line text, but you can make a separate call for each line, using `translate()` to space them. A spacing of 1.4* **size** is the minimum required to prevent lines overlapping (if they include descenders). 1.6* **size** is approximately the default single-spacing in many word processing programs. To get evenly spaced lines, use "baseline" vertical alignment; otherwise, lines may be lower or higher depending on their contents. 

#### Horizontal alignment

left
    The text is aligned with the left side of the bounding box at the given X coordinate. This is the default.

center
    The text is aligned with the center of the bounding box at the given X coordinate.

right
    The text is aligned with the right of the bounding box at the given X coordinate.
[](//en.wikibooks.org/wiki/File:OpenSCAD_text_align_horizontal.png)OpenSCAD horizontal text alignment
    
    
     text = "Align";
     font = "Liberation Sans";
     
     halign = [
       [10, "left"],
       [50, "center"],
       [90, "right"]
     ];
     
     for (a = halign) {
       translate([140, a[0], 0]) {
         color("red") cube([115, 2,0.1]);
         color("blue") cube([2, 20,0.1]);
         linear_extrude(height = 0.5) {
           text(text = str(text,"_",a[1]), font = font, size = 20, halign = a[1]);
         }
       }
     }
    

### Using Fonts & Styles

Fonts are specified by their logical font name; in addition a style parameter can be added to select a specific font style like "**bold** " or "_italic_ ", such as: 
    
    
    font="Liberation Sans:style=Bold Italic"
    

The font list dialog (available under Window > Font List) shows the font name and the font style for each available font. For reference, the dialog also displays the location of the font file. You can drag a font in the font list into the editor window to use in the text() statement. 

[](//en.wikibooks.org/wiki/File:OpenSCAD_font_list_dialog.png)OpenSCAD font list dialog

OpenSCAD includes the fonts _Liberation Mono_ , _Liberation Sans_ , and _Liberation Serif_. Hence, as fonts in general differ by platform type, use of these included fonts is likely to be portable across platforms. 

For common/casual text usage, the specification of one of these fonts is **recommended** for this reason. Liberation Sans is the default font to encourage this. 

In addition to the installed fonts ( for windows only fonts installed as admin for all users ), it's possible to add project specific font files. Supported font file formats are [TrueType](https://en.wikipedia.org/wiki/TrueType "w:TrueType") Fonts (*.ttf) and [OpenType](https://en.wikipedia.org/wiki/OpenType "w:OpenType") Fonts (*.otf). The files need to be registered with use<>. 
    
    
     use <ttf/paratype-serif/PTF55F.ttf>
    

After the registration, the font is listed in the font list dialog, so in case logical name of a font is unknown, it can be looked up as it was registered. 

**Example**

[](//en.wikibooks.org/wiki/File:OpenSCAD_text\(\)_font_style_example.png)Example 2: Result.
    
    
     square(10);
     
     translate([15, 15]) {
       text("OpenSCAD", font = "Liberation Sans");
     }
     
     translate([15, 0]) {
       text("OpenSCAD", font = "Liberation Sans:style=Bold Italic");
     }
    

## Metrics

[Note: Requires version Development snapshot] 

### textmetrics()

The `textmetrics()` function accepts the same parameters as `text()`, and returns an [object](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Objects "OpenSCAD User Manual/General") describing how the text would be rendered. 

The returned object has these members: 

  * **position** : the position of the lower-left corner of the generated text.
  * **size** : the size of the generated text.
  * **ascent** : the amount that the text extends above the baseline.
  * **descent** : the amount that the text extends below the baseline.
  * **offset** : the origin of the text after aligning. Text typically starts slightly right of this point.
  * **advance** : the "other end" of the text, the point at which additional text should be positioned, relative to "offset". Text generally ends slightly left of this point.

    
    
       s = "Hello, World!";
       size = 20;
       font = "Liberation Serif";
       
       tm = textmetrics(s, size=size, font=font);
       echo(tm);
       translate([0,0,1]) text("Hello, World!", size=size, font=font);
       color("black") translate(tm.position) square(tm.size);
    

yields (reformatted for readability): 

[](//en.wikibooks.org/wiki/File:OpenSCAD_textmetrics.png)Using textmetrics() to draw a box around text
    
    
       ECHO: {
           position = [0.7936, -4.2752];
           size = [149.306, 23.552];
           ascent = 19.2768;
           descent = -4.2752;
           offset = [0, 0];
           advance = [153.09, 0];
       }
    

### fontmetrics()

The `fontmetrics()` function accepts a font size and a font name, both optional, and returns an [object](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Objects "OpenSCAD User Manual/General") describing global characteristics of the font. 

**Parameters**

size
    Number, optional. The approximate height of capital letters, as described above for `text()`.

font
    String, optional. The name of the font, as described above.

em
    Number, optional. The font size, the size of the em-square, as described above.

Note that omitting the size and/or font may be useful to get information about the default font. 

Returns an object: 

  * **nominal** : usual dimensions for a glyph: 
    * **ascent** : height above the baseline
    * **descent** : depth below the baseline
  * **max** : maximum dimensions for a glyph: 
    * **ascent** : height above the baseline
    * **descent** : depth below the baseline
  * **interline** : design distance from one baseline to the next
  * **font** : identification information about the font: 
    * **family** : the font family name
    * **style** : the style (Regular, Italic, et cetera)

    
    
       echo(fontmetrics(font="Liberation Serif"));
    

yields (reformatted for readability): 
    
    
       ECHO: {
           nominal = {
               ascent = 12.3766;
               descent = -3.0043;
           };
           max = {
               ascent = 13.6312;
               descent = -4.2114;
           };
           interline = 15.9709;
           font = {
               family = "Liberation Serif";
               style = "Regular";
           };
       }
    

## Notes

### Font sizing

#### Parameters: size and em

**size** sets the size of the text in a convenient way: it sets, approximately, the height of a capital letter in a western script. 

**em** sets the size of the text in the industry-standard way: it sets the size of the [em-square](https://en.wikipedia.org/wiki/Em_\(typography\) "w:Em \(typography\)"). 

If you try to precisely correlate either of these measurements to any particular dimension of the generated text, you are likely to be unsatisfied. 

**size** is based on a miscalculation that is now maintained for compatibility. By accident, the result is that **size** approximately sets the size of capital letters. Fonts vary and may be a different height, typically slightly smaller. 

**em** is the conventional way to specify font size. Its behavior - its relationship with other measurements - matches the behavior seen in other applications and typography conventions. However, because historically it specified the size of the block of metal used to print the text, it's considerably larger than most letters. The exact relationship between the nominal font size and the actual size of glyphs depends on the design of the font. For most western fonts, the height of capital letters is about 70% of the font size. 

**textmetrics()** can be used to measure the dimensions of any particular text; **fontmetrics()** will return general information about the font. You can use those results to scale when you need the actual text to be a particular size. 

#### Units: points, millimeters, or...?

A common point of confusion is in the units used to specify font sizes. Conventional usage specifies font sizes in points, at 72 points per inch. This yields convenient numbers like 10 for typical text sizes, but there is nothing special about points; those sizes could equally be specified in inches, millimeters, or miles. 

OpenSCAD has no units. There may be units specified in exported file formats, or inferred by downstream tools, but OpenSCAD proper does not define how large a 10-unit cube is in physical units. Similarly, the size of text in OpenSCAD is specified in OpenSCAD units - which might be interpreted as millimeters or feet. If you use **em** to specify a font size of 10, you will typically get text where, as noted above, capital letters are about 7 units tall. 

It is common for users to interpret OpenSCAD units as millimeters. When interpreting OpenSCAD units as millimeters, if you want to specify text sizes in points you'll want to multiply the desired size in points by 25.4/72 to get the equivalent size in millimeters. 

### 3D text

[](//en.wikibooks.org/wiki/File:Openscad_Text_3dText.jpg)3D text example

Text can be changed from a 2 dimensional object into a 3D object by using [linear_extrude](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/2D_to_3D_Extrusion#Linear_Extrude "OpenSCAD User Manual/2D to 3D Extrusion"). 
    
    
    //3d Text Example
    linear_extrude(4)
        text("Text");
    

### Unicode

To allow specification of particular [Unicode](https://en.wikipedia.org/wiki/Unicode "w:Unicode") characters, you can specify them in a string with the following escape codes; 

  * `\x _03_` \- hex char-value (only hex values from `01` to `7f` are supported)
  * `\u _0123_` \- Unicode char with 4 hexadecimal digits (note: lowercase `\u`)
  * `\U _012345_` \- Unicode char with 6 hexadecimal digits (note: uppercase `\U`)

The null character (NUL) is mapped to the space character (SP). 
    
    
     assert(version() == [2019, 5, 0]);
     assert(ord(" ") == 32);
     assert(ord("\x00") == 32);
     assert(ord("\u0000") == 32);
     assert(ord("\U000000") == 32);
    

**Example**
    
    
    t="\u20AC10 \u263A"; // 10 euro and a smiley
    

### Font management

OpenSCAD uses fontconfig to find and manage fonts, so it's possible to list the system configured fonts on command line using the fontconfig tools in a format similar to the GUI dialog. 
    
    
    $ fc-list -f "%-60{{%{family[0]}%{:style[0]=}}}%{file}\n" | sort
    
    ...
    Liberation Mono:style=Bold Italic /usr/share/fonts/truetype/liberation2/LiberationMono-BoldItalic.ttf
    Liberation Mono:style=Bold        /usr/share/fonts/truetype/liberation2/LiberationMono-Bold.ttf
    Liberation Mono:style=Italic      /usr/share/fonts/truetype/liberation2/LiberationMono-Italic.ttf
    Liberation Mono:style=Regular     /usr/share/fonts/truetype/liberation2/LiberationMono-Regular.ttf
    ...
    

Under Windows, fonts are stored in the Windows Registry. To get a file with the font file names, use the command: 

`reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts" /s > List_Fonts_Windows.txt`

## [2D to 3D Extrusion](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/2D_to_3D_Extrusion "OpenSCAD User Manual/2D to 3D Extrusion")

| **The text in its current form is incomplete.**  
---|---  
  
[Extrusion](https://en.wikipedia.org/wiki/Extrusion "w:Extrusion") is the process of creating an object with a fixed cross-sectional profile. OpenSCAD provides two commands to create 3D solids from a 2D shape: linear_extrude() and rotate_extrude(). Linear extrusion is similar to pushing Playdoh through a press with a die of a specific shape. 

[](//en.wikibooks.org/wiki/File:Playdoh.jpg)linear_extrude() works like a Playdoh extrusion press

Rotational extrusion is similar to the process of [turning](https://en.wikipedia.org/wiki/Turning "w:Turning") or "throwing" a bowl on the [Potter's wheel](https://en.wikipedia.org/wiki/Potter%27s_wheel "w:Potter's wheel"). 

[](//en.wikibooks.org/wiki/File:Potter_in_Rabka_04.JPG)rotate_extrude() emulates throwing a vessel

Both extrusion methods work on a (possibly disjointed) 2D shape which exists on the X-Y plane. While transformations that operates on both 2D shapes and 3D solids can move a shape off the X-Y plane, when the extrusion is performed the end result is not very intuitive. What actually happens is that any information in the third coordinate (the Z coordinate) is ignored for any 2D shape, this process amounts to an implicit [projection()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/3D_to_2D_Projection "OpenSCAD User Manual/3D to 2D Projection") performed on any 2D shape before the extrusion is executed. It is recommended to perform extrusion on shapes that remains strictly on the X-Y plane. 

### linear_extrude

Linear Extrusion is an operation that takes a 2D object as input and generates a 3D object as a result. 

Extrusion follows the **V** vector which defaults to the **Z** axis, for specifying a custom value a version > 2021.01 is needed. 

In OpenSCAD Extrusion is always performed on the projection (shadow) of the 2d object xy plane; so if you rotate or apply other transformations to the 2d object before extrusion, its shadow shape is what is extruded. 

Although the extrusion is linear along the **V** vector, a twist parameter is available that causes the object to be rotated around the **V** vector as it is extruding upward. This can be used to rotate the object at its center, as if it is a spiral pillar, or produce a helical extrusion around the **V** vector, like a pig's tail. 

A scale parameter is also included so that the object can be expanded or contracted over the extent of the extrusion, allowing extrusions to be flared inward or outward. 

#### Usage
    
    
    linear_extrude(height = 5, v = [0, 0, 1], center = true, convexity = 10, twist = -fanrot, slices = 20, scale = 1.0, $fn = 16) {...}
    

You must use parameter names due to a backward compatibility issue. 

    **height** : The extrusion height.
    **center** : If true, the solid is centered after extrusion.
    **twist** : The extrusion twist in degrees.
    **scale** : Scales the 2D shape by this value over the height of the extrusion.
    **slices** : Similar to special variable $fn without being passed down to the child 2D shape.
    **segments** : Similar to slices but adding points on the polygon's segments without changing the polygon's shape.
    **convexity** : If parts of the model appear to be transparent, it may be because the preview needs a hint about the shape and you need to set the [convexity parameter](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/FAQ#Why_are_some_parts_\(e.g._holes\)_of_the_model_not_rendered_correctly? "OpenSCAD User Manual/FAQ"). 10 is a good value to try.

  
`height` must be positive. 

`v` is a 3D vector that must point into positive Z direction [Note: Requires version Development snapshot] 

`$fn` is optional and specifies the resolution of the linear_extrude (higher number brings more "smoothness", but more computation time is needed). 

If the extrusion fails for a non-trivial 2D shape, try setting the convexity parameter (the default is not 10, but 10 is a "good" value to try). See explanation further down. 

#### Twist

Twist is the number of degrees of through which the shape is extruded. Setting the parameter twist = 360 extrudes through one revolution. The twist direction follows the left hand rule. 

[](//en.wikibooks.org/wiki/File:Openscad_linext_01.jpg "twist = 0")

**0° of Twist**
    
    
    linear_extrude(height = 10, center = true, convexity = 10, twist = 0)
    translate([2, 0, 0])
    circle(r = 1);
    

[](//en.wikibooks.org/wiki/File:Openscad_linext_02.jpg "twist = -100")

**-100° of Twist**
    
    
    linear_extrude(height = 10, center = true, convexity = 10, twist = -100)
    translate([2, 0, 0])
    circle(r = 1);
    

[](//en.wikibooks.org/wiki/File:Openscad_linext_03.jpg "twist = 100")

**100° of Twist**
    
    
    linear_extrude(height = 10, center = true, convexity = 10, twist = 100)
    translate([2, 0, 0])
    circle(r = 1);
    

[](//en.wikibooks.org/wiki/File:Openscad_linext_04.jpg "twist = -500")

**-500° of Twist**
    
    
    linear_extrude(height = 10, center = true, convexity = 10, twist = -500)
    translate([2, 0, 0])
    circle(r = 1);
    

#### Center

It is similar to the parameter center of cylinders. If `center` is false the linear extrusion Z range is from 0 to height; if it is true, the range is from -height/2 to height/2. 

  
[](//en.wikibooks.org/wiki/File:Openscad_linext_04.jpg "center = true")

**center = true**
    
    
    linear_extrude(height = 10, center = true, convexity = 10, twist = -500)
    translate([2, 0, 0])
    circle(r = 1);
    

  
[](//en.wikibooks.org/wiki/File:Openscad_linext_05.jpg "center = false")

**center = false**
    
    
    linear_extrude(height = 10, center = false, convexity = 10, twist = -500)
    translate([2, 0, 0])
    circle(r = 1);
    

#### Mesh Refinement

The slices parameter defines the number of intermediate points along the Z axis of the extrusion. Its default increases with the value of twist. Explicitly setting slices may improve the output refinement. Additional the segments parameter adds vertices (points) to the extruded polygon resulting in smoother twisted geometries. Segments need to be a multiple of the polygon's fragments to have an effect (6 or 9.. for a circle($fn=3), 8,12.. for a square() ). 

[](//en.wikibooks.org/wiki/File:Openscad_linext_06.jpg "slices = 100")
    
    
    linear_extrude(height = 10, center = false, convexity = 10, twist = 360, slices = 100)
    translate([2, 0, 0])
    circle(r = 1);
    

The [special variables](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features "OpenSCAD User Manual/Other Language Features") $fn, $fs and $fa can also be used to improve the output. If slices is not defined, its value is taken from the defined $fn value. 

[](//en.wikibooks.org/wiki/File:Openscad_linext_07.jpg "$fn = 100")
    
    
    linear_extrude(height = 10, center = false, convexity = 10, twist = 360, $fn = 100)
    translate([2, 0, 0])
    circle(r = 1);
    

#### Scale

Scales the 2D shape by this value over the height of the extrusion. Scale can be a scalar or a vector: 
    
    
     linear_extrude(height = 10, center = true, convexity = 10, scale=3)
     translate([2, 0, 0])
     circle(r = 1);
    

[](//en.wikibooks.org/wiki/File:Openscad_linext_09.png "OpenScad linear_extrude scale example")
    
    
     linear_extrude(height = 10, center = true, convexity = 10, scale=[1,5], $fn=100)
     translate([2, 0, 0])
     circle(r = 1);
    

[](//en.wikibooks.org/wiki/File:OpenScad_linear_extrude_scale_example2.png "OpenScad linear_extrude scale example2")

Note that if scale is a vector, the resulting side walls may be nonplanar. Use `twist=0` and the `slices` parameter to avoid [asymmetry](https://github.com/openscad/openscad/issues/1341). 
    
    
     linear_extrude(height=10, scale=[1,0.1], slices=20, twist=0)
     polygon(points=[[0,0],[20,10],[20,-10]]);
    

### Using with imported SVG

A common usage of linear_extrude() is to import a 2D svg 
    
    
     linear_extrude(height = 10, center = true)
     import("knight.svg");
    

### rotate_extrude

Rotational extrusion spins a 2D shape around the Z-axis to form a solid which has rotational symmetry. One way to think of this operation is to imagine a Potter's wheel placed on the X-Y plane with its axis of rotation pointing up towards +Z. Then place the to-be-made object on this virtual Potter's wheel (possibly extending down below the X-Y plane towards -Z). The to-be-made object is the cross-section of the object on the X-Y plane (keeping only the right half, X >= 0). That is the 2D shape that will be fed to rotate_extrude() as the child in order to generate this solid. Note that the object started on the X-Y plane but is tilted up (rotated +90 degrees about the X-axis) to extrude. 

Since a 2D shape is rendered by OpenSCAD on the X-Y plane, an alternative way to think of this operation is as follows: spins a 2D shape around the Y-axis to form a solid. The resultant solid is placed so that its axis of rotation lies along the Z-axis. 

Just like the linear_extrude, the extrusion is always performed on the projection of the 2D polygon to the XY plane. Transformations like rotate, translate, etc. applied to the 2D polygon before extrusion modify the projection of the 2D polygon to the XY plane and therefore also modify the appearance of the final 3D object. 

  * A translation in Z of the 2D polygon has no effect on the result (as also the projection is not affected).
  * A translation in X increases the diameter of the final object.
  * A translation in Y results in a shift of the final object in Z direction.
  * A rotation about the X or Y axis distorts the cross section of the final object, as also the projection to the XY plane is distorted.

Don't get confused, as OpenSCAD displays 2D polygons with a certain height in the Z direction, so the 2D object (with its height) appears to have a bigger projection to the XY plane. But for the projection to the XY plane and also for the later extrusion only the base polygon without height is used. 

You cannot use rotate_extrude to produce a helix or screw thread. Doing this properly can be difficult, so it's best to find a thread library to make them for you. 

The 2D shape **must** lie completely on either the right (recommended) or the left side of the Y-axis. More precisely speaking, **every** vertex of the shape must have either x >= 0 or x <= 0. If the shape spans the X axis a warning appears in the console windows and the rotate_extrude() is ignored. If the 2D shape touches the Y axis, i.e. at x=0, it **must** be a line that touches, not a point, as a point results in a zero thickness 3D object, which is invalid and results in a CGAL error. For OpenSCAD versions prior to 2016.xxxx, if the shape is in the negative axis the resulting faces are oriented inside-out, which may cause undesired effects. 

#### Usage
    
    
    rotate_extrude(angle = 360, start=0, convexity = 2) {...}
    

[](//en.wikibooks.org/wiki/File:Right-hand_grip_rule.svg)Right-hand grip rule

In 2021.01 and previous, you must use parameter names due to a backward compatibility issue. 

    **angle** [Note: Requires version 2019.05] : Defaults to 360. Specifies the number of degrees to sweep, starting at the positive X axis. The direction of the sweep follows the [ Right Hand Rule](https://en.wikipedia.org/wiki/right-hand_rule "wikipedia:right-hand rule"), hence a negative angle sweeps clockwise.
    **start** [Note: Requires version Development snapshot] : Defaults to 0 if **angle** is specified, and 180 if not. Specifies the starting angle of the extrusion, counter-clockwise from the positive X axis.
    **convexity** : If parts of the model appear to be transparent, it may be because the preview needs a hint about the shape and you need to set the [convexity parameter](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/FAQ#Why_are_some_parts_\(e.g._holes\)_of_the_model_not_rendered_correctly? "OpenSCAD User Manual/FAQ"). 10 is a good value to try.

The [standard circular-resolution variables](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features#Circle_resolution:_$fa,_$fs,_and_$fn "OpenSCAD User Manual/Other Language Features") control the number of fragments used in the extrusion: 

    **$fa** : minimum angle (in degrees) of each fragment.
    **$fs** : minimum circumferential length of each fragment.
    **$fn** : **fixed** number of fragments in 360 degrees. Values of 3 or more override $fa and $fs.

#### Examples

A simple torus can be constructed using a rotational extrude. 
    
    
    rotate_extrude(convexity = 10)
        translate([2, 0, 0])
            circle(r = 1);
    

[](//en.wikibooks.org/wiki/File:Rotate_extrude_wiki_2D.jpg)

→[](//en.wikibooks.org/wiki/File:Openscad_rotext_01.jpg)

#### Mesh Refinement

Increasing the number of fragments composing the 2D shape improves the quality of the mesh, but takes longer to render. 
    
    
    rotate_extrude(convexity = 10)
        translate([2, 0, 0])
            circle(r = 1, $fn = 100);
    

[](//en.wikibooks.org/wiki/File:Rotate_extrude_wiki_2D_C.jpg)

→[](//en.wikibooks.org/wiki/File:Openscad_rotext_02.jpg)

  
The number of fragments used by the extrusion can also be increased. 
    
    
    rotate_extrude(convexity = 10, $fn = 100)
        translate([2, 0, 0])
            circle(r = 1, $fn = 100);
    

[](//en.wikibooks.org/wiki/File:Rotate_extrude_wiki_2D_C.jpg)

→[](//en.wikibooks.org/wiki/File:Openscad_rotext_03.jpg)

  

#### Extruding a Polygon

Extrusion can also be performed on polygons with points chosen by the user. 

Here is a simple polygon and its 200 step rotational extrusion. (Note it has been rotated 90 degrees to show how the rotation appears; the `rotate_extrude()` needs it flat). 
    
    
    rotate([90,0,0])        polygon( points=[[0,0],[2,1],[1,2],[1,3],[3,4],[0,5]] );
    
    
    
    rotate_extrude($fn=200) polygon( points=[[0,0],[2,1],[1,2],[1,3],[3,4],[0,5]] );
    

[](//en.wikibooks.org/wiki/File:Rotate_extrude_wiki_2D_B.jpg)

→[](//en.wikibooks.org/wiki/File:Openscad_polygon_extrusion_1.png)→[](//en.wikibooks.org/wiki/File:Openscad_polygon_extrusion_2.png)

For more information on polygons, please see: [2D Primitives: Polygon](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/2D_Primitives#polygon "OpenSCAD User Manual/2D Primitives"). 

#### Combining Extrusions

Using the angle parameter [Note: Requires version 2019.05], a hook can be modeled. 
    
    
    eps = 0.01;
    translate([eps, 60, 0])
        rotate_extrude(angle=270, convexity=10)
            translate([40, 0]) circle(10);
    rotate_extrude(angle=90, convexity=10)
        translate([20, 0]) circle(10);
    translate([20, eps, 0])
        rotate([90, 0, 0]) cylinder(r=10, h=80+eps);
    

[](//en.wikibooks.org/wiki/File:Hook.png)

#### Orientation

If you're making a round 360 degree extrusion, it doesn't matter where it starts. If, on the other hand, you're using $fn to make an extrusion with some specific number of sides, it can matter. With an odd number of sides, there will be a vertex on either the left or the right, and a side opposite it. 

With **angle** not specified, the extrusion starts along the negative X axis, to the left of the origin. With an odd number of sides, there is a vertex on the left and a side on the right. (Note that this is inconsistent with the behavior for **angle** less than 360, and with the behavior for **circle** and other round primitives.) 

With **angle** specified, and not equal to 360, the extrusion starts along the positive X axis, to the right of the origin. 

For 2021.01 and earlier, if **angle** is equal to 360, the extrusion starts along the negative X axis, as for **angle** not being specified. 

For the development snapshot, if **angle** is 360, the extrusion starts along the positive X axis, as for other cases where **angle** is specified. Explicitly specifying **angle** =360 thus yields results consistent with other round primitives. 

A future release may change this behavior so that when **angle** is not specified the extrusion starts along the positive X axis, making all of these cases consistent. 

**start** directly controls the start point. [Note: Requires version Development snapshot] 

# Chapter 4 -- Transform

OpenSCAD User Manual/The OpenSCAD Language

| **The text in its current form is incomplete.**  
---|---  
  
### Basic concept

Transformations affect their child nodes and as the name implies transform them in various ways such as moving, rotating or scaling the child. Transformations are written before the object they affect e.g. 
    
    
    translate([10,20,30])
        cube(10);
    

Notice that there is no semicolon following transformation command. Transformations can be applied to a group of child nodes by using '{' and '}' to enclose the subtree e.g. 
    
    
    translate([0,0,-5])
    {
        cube(10);
        cylinder(r=5,h=10);
    }
    

Cascading transformations are used to apply a variety of transforms to a final child. Cascading is achieved by nesting statements e.g. 
    
    
    rotate([45,45,45])
        translate([10,20,30])
            cube(10);
    

[](//en.wikibooks.org/wiki/File:Openscad_combined_transform.png)When combing transforms, order is important

Combining transformations is a sequential process, going from right to left. Consider the following two transformations: 
    
    
    color("red")   translate([0,10,0])  rotate([45,0,0])     cube(5);
    color("green") rotate([45,0,0])     translate([0,10,0])  cube(5);
    

While these contain the same operations, the first rotates a cube around the origin and then moves it by the offset specified for the translate, before finally coloring it red. By contrast, the second sequence first moves a cube, and then rotates it around the origin, before coloring it green. In this case the rotation causes the cube to move along an arc centered at the origin. The radius of this arc is the distance from the origin, which was set by the preceding translation. The different ordering of the rotate and translate transformations causes the cubes to end up in different places. 

### Advanced concept

As OpenSCAD uses different libraries to implement capabilities this can introduce some inconsistencies to the F5 preview behaviour of transformations. Traditional transforms (translate, rotate, scale, mirror & multimatrix) are performed using OpenGL in preview, while other more advanced transforms, such as resize, perform a CGAL operation, behaving like a CSG operation affecting the underlying object, not just transforming it. In particular this can affect the display of modifier characters, specifically "#" and "%", where the highlight may not display intuitively, such as highlighting the pre-resized object, but highlighting the post-scaled object. 

### scale

Scales its child elements using the specified vector. Note that unlike the resize transformation below, this is multiplicative, so the current size is multiplied by the factor provided in the vector. The argument name is optional. 
    
    
    Usage Example:
    scale(v = [x, y, z]) { ... }
    
    
    
    cube(10);
    translate([15,0,0]) scale([0.5,1,2]) cube(10);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_scale\(\)_example.JPG "Image showing result of scale\(\) transformation in OpenSCAD")

### resize

Modifies the size of the child object to match the given x,y, and z sizes. 

resize() is a CGAL operation, and like others such as render() operates with full geometry, so even in preview this takes time to process. 

  
Usage Example:
    
    
    // resize the sphere to extend 30 in x, 60 in y, and 10 in the z directions.
    resize(newsize=[30,60,10]) sphere(r=10);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Resize_example_elipse.JPG "OpenSCAD Resize example ellipse")

If x,y, or z is 0 then that dimension is left as-is. 
    
    
    // resize the 1x1x1 cube to 2x2x1
    resize([2,2,0]) cube();
    

If the 'auto' parameter is set to true, it auto-scales any 0-dimensions to match. For example. 
    
    
    // resize the 1x2x0.5 cube to 7x14x3.5
    resize([7,0,0], auto=true) cube([1,2,0.5]);
    

The 'auto' parameter can also be used if you only wish to auto-scale a single dimension, and leave the other as-is. 
    
    
    // resize to 10x8x1. Note that the z dimension is left alone.
    resize([10,0,0], auto=[true,true,false]) cube([5,4,1]);
    

### rotate

Rotates its child 'a' degrees about the axis of the coordinate system or around an arbitrary axis. The argument names are optional if the arguments are given in the same order as specified. 
    
    
    //Usage:
    rotate(a = deg_a, v = [x, y, z]) { ... }  
    // or
    rotate(deg_a, [x, y, z]) { ... }
    rotate(a = [deg_x, deg_y, deg_z]) { ... }
    rotate([deg_x, deg_y, deg_z]) { ... }
    

The 'a' argument (deg_a) can be an array, as expressed in the later usage above; when deg_a is an array, the 'v' argument is ignored. Where 'a' specifies _multiple axes_ then the rotation is applied in the following order: x then y then z. That means the code: 
    
    
    rotate(a=[ax,ay,az]) {...}
    

is equivalent to: 
    
    
    rotate(a=[0,0,az]) rotate(a=[0,ay,0]) rotate(a=[ax,0,0]) {...}
    

For example, to flip an object upside-down, you can rotate your object 180 degrees around the 'y' axis. 
    
    
    rotate(a=[0,180,0]) { ... }
    

This is frequently simplified to 
    
    
    rotate([0,180,0]) { ... }
    

The optional argument 'v' is a vector that determines an arbitrary axis about which the object is rotated. 

When specifying a single axis the 'v' argument allows you to specify which axis is the basis for rotation. For example, the equivalent to the above, to rotate just around y 
    
    
    rotate(a=180, v=[0,1,0]) { ... }
    

When specifying a single axis, 'v' is a [vector](https://en.wikipedia.org/wiki/Euler_vector "wikipedia:Euler vector") defining an arbitrary axis for rotation; this is different from the _multiple axis_ above. For example, rotate your object 45 degrees around the axis defined by the vector [1,1,0], 
    
    
    rotate(a=45, v=[1,1,0]) { ... }
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_rotate\(\)_example.JPG "image of result of rotate\(\) transformation in OpenSCAD")

Rotate with a _single scalar argument_ rotates around the Z axis. This is useful in 2D contexts where that is the only axis for rotation. For example: 
    
    
    rotate(45) square(10);
    

[](//en.wikibooks.org/wiki/File:Example_2D_Rotate.JPG "Result of OpenSCAD rotate\(45\) as 2D render")

##### Rotation rule help

[](//en.wikibooks.org/wiki/File:Right-hand_grip_rule.svg)Right-hand grip rule

  
For the case of: 
    
    
    rotate([a, b, c]) { ... };
    

"a" is a rotation about the X axis, from the +Y axis, toward the +Z axis.   
"b" is a rotation about the Y axis, from the +Z axis, toward the +X axis.   
"c" is a rotation about the Z axis, from the +X axis, toward the +Y axis. 

These are all cases of the [ Right Hand Rule](https://en.wikipedia.org/wiki/right-hand_rule "wikipedia:right-hand rule"). Point your right thumb along the positive axis, your fingers show the direction of rotation. 

  

Thus if "a" is fixed to zero, and "b" and "c" are manipulated appropriately, this is the _spherical coordinate system_.   
So, to construct a cylinder from the origin to some other point (x,y,z): 
    
    
    x= 10; y = 10; z = 10; // point coordinates of end of cylinder
     
    length = norm([x,y,z]);  // radial distance
    b = acos(z/length); // inclination angle
    c = atan2(y,x);     // azimuthal angle
    
    rotate([0, b, c]) 
        cylinder(h=length, r=0.5);
    %cube([x,y,z]); // corner of cube should coincide with end of cylinder
    

[](//en.wikibooks.org/wiki/File:Example_xyz_rotation_in_OpenSCAD.JPG "Example of OpenSCAD Rotate\(\) used as a spherical coordinate system.")

### translate

Translates (moves) its child elements along the specified vector. The argument name is optional. 
    
    
    Example:
    translate(v = [x, y, z]) { ... }
    
    
    
    cube(2,center = true); 
    translate([5,0,0]) 
       sphere(1,center = true);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_translate\(\)_example.JPG "image of result of the translate\(\) transformation in OpenSCAD")

### mirror

Transforms the child element to a mirror of the original, as if it were the mirror image seen through a plane intersecting the origin. The argument to mirror() is the normal vector of the origin-intersecting mirror plane used, meaning the vector coming perpendicularly out of the plane. Each coordinate of the original object is altered such that it becomes equidistant on the other side of this plane from the closest point on the plane. For example, `mirror([1,0,0])`, corresponding to a normal vector pointing in the x-axis direction, produces an object such that all positive x coordinates become negative x coordinates, and all negative x coordinates become positive x coordinates. 

#### Function signature:
    
    
    mirror(v= [x, y, z] ) { ... }
    

#### Examples

The original is on the right side. Note that mirror doesn't make a copy. Like rotate and scale, it changes the object. 

  * [](//en.wikibooks.org/wiki/File:Mirror-x.png "hand\(\); // original mirror\(\[1,0,0\]\) hand\(\);")

`hand(); // original`  
`mirror([1,0,0]) hand();`

  * [](//en.wikibooks.org/wiki/File:Mirror-x-y.png "hand\(\); // original mirror\(\[1,1,0\]\) hand\(\);")

`hand(); // original`  
`mirror([1,1,0]) hand();`

  * [](//en.wikibooks.org/wiki/File:Mirror-x-y-z.png "hand\(\); // original mirror\(\[1,1,1\]\) hand\(\);")

`hand(); // original`  
`mirror([1,1,1]) hand();`

    
    
     // original
     rotate([0,0,-30]){
       cube([23,12,10]);
       translate([0.5, 4.4, 9.9]){
         color("red", 1.0){
           linear_extrude(height=2){
             text("OpenSCAD", size= 3);
           }
         }
       }
     }
     // mirrored
     mirror([1,0,0]){
       rotate([0,0,-30]){
         cube([23,12,10]);
         translate([0.5, 4.4, 9.9]){
           color("red", 1.0){
             linear_extrude(height=2){
               text("OpenSCAD", size= 3);
             }
           }
         }
       }
     }
    

[](//en.wikibooks.org/wiki/File:Example_1a.jpg)

### multmatrix

Multiplies the geometry of all child elements with the given [affine transformation](https://en.wikipedia.org/wiki/Affine_transformation "w:Affine transformation") matrix, where the matrix is 4×3 - a vector of 3 row vectors with 4 elements each, or a 4×4 matrix with the 4th row always forced to [0,0,0,1]. 

Usage: multmatrix(m = [...]) { ... } 

This is a breakdown of what you can do with the independent elements in the matrix (for the first three rows):  

Scale X| Shear X along Y| Shear X along Z| Translate X  
---|---|---|---  
Shear Y along X| Scale Y| Shear Y along Z| Translate Y  
Shear Z along X| Shear Z along Y| Scale Z| Translate Z  
  
The fourth row is forced to [0,0,0,1] and can be omitted unless you are combining matrices before passing to multmatrix, as it is not processed in OpenSCAD. Each matrix operates on the points of the given geometry as if each vertex is a 4 element vector consisting of a 3D vector with an implicit 1 as its 4th element, such as v=[x, y, z, 1]. The role of the implicit fourth row of m is to preserve the implicit 1 in the 4th element of the vectors, permitting the translations to work. The operation of multmatrix therefore performs m*v for each vertex v. Any elements (other than the 4th row) not specified in m are treated as zeros. 

This example rotates by 45 degrees in the XY plane and translates by [10,20,30], i.e. the same as `translate([10,20,30]) rotate([0,0,45])` would do. 
    
    
    angle=45;
    multmatrix(m = [ [cos(angle), -sin(angle), 0, 10],
                     [sin(angle),  cos(angle), 0, 20],
                     [         0,           0, 1, 30],
                     [         0,           0, 0,  1]
                  ]) union() {
       cylinder(r=10.0,h=10,center=false);
       cube(size=[10,10,10],center=false);
    }
    

The following example demonstrates combining affine transformation matrices by matrix multiplication, producing in the final version a transformation equivalent to rotate([0, -35, 0]) translate([40, 0, 0]) Obj();. Note that the signs on the sin function appear to be in a different order than the above example, because the positive one must be ordered as x into y, y into z, z into x for the rotation angles to correspond to rotation about the other axis in a right-handed coordinate system. 
    
    
    module Obj() {
       cylinder(r=10.0,h=10,center=false);
       cube(size=[10,10,10],center=false);
    }
    
    // This itterates into the future 6 times and demonstrates how multimatrix is moving the object around the center point
    for(time = [0 : 15 : 90]){
        y_ang=-time;
        mrot_y = [ [ cos(y_ang), 0,  sin(y_ang), 0],
                   [         0,  1,           0, 0],
                   [-sin(y_ang), 0,  cos(y_ang), 0],
                   [         0,  0,           0, 1]
                 ];
        mtrans_x = [ [1, 0, 0, 40],
                     [0, 1, 0,  0],
                     [0, 0, 1,  0],
                     [0, 0, 0,  1]
                   ];
    
        echo(mrot_y*mtrans_x);
        
        // This is the object at [0,0,0]
        Obj();
        
        // This is the starting object at the [40,0,0] coordinate
        multmatrix(mtrans_x) Obj();
        
        // This is the one rotating and appears 6 times
        multmatrix(mrot_y * mtrans_x) Obj();
    };
    

This example skews a model, which is not possible with the other transformations. 
    
    
    M = [ [ 1  , 0  , 0  , 0   ],
          [ 0  , 1  , 0.7, 0   ],  // The "0.7" is the skew value; pushed along the y axis as z changes.
          [ 0  , 0  , 1  , 0   ],
          [ 0  , 0  , 0  , 1   ] ] ;
    multmatrix(M) {  union() {
        cylinder(r=10.0,h=10,center=false);
        cube(size=[10,10,10],center=false); 
    } }
    

This example shows how a vector is transformed with a multmatrix vector, like this all points in a point array (polygon) can be transformed sequentially. Vector (v) is transformed with a rotation matrix (m), resulting in a new vector (vtrans) which is now rotated and is moving the cube along a circular path radius=v around the z axis without rotating the cube. 
    
    
    angle=45;
     m=[
            [cos(angle), -sin(angle), 0, 0],
            [sin(angle),  cos(angle), 0, 0],
            [         0,           0, 1, 0]
       ];
                  
    v=[10,0,0];
    vm=concat(v,[1]); // need to add [1]
    vtrans=m*vm;
    echo(vtrans);
    translate(vtrans)cube();
    

#### More?

Learn more about it here: 

  * [Affine Transformations](https://en.wikipedia.org/wiki/Transformation_matrix#Affine_transformations) on wikipedia
  * <http://www.senocular.com/flash/tutorials/transformmatrix/>

### color

Displays the child elements using the specified RGB color + alpha value. This is only used for the F5 preview as CGAL and STL (F6) do not currently support color. The alpha value defaults to 1.0 (opaque) if not specified. 

#### Function signature:
    
    
    color( c = [r, g, b, a] ) { ... }
    color( c = [r, g, b], alpha = 1.0 ) { ... }
    color( "#hexvalue" ) { ... }
    color( "colorname", 1.0 ) { ... }
    

Note that all four values for red, green, blue, and alpha (RGBA) are expected to be written as floating point values in the range **[0.0:1.0]**. 

Graphics industry common practice is to specify RGBA values as integers in the range [0:255]. To convert values from 0 to 256 to the range needed for the color module they can be individually scaled, or the color vector may be scaled thus: `color([0,125,255]/255) { ... } `

[](//en.wikibooks.org/wiki/File:Glasbutton_Tipp.svg) Warning: Transparent shapes should be drawn into the scene after opaque ones to be sure that the latter are visible _through_ transparent shapes that are "in front" of them. If drawn after a solid object behind a transparent one might not be visible. Issue [#1390](https://github.com/openscad/openscad/issues/1390) is about this issue. 

#### Using Named Colors

[Note: Requires version 2011.12] Colors can be specified by name in a case **in** sensitive string. For example `color("red") sphere(5);` will color the sphere red. Alpha may be given as a second parameter: `color("Blue",0.5) cube(5);` or by name `color("green",alpha=0.5) cube(5);`. The color values on the list all have their alpha value set to 1.0, thus fully opaque. 

The available color names are taken from the World Wide Web Consortium's [SVG color list](https://www.w3.org/TR/css-color-3/#svg-color). OpenSCAD adds an additional named color, "transparent", with this RGBA value, [0,0,0,0], making it a 100% transparent black. 

**CSS Color Names Table**  
(note that both spellings of grey or gray are accepted, so e.g. slategrey and slategray both work)  
  
---  
| **Purples**  
---  
Lavender   
Thistle   
Plum   
Violet   
Orchid   
Fuchsia   
Magenta   
MediumOrchid   
MediumPurple   
BlueViolet   
DarkViolet   
DarkOrchid   
DarkMagenta   
Purple   
Indigo   
DarkSlateBlue   
SlateBlue   
MediumSlateBlue   
**Reds**  
IndianRed   
LightCoral   
Salmon   
DarkSalmon   
LightSalmon   
Red   
Crimson   
FireBrick   
DarkRed   
| **Blues**  
---  
Aqua   
Cyan   
LightCyan   
PaleTurquoise   
Aquamarine   
Turquoise   
MediumTurquoise   
DarkTurquoise   
CadetBlue   
SteelBlue   
LightSteelBlue   
PowderBlue   
LightBlue   
SkyBlue   
LightSkyBlue   
DeepSkyBlue   
DodgerBlue   
CornflowerBlue   
RoyalBlue   
Blue   
MediumBlue   
DarkBlue   
Navy   
MidnightBlue   
**Pinks**  
Pink   
LightPink   
HotPink   
DeepPink   
MediumVioletRed   
PaleVioletRed   
| **Greens**  
---  
GreenYellow   
Chartreuse   
LawnGreen   
Lime   
LimeGreen   
PaleGreen   
LightGreen   
MediumSpringGreen   
SpringGreen   
MediumSeaGreen   
SeaGreen   
ForestGreen   
Green   
DarkGreen   
YellowGreen   
OliveDrab   
Olive   
DarkOliveGreen   
MediumAquamarine   
DarkSeaGreen   
LightSeaGreen   
DarkCyan   
Teal   
**Oranges**  
LightSalmon   
Coral   
Tomato   
OrangeRed   
DarkOrange   
Orange   
| **Yellows**  
---  
Gold   
Yellow   
LightYellow   
LemonChiffon   
LightGoldenrodYellow   
PapayaWhip   
Moccasin   
PeachPuff   
PaleGoldenrod   
Khaki   
DarkKhaki   
**Browns**  
Cornsilk   
BlanchedAlmond   
Bisque   
NavajoWhite   
Wheat   
BurlyWood   
Tan   
RosyBrown   
SandyBrown   
Goldenrod   
DarkGoldenrod   
Peru   
Chocolate   
SaddleBrown   
Sienna   
Brown   
Maroon   
| **Whites**  
---  
White   
Snow   
Honeydew   
MintCream   
Azure   
AliceBlue   
GhostWhite   
WhiteSmoke   
Seashell   
Beige   
OldLace   
FloralWhite   
Ivory   
AntiqueWhite   
Linen   
LavenderBlush   
MistyRose   
**Grays**  
Gainsboro   
LightGrey   
Silver   
DarkGray   
Gray   
DimGray   
LightSlateGray   
SlateGray   
DarkSlateGray   
Black   
  
[Table based on "Web Colors" from Wikipedia](https://en.wikipedia.org/wiki/Web_colors)

#### Using Hexcode Colors

[Note: Requires version 2019.05] Hex values are given as a string of hexadecimal digits, in either RGB or RGBA format, meaning either as three or four values, and each value may be given as one or two hexadecimal digits: 

    `#rgb`
    `#rgba`
    `#rrggbb`
    `#rrggbbaa`

If the alpha value is included in the hex value and also as separate parameter, the separate parameter takes precedence. 

#### Example

[](//en.wikibooks.org/wiki/File:Wavy_multicolor_object.jpg)A 3-D multicolor sine wave

Here's a code fragment that draws a wavy multicolor object 
    
    
      for(i=[0:36]) {
        for(j=[0:36]) {
          color( [0.5+sin(10*i)/2, 0.5+sin(10*j)/2, 0.5+sin(10*(i+j))/2] )
          translate( [i, j, 0] )
          cube( size = [1, 1, 11+10*cos(10*i)*sin(10*j)] );
        }
      }
    

Being that -1<=sin(_x_)<=1 then 0<=(1/2 + sin(_x_)/2)<=1 , allowing for the RGB components assigned to color to remain within the [0,1] interval. 

#### Example 2

In cases where you want to optionally set a color based on a parameter you can use the following trick: 
    
    
     module myModule(withColors=false) {
        c=withColors?"red":undef;
        color(c) circle(r=10);
     }
    

Setting the colorname to undef keeps the default colors. 

### offset

[Note: Requires version 2015.03] 
    
    
    default with no argument at all is (r = 1, chamfer = false)
    

Offset generates a new 2d interior or exterior outline from an existing outline. There are two modes of operation: radial and delta. 

  * The radial method creates a new outline as if a circle of some radius is rotated around the exterior (r > 0) or interior (r < 0) of the original outline.
  * The delta method creates a new outline with sides having a fixed distance outward (delta > 0) or inward (delta < 0) from the original outline.

The construction methods produce an outline that is either inside or outside of the original outline. For outlines using delta, when the outline goes around a corner, it can be given an optional chamfer. 

Offset is useful for making thin walls by subtracting a negative-offset construction from the original, or the original from a positive offset construction. 

Offset can be used to simulate some common solid modeling operations: 

  * Fillet: `offset(r=-3) offset(delta=+3)` rounds all inside (concave) corners, and leaves flat walls unchanged. However, holes less than 2*r in diameter vanish.
  * Round: `offset(r=+3) offset(delta=-3)` rounds all outside (convex) corners, and leaves flat walls unchanged. However, walls less than 2*r thick vanish.

#### Parameters

The first parameter may be passed without a name, in which case it is treated as the **r** parameter below. All other parameters must be named if used. 

**r** or **delta**

    Number. Amount to offset the polygon. When negative, the polygon is offset inward. 

  * r (default parameter if not named) specifies the radius of the circle that is rotated about the outline, either inside or outside. This mode produces rounded corners. The name may be omitted; that is, `offset(c)` is equivalent to `offset(r=c)`.
  * delta specifies the distance of the new outline from the original outline, and therefore reproduces angled corners. No inward perimeter is generated in places where the perimeter would cross itself.

chamfer
    Boolean. (default _false_) When using the delta parameter, this flag defines if edges should be chamfered (cut off with a straight line) or not (extended to their intersection). This parameter has no effect on radial offsets.

**$fa** , **$fs** , and **$fn**

    The [circle resolution](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features#circleres "OpenSCAD User Manual/Other Language Features") special variables may be used to control the smoothness or facet size of curves generated by radial offsets. They have no effect on delta offsets.

[](//en.wikibooks.org/wiki/File:OpenSCAD_offset_join-type_out.svg)

Positive r/delta value

[](//en.wikibooks.org/wiki/File:OpenSCAD_offset_join-type_in.svg)

Negative r/delta value

Result for different parameters. The black polygon is the input for the offset() operation.

#### Examples

[](//en.wikibooks.org/wiki/File:OpenSCAD_offset_example.png)Example 1: Result.
    
    
    // Example 1
     
    linear_extrude(height = 60, twist = 90, slices = 60) {
       difference() {
         offset(r = 10) {
          square(20, center = true);
         }
         offset(r = 8) {
           square(20, center = true);
         }
       }
     }
    
    
    
    // Example 2
     
    module fillet(r) {
       offset(r = -r) {
         offset(delta = r) {
           children();
         }
       }
    }
    

  

### fill

[Note: Requires version Development snapshot] 

Fill removes holes from polygons without changing the outline. For convex polygons the result is identical to hull(). 

**Examples**

[](//en.wikibooks.org/wiki/File:OpenSCAD_fill_example.png)Example 1: Result.
    
    
    // Example 1
     
    t = "OpenSCAD";
    
    linear_extrude(15) {
    	text(t, 50);
    }
    color("darkslategray") {
    	linear_extrude(2) {
    		offset(4) {
    			fill() {
    				text(t, 50);
    			}
    		}
    	}
    }
    

### minkowski

[](//en.wikibooks.org/wiki/File:Openscad_minkowski_example_1a.png)A box and a cylinder [](//en.wikibooks.org/wiki/File:Openscad_minkowski_example_2a.png)Minkowski sum of the box and cylinder

Displays the [minkowski sum](https://doc.cgal.org/latest/Minkowski_sum_3/index.html) of child nodes. 

Usage example: 

Say you have a flat box, and you want a rounded edge. There are multiple ways to do this (for example, see hull below), but minkowski is elegant. Take your box, and a cylinder: 
    
    
     $fn=50;
     cube([10,10,1]);
     cylinder(r=2,h=1);
    

Then, do a minkowski sum of them (note that the outer dimensions of the box are now 10+2+2 = 14 units by 14 units by 2 units high as the heights of the objects are summed): 
    
    
    $fn=50;
    minkowski()
    {
      cube([10,10,1]);
      cylinder(r=2,h=1);
    }
    

NB: The _**origin**_ of the second object is used for the addition. The following minkowski sums are different: the first expands the original cube by +1 in -x, +x, -y, +y from cylinder, expand 0.5 units in both -z, +z from cylinder. The second expands it by +1 in -x, +x, -y, +y and +z from cylinder, but expand 0 in the -z from cylinder. 
    
    
    minkowski() {
    	cube([10, 10, 1]);
    	cylinder(1, center=true);
    }
    
    
    
    minkowski() {
    	cube([10, 10, 1]);
    	cylinder(1);
    }
    

**Warning:** for high values of $fn the minkowski sum may end up consuming lots of CPU and memory, since it has to combine every child node of each element with all the nodes of each other element. So if for example $fn=100 and you combine two cylinders, then it does not just perform 200 operations as with two independent cylinders, but 100*100 = 10000 operations. 

**Warning:** if one of the inputs is compound, such as: 
    
    
        {
             translate([0, 0, collar])
             sphere(ball);
             cylinder(collar, ball, ball);
        }
    

it may be treated as two separate inputs, resulting in an output which is too large, and has features between surfaces that should be unaltered with respect to one another. If so, use [union()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/CSG_Modelling#union "OpenSCAD User Manual/CSG Modelling"). 

### hull

[](//en.wikibooks.org/wiki/File:Openscad_hull_example_1a.png)Two cylinders [](//en.wikibooks.org/wiki/File:Openscad_hull_example_2a.png)Convex hull of two cylinders

Displays the [convex hull](https://en.wikipedia.org/wiki/Convex_hull "wikipedia:Convex hull") of child nodes. 

Usage example: 
    
    
    hull() {
        translate([15,10,0]) circle(10);
        circle(10);
    }
    

The Hull of 2D objects uses their projections (shadows) on the xy plane, and produces a result on the xy plane. Their Z-height is not used in the operation. 

Referring to the illustration of a convex hull of two cylinders, it is computationally more efficient to use `hull()` on two 2D circles and [linear_extrude](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/2D_to_3D_Extrusion#Linear_Extrude "OpenSCAD User Manual/2D to 3D Extrusion") the resulting 2D shape into a 3D shape, rather than using `hull()` on two cylinders, even though the resulting object appears identical. Complex geometries involving `hull()` can be rendered faster by starting out in 2D, if possible. 

# Chapter 5 -- Boolean combination

OpenSCAD User Manual/The OpenSCAD Language

| **The text in its current form is incomplete.**  
---|---  
  
### boolean overview

##### 2D examples

  * [](//en.wikibooks.org/wiki/File:OpenSCAD_Boolean_Union_2D.jpg "union \( or \) circle + square")

union ( or )   
circle + square 

  * [](//en.wikibooks.org/wiki/File:OpenSCAD_Boolean_Difference_2D.jpg "difference \( and not \) square - circle")

difference ( and not )   
square - circle

  * [](//en.wikibooks.org/wiki/File:OpenSCAD_Boolean_Difference_1_2D.jpg "difference \( and not \) circle - square")

difference ( and not )   
circle - square

  * [](//en.wikibooks.org/wiki/File:OpenSCAD_Boolean_Intersection_2D.jpg "intersection \( and \) circle - \(circle - square\)")

intersection ( and )   
circle - (circle - square)

    
    
     union()       {square(10);circle(10);} // square or  circle
     difference()  {square(10);circle(10);} // square and not circle
     difference()  {circle(10);square(10);} // circle and not square
     intersection(){square(10);circle(10);} // square and circle
    

##### 3D examples

  * [](//en.wikibooks.org/wiki/File:OpenScad_Boolean_Union.jpg "union \( or \) sphere + cube")

union ( or )   
sphere + cube 

  * [](//en.wikibooks.org/wiki/File:Boolean_Difference_1a.jpg "difference \( and not \) cube - sphere")

difference ( and not )   
cube - sphere

  * [](//en.wikibooks.org/wiki/File:OpenScad_Boolean_Difference_2.jpg "difference \( and not \) sphere - cube")

difference ( and not )   
sphere - cube

  * [](//en.wikibooks.org/wiki/File:OpenScad_Boolean_Intersection.jpg "intersection \( and \) sphere - \(sphere - cube\)")

intersection ( and )   
sphere - (sphere - cube)

    
    
     union()       {cube(12, center=true); sphere(8);} // cube or  sphere
     difference()  {cube(12, center=true); sphere(8);} // cube and not sphere
     difference()  {sphere(8); cube(12, center=true);} // sphere and not cube
     intersection(){cube(12, center=true); sphere(8);} // cube and sphere
    

### union

Creates a union of all its child nodes. This is the **sum** of all children (logical **or**).  
May be used with either 2D or 3D objects, but don't mix them. 

[](//en.wikibooks.org/wiki/File:Openscad_union.jpg "Union")
    
    
     //Usage example:
     union() {
     	cylinder (h = 4, r=1, center = true, $fn=100);
     	rotate ([90,0,0]) cylinder (h = 4, r=0.9, center = true, $fn=100);
     }
    

Remark: union is implicit when not used. But it is mandatory, for example, in difference to group first child nodes into one. 

**Note:** It is mandatory for all unions, explicit or implicit, that external faces to be merged not be coincident. Failure to follow this rule results in a design with undefined behavior, and can result in a render which is not manifold (with zero volume portions, or portions inside out), which typically leads to a warning and sometimes removal of a portion of the design from the rendered output. (This can also result in [flickering effects during the preview](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/FAQ#What_are_those_strange_flickering_artifacts_in_the_preview? "OpenSCAD User Manual/FAQ").) This requirement is not a bug, but an intrinsic property of floating point comparisons and the fundamental inability to exactly represent irrational numbers such as those resulting from most rotations. As an example, this is an invalid OpenSCAD program, and will at least lead to a warning on most platforms: 
    
    
     // Invalid!
     size = 10;
     rotation = 17;
     union() {
        rotate([rotation, 0, 0])
           cube(size);
        rotate([rotation, 0, 0])
           translate([0, 0, size])
           cube([2, 3, 4]);
     }
    

The solution is to always use a small value called an epsilon when merging adjacent faces like this to guarantee overlap. Note the 0.01 eps value used in TWO locations, so that the external result is equivalent to what was intended: 
    
    
     // Correct!
     size = 10;
     rotation = 17;
     eps = 0.01;
     union() {
        rotate([rotation, 0, 0])
           cube(size);
        rotate([rotation, 0, 0])
           translate([0, 0, size-eps])
           cube([2, 3, 4+eps]);
     }
    

### difference

Subtracts the 2nd (and all further) child nodes from the first one (logical **and not**).  
May be used with either 2D or 3D objects, but don't mix them. 

[](//en.wikibooks.org/wiki/File:Openscad_difference.jpg "Difference")
    
    
    Usage example:
    difference() {
    	cylinder (h = 4, r=1, center = true, $fn=100);
    	rotate ([90,0,0]) cylinder (h = 4, r=0.9, center = true, $fn=100);
    }
    

**Note:** It is mandatory that surfaces that are to be removed by a difference operation have an overlap, and that the negative piece being removed extends fully outside of the volume it is removing that surface from. Failure to follow this rule can cause [preview artifacts](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/FAQ#What_are_those_strange_flickering_artifacts_in_the_preview? "OpenSCAD User Manual/FAQ") and can result in non-manifold render warnings or the removal of pieces from the render output. See the description above in union for why this is required and an example of how to do this by this using a small epsilon value. 

##### difference with multiple children

Note, in the second instance, the result of adding a union of the 1st and 2nd children. 

[](//en.wikibooks.org/wiki/File:Bollean_Difference_3.jpg)
    
    
    // Usage example for difference of multiple children:
    $fn=90;
    difference(){
                                                cylinder(r=5,h=20,center=true);
        rotate([00,140,-45]) color("LightBlue") cylinder(r=2,h=25,center=true);
        rotate([00,40,-50])                     cylinder(r=2,h=30,center=true);
        translate([0,0,-10])rotate([00,40,-50]) cylinder(r=1.4,h=30,center=true);
    }
       
    // second instance with added union
    translate([10,10,0]){
        difference(){
          union(){        // combine 1st and 2nd children
                                                    cylinder(r=5,h=20,center=true);
            rotate([00,140,-45]) color("LightBlue") cylinder(r=2,h=25,center=true);
          }
          rotate([00,40,-50])                       cylinder(r=2,h=30,center=true);
          translate([0,0,-10])rotate([00,40,-50])   cylinder(r=1.4,h=30,center=true);
        }
    }
    

### intersection

Creates the intersection of all child nodes. This keeps the **overlapping** portion (logical **and**).   
Only the area which is common or shared by **all** children is retained.  
May be used with either 2D or 3D objects, but don't mix them. 

[](//en.wikibooks.org/wiki/File:Openscad_intersection.jpg "Intersection")
    
    
    //Usage example:
    intersection() {
    	cylinder (h = 4, r=1, center = true, $fn=100);
    	rotate ([90,0,0]) cylinder (h = 4, r=0.9, center = true, $fn=100);
    }
    

  

### render

**Warning:** Using render, always calculates the CSG model for this tree (even in OpenCSG preview mode). This can make previewing very slow and OpenSCAD to appear to hang/freeze. 
    
    
    Usage example:
    render(convexity = 1) { ... }
    

convexity  | Integer. The convexity parameter specifies the maximum number of front and back sides a ray intersecting the object might penetrate. This parameter is only needed for correctly displaying the object in OpenCSG preview mode and has no effect on the polyhedron rendering.   
---|---  
  
  
[](//en.wikibooks.org/wiki/File:Openscad_convexity.jpg)

This image shows a 2D shape with a convexity of 4, as the ray indicated in red crosses the 2D shape a maximum of 4 times. The convexity of a 3D shape would be determined in a similar way. Setting it to 10 should work fine for most cases. 

# Chapter 6 -- Other Functions and Operators

OpenSCAD User Manual/The OpenSCAD Language

## Conditional and Iterator Functions

### For loop

* * *

Evaluate each value in a range or vector, or each name in an object, applying it to the following Action. 
    
    
     for(variable = [start : increment : end])
     for(variable = [start : end])
     for(variable = [vector])
     for(variable = object)
    

#### For each value in a [range](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Ranges "OpenSCAD User Manual/General")
    
    
       for (variable = [ start : increment : end ])
       for (variable = [ start : end ])
    

_Note: For range, values are separated by colons rather than commas used in vectors._

The Action is evaluated for each value in the range. 

    

    **start** \- initial value
    **increment** or step - amount to increase the value, _optional, default = 1_
    **end** \- stop when next value would be past end

    **examples** :
    
    
     for (a =[3:5])echo(a);     // 3 4 5
     for (a =[3:0]){echo(a);}   // 0 1 2 3         start > end is invalid, deprecated by 2015.3
     for (a =[3:0.5:5])echo(a); // 3 3.5 4 4.5 5
     for (a =[0:2:5])echo(a);   // 0 2 4           a never equals end 
     for (a =[3:-2:-1])echo(a); // 3 1 -1          negative increment requires 2015.3
                                                   be sure end < start
    

#### For each element of a [vector](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Vectors "OpenSCAD User Manual/General")

The Action is evaluated for each element of the vector. 
    
    
     for (a =[3,4,1,5])echo(a); // 3 4 1 5
     for (a =[0.3,PI,1,99]){echo(a);}    // 0.3 3.14159 1 99
     x1=2; x2=8; x3=5.5;
     for (a =[x1,x2,x3]){echo(a);} // 2 8 5.5 
     for (a =[[1,2],6,"s",[[3,4],[5,6]]])echo(a);  // [1,2] 6 "s" [[3,4],[5,6]] 
    

The vector can be described elsewhere, like 'for each' in other languages. 
    
    
     animals = ["elephants", "snakes", "tigers", "giraffes"];
       for(animal = animals)
         echo(str("I've been to the zoo and saw ", animal));
     // "I've been to the zoo and saw elephants", for each animal
    

#### For each element of an [object](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Objects "OpenSCAD User Manual/General")

[Note: Requires version Development snapshot] 

The Action is evaluated for the name of each element of the object, in an unspecified order. 
    
    
       tm = textmetrics("Hello, World!");
       for (name = tm) echo(name, tm[name]);
    

#### Notes

for() is an Operator. Operators require braces {} if more than one Action is within its scope. Actions end in semicolons, Operators do not. 

for() is not an exception to the rule about variables having only one value within a scope. Each evaluation is given its own scope, allowing any variables to have unique values. No, you still can't do a=a+1; 

Remember this is not an iterative language, the for() does not loop in the programmatic sense, it builds a tree of objects one branch for each item in the range/vector, inside each branch the 'variable' is a specific and separate instantiation or scope. 

Hence: 
    
    
    for (i=[0:3])
       translate([i*10,0,0])
         cube(i+1);
    

Produces: _[See Design/Display-CSG-Tree menu]_
    
    
     group() {
           group() {
                   multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]) {
                           cube(size = [1, 1, 1], center = false);
                   }
                   multmatrix([[1, 0, 0, 10], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]) {
                           cube(size = [2, 2, 2], center = false);
                   }
                   multmatrix([[1, 0, 0, 20], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]) {
                           cube(size = [3, 3, 3], center = false);
                   }
                   multmatrix([[1, 0, 0, 30], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]) {
                           cube(size = [4, 4, 4], center = false);
                   }
           }
    }
    

While the group() is built sequentially, all instances of the for() exist as separate entities, they do not iterate one piece of code sequentially. 

#### Nested for()

While it is reasonable to nest multiple for() statements such as: 
    
    
    for(z=[-180:45:+180])
      for(x=[10:5:50])
        rotate([0,0,z]) translate([x,0,0]) cube(1);
    

instead, all ranges/vectors can be included in the same for() operator. 
    
    
    for ( variable1 = <range or vector> , variable2 = <range or vector> ) <do something using both variables>
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Manual_nested_for.jpg)for() loops nested 3 deep
    
    
     example for() nested 3 deep
     
     color_vec = ["black","red","blue","green","pink","purple"];
     for (x = [-20:10:20] )
     for (y = [0:4] )color(color_vec[y])
     for (z = [0,4,10] )
         {translate([x,y*5-10,z])cube();}
     
     **shorthand** nesting for same result
     
     color_vec = ["black","red","blue","green","pink","purple"];
     for (x = [-20:10:20],
     y = [0:4],
     z = [0,4,10] )
         translate([x,y*5-10,z]){color(color_vec[y])cube();}
    

    **Examples using vector of vectors**
[](//en.wikibooks.org/wiki/File:OpenSCAD_For_Rotation.png)example 1 for() loop vector of vectors (rotation)
    
    
    example 1 - iteration over a vector of vectors (rotation)
      
     for(i = [ [  0,  0,   0],
               [ 10, 20, 300],
               [200, 40,  57],
               [ 20, 88,  57] ])
    {
       rotate(i)
       cube([100, 20, 20], center = true);
    }
    

  

[](//en.wikibooks.org/wiki/File:OpenSCAD_For_Translation.png)example 2 for() loop vector of vectors (translation)
    
    
    example 2 - iteration over a vector of vectors (translation)
      
    for(i = [ [ 0,  0,  0],
              [10, 12, 10],
              [20, 24, 20],
              [30, 36, 30],
              [20, 48, 40],
              [10, 60, 50] ])
    {
       translate(i)
       cube([50, 15, 10], center = true);
    }
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Vector_of_vectors_example_3.jpg) example 3 for() loop vector of vectors
    
    
    example 3 - iteration over a vector of vectors
    for(i = [ [[ 0,  0,  0], 20],
              [[10, 12, 10], 50],
              [[20, 24, 20], 70],
              [[30, 36, 30], 10],
              [[20, 48, 40], 30],
              [[10, 60, 50], 40] ])
    {
      translate([i[0][0], 2*i[0][1], 0])
      cube([10, 15, i[1]]);
    }
    

### Intersection For Loop

* * *

Iterate over the values in a range or vector and create the intersection of objects created by each pass. 

Besides creating separate instances for each pass, the standard **for()** also groups all these instances creating an implicit union. **intersection_for()** is a work around because the implicit union prevents getting the expected results using a combination of the standard **for()** and **intersection()** statements. 

**intersection_for()** uses the same parameters, and works the same as a For Loop, other than replacing the implicit union with an intersection. 

**example 1 - loop over a range:**  
---  
      
    
    intersection_for(n = [1 : 6])
    {
        rotate([0, 0, n * 60])
        {
            translate([5,0,0])
            sphere(r=12);
        }
    }
    

| [](//en.wikibooks.org/wiki/File:OpenSCAD_Intersection_For_Range.png)intersection_for() | [](//en.wikibooks.org/wiki/File:OpenSCAD_Intersection\(\)for\(\)_example1.jpg)either intersection() for() or for() intersection()  
  
  

**example 2 - rotation** :   
---  
      
    
     intersection_for(i = [ [  0,  0,   0],
     			[ 10, 20, 300],
     			[200, 40,  57],
     			[ 20, 88,  57] ])
    {
        rotate(i)
        cube([100, 20, 20], center = true);
    }
    

| [](//en.wikibooks.org/wiki/File:OpenSCAD_Intersection_For_Rotation.png)intersection_for() | [](//en.wikibooks.org/wiki/File:OpenSCAD_Intersection\(\)for\(\)_example_2.jpg)intersection() for()  
  
### If Statement

* * *

Performs a test to determine if the actions in a sub scope should be performed or not. 

**REALLY IMPORTANT**. You can't change the value of Variables. If you have an assignment inside brackets, it creates a new variable that is lost as soon as you exit that scope. 
    
    
    if (test) scope1
    if (test){scope1}
    if (test) scope1  else  scope2
    if (test){scope1} else {scope2}
    

    **Parameters**

    

    **test** : Usually a boolean expression, but can be any value or variable. 

    [ See here for true or false state of values.](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Boolean_Values "OpenSCAD User Manual/General")
    [See here for boolean and logical operators](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Mathematical_Operators#Relational_Operators "OpenSCAD User Manual/Mathematical Operators")
    Do not confuse the assignment operator '=' with the equal operator '=='
    **scope1** : one or more actions to take when test is **true**.
    **scope2** : one or more actions to take when test is **false**.
    
    
    if (b==a)  cube(4);
    if (b<a)  {cube(4); cylinder(6);}
    if (b&&a) {cube(4); cylinder(6);}
    if (b!=a)  cube(4); else cylinder(3);
    if (b)    {cube(4); cylinder(6);} else {cylinder(10,5,5);} 
    if (!true){cube(4); cylinder(6);} else  cylinder(10,5,5); 
    if (x>y)   cube(1, center=false); else {cube(size = 2, center = true);}
    if (a==4) {}                      else  echo("a is not 4");
    if ((b<5)&&(a>8))  {cube(4);}     else {cylinder(3);}
    if (b<5&&a>8)       cube(4);      else  cylinder(3);
    

Since 2015.03 variables can now be assigned in any scope. Note that assignments are only valid within the scope in which they are defined - you are still not allowed to leak values to an outer scope. See [Scope of variables](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Scope_of_variables "OpenSCAD User Manual/General") for more details. 

    **Nested if**

The scopes of both the **if()** portion and the **else** portion, can in turn contain **if()** statements. This nesting can be to any depth. 
    
    
     if (test1) 
     {
       scope1 if (test2) {scope2.1}
              else {scope2.2}
     }
     else
    {
      scope2 if (test3) {scope3.1}
             else {scope3.2}
    }
    
    

When scope1 and scope2 contain **only** the if() statement, the outer sets of braces can be removed. 
    
    
     if (test1)
       if (test2) {scope2.1}
       else {scope2.2}
     else
       if (test3) {scope3.1}
       else {scope3.2}
    

One evolution is this: 

#### else if
    
    
          if(test1) {scope1}
     else if(test2) {scope2}
     else if(test3) {scope3}
     else if(test4) {scope4}
     else           {scope5}
    

Note that _else_ and _if_ are two separate words. When working down the chain of tests, the first true uses its scope. All further tests are skipped. 

example
    
    
    if((k<8)&&(m>1)) cube(10);
    else if(y==6)   {sphere(6);cube(10);}
    else if(y==7)    color("blue")sphere(5);
    else if(k+m!=8) {cylinder(15,5,0);sphere(8);}
    else             color("green"){cylinder(12,5,0);sphere(8);}
    

### Conditional ? :

* * *

A ternary function that uses a test to determine which of 2 values to return. 
    
    
     a =   test ? TrueValue : FalseValue ;
     echo( test ? TrueValue : FalseValue );
    

    **Parameters**

    

    **test** : Usually a boolean expression, but can be any value or variable. 

    [ See here for true or false state of values.](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Boolean_Values "OpenSCAD User Manual/General")
    [See here for boolean and logical operators](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Mathematical_Operators#Relational_Operators "OpenSCAD User Manual/Mathematical Operators")
    Do not confuse assignment '=' with equal '=='
    **TrueValue** : the value to return when test is **true**.
    **FalseValue** : the value to return when test is **false**. 

    

    A value in OpenSCAD is either a Number (like 42), a Boolean (like true), a String (like "foo"), a Vector (like [1,2,3]), or the Undefined value (undef). Values can be stored in variables, passed as function arguments, and returned as function results.

This works like the `?:` operator from the family of C-like programming languages. 

    **Examples**
    
    
     a=1; b=2; c= a==b ? 4 : 5 ;                  //  5
     a=1; b=2; c= a==b ? "a==b" : "a!=b" ;        //  "a!=b"
      
     TrueValue = true; FalseValue = false;
     a=5; test = a==1;
     echo( test ? TrueValue : FalseValue );       // false
      
     L = 75; R = 2; test = (L/R)>25;
     TrueValue =  [test,L,R,L/R,cos(30)];
     FalseValue = [test,L,R,sin(15)];
     a1 = test ? TrueValue : FalseValue ;         // [true, 75, 2, 37.5, 0.866025]
    
    
    
    Some forms of [tail-recursion](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/User-Defined_Functions_and_Modules#Recursive_functions "OpenSCAD User Manual/User-Defined Functions and Modules") elimination are supported.
    

#### Recursive function calls

Recursive function calls are supported. Using the Conditional "... ? ... : ... " it's possible to ensure the recursion is terminated. Note: There is a built-in recursion limit to prevent an application crash. If the limit is hit, the function returns undef. 

    **example**
    
    
     // recursion - find the sum of the values in a vector (array) by calling itself
     // from the start (or s'th element) to the i'th element - remember elements are zero based
    
     function sumv(v, i, s = 0) = (i == s ? v[i] : v[i] + sumv(v, i-1, s));
     
     vec=[ 10, 20, 30, 40 ];
     echo("sum vec=", sumv(vec, 2, 1)); // calculates 20+30=50
    

#### Formatting complex usage

Multiple nested conditionals can become difficult to understand. Formatting them like multi-line indented "if/else" statements is clearer. 
    
    
    // find the maximum value in a vector
    function maxv(v, m=-999999999999, i=0) = 
        (i == len(v) ) 
        ?     m 
        :     (m > v[i]) 
              ?    maxv(v, m, i+1) 
              :    maxv(v, v[i], i+1);
    
    v=[7,3,9,3,5,6];
    echo("max",maxv(v));   // ECHO: "max", 9
    
    

### Assign Statement

* * *

[Deprecated: assign() is deprecated and will be removed in a future release. Use Variables can now be assigned anywhere. If you prefer this way of setting values, the new Let Statement can be used instead.**]**

Set variables to a new value for a sub-tree. 

    **Parameters**

    

    The variables that should be (re-)assigned

    **example:**
    
    
    for (i = [10:50])
    {
        assign (angle = i*360/20, distance = i*10, r = i*2)
        {
            rotate(angle, [1, 0, 0])
            translate([0, distance, 0])
            sphere(r = r);
        }
    }
    
    
    
    for (i = [10:50])
    {
        angle = i*360/20;
        distance = i*10;
        r = i*2;
        rotate(angle, [1, 0, 0])
        translate([0, distance, 0])
        sphere(r = r);
    }
    

### Let Statement

* * *

[Note: Requires version 2019.05] 

Set variables to a new value for a sub-tree. The parameters are evaluated sequentially and may depend on each other (as opposed to the deprecated assign() statement). 

    **Parameters**

    

    The variables that should be set

    **example:**
    
    
    for (i = [10:50])
    {
        let (angle = i*360/20, r= i*2, distance = r*5)
        {
            rotate(angle, [1, 0, 0])
            translate([0, distance, 0])
            sphere(r = r);
        }
    }
    

## Mathematical Operators

| **The text in its current form is incomplete.**  
---|---  
  
## Scalar arithmetic operators

The scalar arithmetic operators take numbers as operands and produce a new number. 

\+  | add   
---|---  
\-  | subtract   
*  | multiply   
/  | divide   
%  | modulo   
^  | exponent [Note: Requires version 2021.01]   
  
The `-` can also be used as prefix operator to negate a number. 

Prior to version 2021.01, the builtin mathematical function `[pow()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Mathematical_Functions#pow "OpenSCAD User Manual/Mathematical Functions")` is used instead of the `^` exponent operator. 

    **Example:**
    
    
    a=[ for(i=[0:10]) i%2 ];
    echo(a);//ECHO: [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
    

A number modulo 2 is zero if even and one if odd. 

## Binary arithmetic

[Note: Requires version Development snapshot] 

|  | OR   
---|---  
& | AND   
<< | Left shift   
>> | Right shift (sign preserving)   
~  | Unary NOT   
  
Integer values are converted to at least 64-bit signed integers for binary arithmetic, and then converted back. Note that OpenSCAD numbers have at least 53 bits of precision; binary arithmetic exceeding 2^53 may be imprecise. 

## Relational operators

Relational operators produce a boolean result from two operands. 

< | less than   
---|---  
<=  | less or equal   
==  | equal   
!=  | not equal   
>=  | greater or equal   
> | greater than   
  
If both operands are simple numbers, the meaning is self-evident. 

If both operands are strings, alphabetical sorting determines equality and order. E.g., "ab" > "aa" > "a". 

If both operands are Booleans, _true_ > _false_. In an inequality comparison between a Boolean and a number _true_ is treated as 1 and _false_ is treated as 0. Other inequality tests involving Booleans return false. 

If both operands are vectors, an equality test returns _true_ when the vectors are identical and _false_ otherwise. Inequality tests involving one or two vectors always return _false_ , so for example [1] < [2] is _false_. 

Dissimilar types always test as unequal with '==' and '!='. Inequality comparisons between dissimilar types, except for Boolean and numbers as noted above, always result in _false_. Note that [1] and 1 are different types so [1] == 1 is false. 

`undef` doesn't equal anything but _undef_. Inequality comparisons involving _undef_ result in _false_. 

`nan` doesn't equal anything (not even itself) and inequality tests all produce _false_. See [Numbers](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Numbers "OpenSCAD User Manual/General"). 

## Logical operators

All logical operators take Booleans as operands and produce a Boolean. Non-Boolean quantities are converted to Booleans before the operator is evaluated. 

&& | logical AND   
---|---  
||  | logical OR   
!  | logical unary NOT   
  
Since `[false]` is `true`, `false || [false]` is also `true`. 

Logical operators deal with vectors differently than relational operators: 

`[1, 1] > [0, 2]` is `false`, but 

`[false, false] && [false, false]` is `true`. 

## Conditional operator

The `?:` operator can be used to conditionally evaluate one or another expression. It works like the `?:` operator from the family of C-like programming languages. 

? :  | Conditional operator   
---|---  
**Usage Example:**  
---  
      
    
    a=1;
    b=2;
    c= a==b ? 4 : 5;
    

If a equals b, then c is set to 4, else c is set to 5.   
The part "a==b" must be something that evaluates to a boolean value.   
  
## Vector-number operators

The vector-number operators take a vector and a number as operands and produce a new vector. 

*  | multiply all vector elements by number   
---|---  
/  | divide all vector elements by number   
  
    **Example**
    
    
    L = [1, [2, [3, "a"] ] ];
    echo(5*L);
    // ECHO: [5, [10, [15, undef]]]
    

## Vector operators

The vector operators take vectors as operands and produce a new vector. 

\+  | add element-wise   
---|---  
\-  | subtract element-wise   
  
The `-` can also be used as prefix operator to element-wise negate a vector. 

    **Example**
    
    
    L1 = [1, [2, [3, "a"] ] ];
    L2 = [1, [2, 3] ];
    echo(L1+L1); // ECHO: [2, [4, [6, undef]]]
    echo(L1+L2); // ECHO: [2, [4, undef]]
    

Using + or - with vector operands of different sizes produce a result vector that is the size of the smaller vector. 

## Vector dot-product operator

If both operands of multiplication are simple vectors, the result is a number according to the linear algebra rule for [dot product](https://en.wikipedia.org/wiki/Dot_product "w:Dot product"). `c = u*v;` results in  c = ∑ u i v i {\displaystyle c=\sum u_{i}v_{i}} . If the operands' sizes don't match, the result is `undef`. 

## Matrix multiplication

If one or both operands of multiplication are matrices, the result is a simple vector or matrix according to the linear algebra rules for [matrix product](https://en.wikipedia.org/wiki/Matrix_multiplication#Matrix_product_.28two_matrices.29 "w:Matrix multiplication"). In the following, A, B, C... are matrices, u, v, w... are vectors. Subscripts i, j denote element indices. 

For A a matrix of size n × m and B a matrix of size m × p, their product `C = A*B;` is a matrix of size n × p with elements 

C i j = ∑ k = 0 m − 1 A i k B k j {\displaystyle C_{ij}=\sum _{k=0}^{m-1}A_{ik}B_{kj}} . 

`C = B*A;` results in `undef` unless n = p. 

For A a matrix of size n × m and v a vector of size m, their product `u = A*v;` is a vector of size n with elements 

u i = ∑ k = 0 m − 1 A i k v k {\displaystyle u_{i}=\sum _{k=0}^{m-1}A_{ik}v_{k}} . 

In linear algebra, this is the [product of a matrix and a column vector](https://en.wikipedia.org/wiki/Matrix_multiplication#Square_matrix_and_column_vector "w:Matrix multiplication"). 

For v a vector of size n and A a matrix of size n × m, their product `u = v*A;` is a vector of size m with elements 

u j = ∑ k = 0 n − 1 v k A k j {\displaystyle u_{j}=\sum _{k=0}^{n-1}v_{k}A_{kj}} . 

In linear algebra, this is the product of a row vector and a matrix. 

Matrix multiplication is not commutative:  A B ≠ B A {\displaystyle AB\neq BA} ,  A v ≠ v A {\displaystyle Av\neq vA} . 

## Mathematical Functions  
  
---  
| **The text in its current form is incomplete.**  
---|---  
  
## Trigonometric functions

The trig functions use the C Language mathematics functions, which are based in turn on Binary Floating Point mathematics, which use approximations of Real Numbers during calculation. OpenSCAD's math functions use the C++ 'double' type, inside Value.h/Value.cc, 

A good resource for the specifics of the C library math functions, such as valid inputs/output ranges, can be found at the Open Group website [math.h](http://pubs.opengroup.org/onlinepubs/009695399/basedefs/math.h.html) & [acos](http://pubs.opengroup.org/onlinepubs/009695399/functions/acos.html)

### cos

Mathematical **cosine** function of degrees. See [Cosine](https://en.wikipedia.org/wiki/Cosine#Sine.2C_cosine_and_tangent "w:Cosine")

**Parameters**

<degrees>
    Decimal. Angle in degrees.
**Usage example:**  
---  
      
    
     for(i=[0:36])
        translate([i*10,0,0])
           cylinder(r=5,h=cos(i*10)*50+60);
    

| [](//en.wikibooks.org/wiki/File:OpenSCAD_Cos_Function.png)OpenSCAD Cos Function‎  
  
### sin

Mathematical **sine** function. See [Sine](https://en.wikipedia.org/wiki/Trigonometric_functions#Sine.2C_cosine_and_tangent "w:Trigonometric functions")

**Parameters**

<degrees>
    Decimal. Angle in degrees.
**Usage example 1:**  
---  
      
    
     for (i = [0:5]) {
      echo(360*i/6, sin(360*i/6)*80, cos(360*i/6)*80);
       translate([sin(360*i/6)*80, cos(360*i/6)*80, 0 ])
        cylinder(h = 200, r=10);
     }
    

|   
**Usage example 2:**  
---  
      
    
     for(i=[0:36])
        translate([i*10,0,0])
           cylinder(r=5,h=sin(i*10)*50+60);
    

| [](//en.wikibooks.org/wiki/File:OpenSCAD_Sin_Function.png)OpenSCAD Sin Function  
  
### tan

Mathematical **tangent** function. See [Tangent](https://en.wikipedia.org/wiki/Trigonometric_functions#Sine.2C_cosine_and_tangent "w:Trigonometric functions")

**Parameters**

<degrees>
    Decimal. Angle in degrees.
**Usage example:**  
---  
      
    
     for (i = [0:5]) {
      echo(360*i/6, tan(360*i/6)*80);
       translate([tan(360*i/6)*80, 0, 0 ])
        cylinder(h = 200, r=10);
     }
    

|   
  
### acos

Mathematical **arccosine** , or **inverse cosine** , expressed in degrees. See: [Inverse trigonometric functions](https://en.wikipedia.org/wiki/Inverse_trigonometric_functions "w:Inverse trigonometric functions")

### asin

Mathematical **arcsine** , or **inverse sine** , expressed in degrees. See: [Inverse trigonometric functions](https://en.wikipedia.org/wiki/Inverse_trigonometric_functions "w:Inverse trigonometric functions")

### atan

Mathematical **arctangent** , or **inverse tangent** , function. Returns the principal value of the arc tangent of x, expressed in degrees. `atan` cannot distinguish between y/x and -y/-x and returns angles from -90 to +90. See: [atan2](https://en.wikipedia.org/wiki/Atan2 "w:Atan2") and also [Inverse trigonometric functions](https://en.wikipedia.org/wiki/Inverse_trigonometric_functions "w:Inverse trigonometric functions")

### atan2

Mathematical **two-argument atan** function atan2(y,x) that spans the full 360 degrees. This function returns the full angle between the x axis and the vector(x,y) expressed in degrees, in the range  − 180 < a n g l e ≤ 180 {\displaystyle -180<angle\leq 180} . 

**Usage examples:**
    
    
    atan2(5.0,-5.0);     //result: 135 degrees. atan() would give -45
    atan2(y,x);          //angle between (1,0) and (x,y) = angle around z-axis
    

## Other Mathematical Functions

### abs

Mathematical **absolute value** function. Returns the positive value of a signed decimal number. 

**Usage examples:**
    
    
    abs(-5.0);  returns 5.0
    abs(0);     returns 0.0
    abs(8.0);   returns 8.0
    

### ceil

Mathematical **ceiling** function. 

Returns the next highest integer value by rounding up value if necessary. 

See: [Ceil Function](https://en.wikipedia.org/wiki/Ceil_function "w:Ceil function")
    
    
    echo(ceil(4.4),ceil(-4.4));     // produces ECHO: 5, -4
    

### concat

[Note: Requires version 2015.03] 

Return a new vector that is the result of appending the elements of the supplied vectors. 

Where an argument is a vector the elements of the vector are individually appended to the result vector. Strings are distinct from vectors in this case. 

**Usage examples:**
    
    
    echo(concat("a","b","c","d","e","f"));          // produces ECHO: ["a", "b", "c", "d", "e", "f"]
    echo(concat(["a","b","c"],["d","e","f"]));      // produces ECHO: ["a", "b", "c", "d", "e", "f"]
    echo(concat(1,2,3,4,5,6));                      // produces ECHO: [1, 2, 3, 4, 5, 6]
    

Vector of vectors 
    
    
    echo(concat([ [1],[2] ], [ [3] ]));             // produces ECHO: [[1], [2], [3]]
    

_**Note:**_ All vectors passed to the function lose one nesting level. When adding something like a single element [x, y, z] tuples (which are vectors, too), the tuple needs to be enclosed in a vector (i.e. an extra set of brackets) before the concatenation. in the exmple below, a fourth point is added to the polygon path, which used to resemble a triangle, making it a square now: 
    
    
    polygon(concat([[0,0],[0,5],[5,5]], [[5,0]]));
    

Contrast with strings 
    
    
    echo(concat([1,2,3],[4,5,6]));                   // produces ECHO: [1, 2, 3, 4, 5, 6]
    echo(concat("abc","def"));                       // produces ECHO: ["abc", "def"]
    echo(str("abc","def"));                          // produces ECHO: "abcdef"
    

### cross

Calculates the cross product of two vectors in 3D or 2D space. If both vectors are in the 3D, the result is a vector that is perpendicular to both of the input vectors. If both vectors are in 2D space, their cross product has the form [0,0,z] and the cross function returns just the z value of the cross product: 

_cross([x,y], [u,v]) = x*v - y*u_

Note that this is the determinant of the 2×2 matrix [[x,y],[u,v]]. Using any other types, vectors with lengths different from 2 or 3, or vectors not of the same length produces 'undef'. 

**Usage examples:**
    
    
    echo(cross([2, 3, 4], [5, 6, 7]));     // produces ECHO: [-3, 6, -3]
    echo(cross([2, 1, -3], [0, 4, 5]));    // produces ECHO: [17, -10, 8]
    echo(cross([2, 1], [0, 4]));           // produces ECHO: 8
    echo(cross([1, -3], [4, 5]));          // produces ECHO: 17
    echo(cross([2, 1, -3], [4, 5]));       // produces ECHO: undef
    echo(cross([2, 3, 4], "5"));           // produces ECHO: undef
    

For any two vectors _a_ and _b_ in 2D or in 3D, the following holds: 

_cross(a,b) == -cross(b,a)_

### exp

Mathematical **exp** function. Returns the base-e exponential function of x, which is the number e raised to the power x. See: [Exponent](https://en.wikipedia.org/wiki/Exponent "w:Exponent")
    
    
    echo(exp(1),exp(ln(3)*4));    // produces ECHO: 2.71828, 81
    

### floor

Mathematical **floor** function. floor(x) = is the largest integer not greater than x 

See: [Floor Function](https://en.wikipedia.org/wiki/Floor_function "w:Floor function")
    
    
    echo(floor(4.4),floor(-4.4));    // produces ECHO: 4, -5
    

### ln

Mathematical **natural logarithm**. See: [Natural logarithm](https://en.wikipedia.org/wiki/Natural_logarithm "w:Natural logarithm")

### len

Mathematical **length** function. Returns the length of an array, a vector or a string parameter. 

**Usage examples:**
    
    
    str1="abcdef"; len_str1=len(str1);
    echo(str1,len_str1);
    
    a=6; len_a=len(a);
    echo(a,len_a);
    
    array1=[1,2,3,4,5,6,7,8]; len_array1=len(array1);
    echo(array1,len_array1);
    
    array2=[[0,0],[0,1],[1,0],[1,1]]; len_array2=len(array2);
    echo(array2,len_array2);
    
    len_array2_2=len(array2[2]);
    echo(array2[2],len_array2_2);
    

**Results:**
    
    
    WARNING: len() parameter could not be converted in file , line 4
    ECHO: "abcdef", 6
    ECHO: 6, undef
    ECHO: [1, 2, 3, 4, 5, 6, 7, 8], 8
    ECHO: [[0, 0], [0, 1], [1, 0], [1, 1]], 4
    ECHO: [1, 0], 2
    

This function allows (e.g.) the parsing of an array, a vector or a string. 

**Usage examples:**
    
    
    str2="4711";
    for (i=[0:len(str2)-1])
    	echo(str("digit ",i+1,"  :  ",str2[i]));
    

**Results:**
    
    
    ECHO: "digit 1  :  4"
    ECHO: "digit 2  :  7"
    ECHO: "digit 3  :  1"
    ECHO: "digit 4  :  1"
    

Note that the len() function is not defined and raises a warning when a simple variable is passed as the parameter. 

This is useful when handling parameters to a module, similar to how shapes can be defined as a single number, or as an [x,y,z] vector; i.e. cube(5) or cube([5,5,5]) 

For example 
    
    
    module doIt(size) {
    	if (len(size) == undef) {
    		// size is a number, use it for x,y & z. (or could be undef)
    		do([size,size,size]);
    	} else { 
    		// size is a vector, (could be a string but that would be stupid)
    		do(size);
    	}
     }
     
    doIt(5);	// equivalent to [5,5,5]
    doIt([5,5,5]);	// similar to cube(5) v's cube([5,5,5])
    

### let

[Note: Requires version 2015.03] 

Sequential assignment of variables inside an expression. The following expression is evaluated in context of the let assignments and can use the variables. This is mainly useful to make complicated expressions more readable by assigning interim results to variables. 

**Parameters**
    
    
    let (var1 = value1, var2 = f(var1), var3 = g(var1, var2)) expression
    

**Usage example:**
    
    
    echo(let(a = 135, s = sin(a), c = cos(a)) [ s, c ]); // ECHO: [0.707107, -0.707107]
    

Let can also be used to create variables in a [Function](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/User-Defined_Functions_and_Modules#letusedinfunction "OpenSCAD User Manual/User-Defined Functions and Modules"). [(See also: "Let Statement")](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Conditional_and_Iterator_Functions#Let_Statement "OpenSCAD User Manual/Conditional and Iterator Functions")

### log

Mathematical **logarithm** to the base 10. Example: log(1000) = 3. See: [Logarithm](https://en.wikipedia.org/wiki/Logarithm "w:Logarithm")

### lookup

Look up value in table, and linearly interpolate if there's no exact match. The first argument is the value to look up. The second is the lookup table -- a vector of key-value pairs. 

**Parameters**

key
    A lookup key
<key,value> array
    keys and values

There is a bug in which out-of-range keys return the first value in the list. Newer versions of Openscad should use the top or bottom end of the table as appropriate instead. 

**Usage example:** Create a 3D chart made from cylinders of different heights. 
    
    
     function get_cylinder_h(p) = lookup(p, [
     		[ -200, 5 ],
     		[ -50, 20 ],
     		[ -20, 18 ],
     		[ +80, 25 ],
     		[ +150, 2 ]
     	]);
     
     for (i = [-100:5:+100]) {
     	// echo(i, get_cylinder_h(i));
     	translate([ i, 0, -30 ]) cylinder(r1 = 6, r2 = 2, h = get_cylinder_h(i)*3);
     }
    

| [](//en.wikibooks.org/wiki/File:OpenSCAD_Lookup_Function.png)OpenSCAD Lookup Function  
---|---  
  
### max

Returns the maximum of the parameters. If a single vector is given as parameter, returns the maximum element of that vector. 

**Parameters**
    
    
    max(n,n{,n}...)
    max(vector)
    

<n>
    Two or more decimals
<vector>
    Single vector of decimals [Note: Requires version 2014.06].

**Usage example:**
    
    
    max(3.0,5.0)
    max(8.0,3.0,4.0,5.0)
    max([8,3,4,5])
    

**Results:**
    
    
    5
    8
    8
    

### min

Returns the minimum of the parameters. If a single vector is given as parameter, returns the minimum element of that vector. 

**Parameters**
    
    
    min(n,n{,n}...)
    min(vector)
    

<n>
    Two or more decimals
<vector>
    Single vector of decimals [Note: Requires version 2014.06].

**Usage example:**
    
    
    min(3.0,5.0)
    min(8.0,3.0,4.0,5.0)
    min([8,3,4,5])
    

**Results:**
    
    
    3
    3
    3
    

### mod

Does not exist as a function; included in this document only for clarity. 

The 'modulo' operation exists in OpenSCAD as an operator `%`, and **not** as function. See [modulo operator (%)](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Mathematical_Operators "OpenSCAD User Manual/Mathematical Operators")

### norm

Returns the [Euclidean norm](https://en.wikipedia.org/wiki/Norm_\(mathematics\)#Euclidean_norm "w:Norm \(mathematics\)") of a vector: 

     norm ( v ) = v 0 2 + ⋯ + v n − 1 2 {\displaystyle {\text{norm}}(v)={\sqrt {v_{0}^{2}+\cdots +v_{n-1}^{2}}}}

This returns the actual numeric length while `len()` returns the number of elements in the vector or array. 

**Usage examples:**
    
    
    a=[1,2,3,4,5,6];
    b="abcd";
    c=[];
    d="";
    e=[[1,2,3,4],[1,2,3],[1,2],[1]];
    echo(norm(a)); //9.53939
    echo(norm(b)); //undef
    echo(norm(c)); //0
    echo(norm(d)); //undef
    echo(norm(e[0])); //5.47723
    echo(norm(e[1])); //3.74166
    echo(norm(e[2])); //2.23607
    echo(norm(e[3])); //1
    

**Results:**
    
    
    ECHO: 9.53939
    ECHO: undef
    ECHO: 0
    ECHO: undef
    ECHO: 5.47723
    ECHO: 3.74166
    ECHO: 2.23607
    ECHO: 1
    

### pow

Mathematical **power** function. 

As of version 2021.01 you can use the [exponentiation operator `^`](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Mathematical_Operators "OpenSCAD User Manual/Mathematical Operators") instead. 

**Parameters**

<base>
    Decimal. Base.
<exponent>
    Decimal. Exponent.

**Usage examples:**
    
    
    for (i = [0:5]) {
     translate([i*25,0,0]) {
       cylinder(h = pow(2,i)*5, r=10);
       echo (i, pow(2,i));
     }
    }
    
    
    
    echo(pow(10,2)); // means 10^2 or 10*10
    // result: ECHO: 100
    
    echo(pow(10,3)); // means 10^3 or 10*10*10
    // result: ECHO: 1000
    
    echo(pow(125,1/3)); // means 125^(0.333...), which calculates the cube root of 125
    // result: ECHO: 5
    

### rands

Random number generator. Generates a constant vector of pseudo random numbers, much like an array. The numbers are doubles not integers. When generating only one number, you still call it with variable[0]. 

The random numbers generated are a "half open interval"; each is greater than or equal to the minimum, and less than the maximum. 

**Parameters**

min_value
    Minimum value of random number range
max_value
    Maximum value of random number range
value_count
    Number of random numbers to return as a vector
seed_value (optional)
    Seed value for random number generator for repeatable results. On versions before late 2015, seed_value gets rounded to the nearest integer.

**Usage examples:**
    
    
    // get a single number
    single_rand = rands(0,10,1)[0];
    echo(single_rand);
    
    
    
    // get a vector of 4 numbers
    seed=42;
    random_vect=rands(5,15,4,seed);
    echo( "Random Vector: ",random_vect);
    sphere(r=5);
    for(i=[0:3]) {
     rotate(360*i/4) {
       translate([10+random_vect[i],0,0])
         sphere(r=random_vect[i]/2);
     }
    }
    // ECHO: "Random Vector: ", [8.7454, 12.9654, 14.5071, 6.83435]
    
    
    
    // Get a vector of integers between 1 and 10 inclusive.
    // Note that rands(1,10,...) only spans 9 numbers and so it is difficult to get it to yield equal
    // probabilities for 1..10 inclusive.  We widen the range by 1 so that we have the right number
    // of intervals.
    function irands(minimum, maximum, n) =
        let(floats = rands(minimum, maximum+1, n))
        [ for (f = floats) floor(f) ];
    echo(irands(1, 10, 5));
    // ECHO: [9, 6, 2, 4, 1]
    

### round

The "round" operator returns the greatest or least integer part, respectively, if the numeric input is positive or negative. 

**Usage examples:**
    
    
    round(5.4);
    round(5.5);
    round(5.6);
    round(-5.4);
    round(-5.5);
    round(-5.6);
    

**Results:**
    
    
    5
    6
    6
    -5
    -6
    -6
    

### sign

Mathematical **signum** function. Returns a unit value that extracts the sign of a value see: [Signum function](https://en.wikipedia.org/wiki/Sign_function "w:Sign function")

**Parameters**

<x>
    Decimal. Value to find the sign of.

**Usage examples:**
    
    
    sign(-5.0);
    sign(0);
    sign(8.0);
    

**Results:**
    
    
    -1.0
    0.0
    1.0
    

### sqrt

Mathematical **square root** function. 

Usage example
    
    
    translate([sqrt(100),0,0])sphere(100);
    

## Infinities and NaNs

How does OpenSCAD deal with inputs like (1/0)? Basically, the behavior is inherited from the language OpenSCAD was written in, the C++ language, and its floating point number types and the associated C math library. This system allows representation of both positive and negative infinity by the special values "Inf" or "-Inf". It also allow representation of creatures like sqrt(-1) or 0/0 as "NaN", an abbreviation for "Not A Number". Explanations can be found on the web, for example the [Open Group's site on math.h](http://pubs.opengroup.org/onlinepubs/009695399/basedefs/math.h.html) or [ Wikipedia's page on the IEEE 754 number format](https://en.wikipedia.org/wiki/IEEE_754-1985#Representation_of_non-numbers "w:IEEE 754-1985"). However, OpenSCAD is its own language so it may not exactly match everything that happens in C. For example, OpenSCAD uses degrees instead of radians for trigonometric functions. Another example is that sin() does not throw a "domain error" when the input is 1/0, although it does return NaN. 

Here are some examples of infinite input to OpenSCAD math functions and the resulting output, taken from OpenSCAD's regression test system in late 2015. 

0/0: nan | sin(1/0): nan | asin(1/0): nan | ln(1/0): inf | round(1/0): inf   
---|---|---|---|---  
-0/0: nan | cos(1/0): nan | acos(1/0): nan | ln(-1/0): nan | round(-1/0): -inf   
0/-0: nan | tan(1/0): nan | atan(1/0): 90 | log(1/0): inf | sign(1/0): 1   
1/0: inf | ceil(-1/0): -inf | atan(-1/0): -90 | log(-1/0): nan | sign(-1/0): -1   
1/-0: -inf | ceil(1/0): inf | atan2(1/0, -1/0): 135 | max(-1/0, 1/0): inf | sqrt(1/0): inf   
-1/0: -inf | floor(-1/0): -inf | exp(1/0): inf | min(-1/0, 1/0): -inf | sqrt(-1/0): nan   
-1/-0: inf | floor(1/0): inf | exp(-1/0): 0 | pow(2, 1/0): inf | pow(2, -1/0): 0   
  
## String Functions

| **The text in its current form is incomplete.**  
---|---  
  
### str

Convert all arguments to strings and concatenate. 

**Usage examples:**
    
    
    number=2;
    echo ("This is ",number,3," and that's it.");
    echo (str("This is ",number,3," and that's it."));
    

**Results:**
    
    
    ECHO: "This is ", 2, 3, " and that's it."
    ECHO: "This is 23 and that's it."
    

This can be used for simple conversion of numbers to strings 
    
    
    s = str(n); 
    

### chr

[Note: Requires version 2015.03] 

Convert numbers to a string containing character with the corresponding code. OpenSCAD uses Unicode, so the number is interpreted as Unicode code point. Numbers outside the valid code point range produce an empty string. 

**Parameters**

chr(Number)
    Convert one code point to a string of length 1 (number of bytes depending on UTF-8 encoding) if the code point is valid.

chr(Vector)
    Convert all code points given in the argument vector to a string.

chr(Range)
    Convert all code points produced by the range argument to a string.

**Examples**
    
    
    echo(chr(65), chr(97));      // ECHO: "A", "a"
    echo(chr(65, 97));           // ECHO: "Aa"
    echo(chr([66, 98]));         // ECHO: "Bb"
    echo(chr([97 : 2 : 102]));   // ECHO: "ace"
    echo(chr(-3));               // ECHO: ""
    echo(chr(9786), chr(9788));  // ECHO: "☺", "☼"
    echo(len(chr(9788)));        // ECHO: 1
    

Note: When used with echo() the output to the console for character codes greater than 127 is platform dependent. 

### ord

[Note: Requires version 2019.05] 

Convert a character to a number representing the [Unicode](https://en.wikipedia.org/wiki/Unicode) [code point](https://en.wikipedia.org/wiki/Code_point). If the parameter is not a string, the `ord()` returns `undef`. 

**Parameters**

ord(String)
    Convert the first character of the given string to a Unicode code point.

**Examples**
    
    
    echo(ord("a"));
    // ECHO: 97
    
    echo(ord("BCD"));
    // ECHO: 66
    
    echo([for (c = "Hello! 🙂") ord(c)]);
    // ECHO: [72, 101, 108, 108, 111, 33, 32, 128578]
    
    txt="1";
    echo(ord(txt)-48,txt);
    // ECHO: 1,"1" // only converts 1 character
    

### len

returns the number of characters in a text. 
    
    
    echo(len("Hello world"));    // 11
    

### Also See search()

_[search()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features#Search "OpenSCAD User Manual/Other Language Features")_ for text searching. 

### is_string(value)

The function is_string(value) return true if the value is a string, false else 
    
    
    echo(is_string("alpha")); //true
    echo(is_string(22)); //false
    

### User defined functions

To complement native functions, you can define your own functions, some suggestions: 
    
    
    //-- Lower case all chars of a string -- does not work with accented characters
    function strtolower (string) = 
      chr([for(s=string) let(c=ord(s)) c<91 && c>64 ?c+32:c]); 
    
    //-- Replace char(not string) in a string  
    function char_replace (s,old=" ",new="_") = 
      chr([for(i=[0:len(s)-1]) s[i]==old?ord(new):ord(s[i])]);
    
    //-- Replace last chars of a string (can be used for file extension replacement of same length)
    function str_rep_last (s,new=".txt") = 
      str(chr([for(i=[0 :len(s)-len(new)-1])ord(s[i])]),new);
    
    //-- integer value from string ---------- 
    //Parameters ret and i are for function internal use (recursion)
    function strtoint (s, ret=0, i=0) =
      i >= len(s)
      ? ret
      : strtoint(s, ret*10 + ord(s[i]) - ord("0"), i+1);
    

Note here the use of chr() to recompose a string from unknown number of caracters defined by their ascii code. This avoid using recursive modules as was required before list management came in. 

## List Comprehensions  
  
---  
| **The text in its current form is incomplete.**  
---|---  
  
[Note: Requires version 2015.03] 

### Basic Syntax

The list comprehensions provide a flexible way to generate lists using the general syntax 
    
    
     [ list-definition expression ]
    

The following elements are supported to construct the list definition 

for (i = sequence)
    Iteration over a range or an existing list
for (init;condition;next)
    Simple recursive call represented as C-style for
each
    Takes a sequence value as argument, and adds each element to the list being constructed. each x is equivalent to `for (i = x) i`
if (condition)
    Selection criteria, when true the expression is calculated and added to the result list
let (x = value)
    Local variable assignment

#### multiple generator expressions

[Note: Requires version 2019.05] 

The list comprehension syntax is generalized to allow multiple expressions. This allows to easily construct lists from multiple sub lists generated by different list comprehension expressions avoiding concat. 
    
    
    steps = 50;
    
    points = [
    	// first expression generating the points in the positive Y quadrant
    	for (a = [0 : steps]) [ a, 10 * sin(a * 360 / steps) + 10 ],
    	// second expression generating the points in the negative Y quadrant
    	for (a = [steps : -1 : 0]) [ a, 10 * cos(a * 360 / steps) - 20 ],
    	// additional list of fixed points
    	[ 10, -3 ], [ 3, 0 ], [ 10, 3 ]
    ];
    
    polygon(points);
    

#### for

The for element defines the input values for the list generation. The syntax is the same as used by the [for](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Conditional_and_Iterator_Functions#For_Loop "OpenSCAD User Manual/Conditional and Iterator Functions") iterator. The sequence to the right of the equals sign can be any list. The for element iterates over all the members of the list. The variable on the left of the equals sign take on the value of each member of the sequence in turn. This value can then be processed in the child of the for element, and each result becomes a member of the final list that is produced. 

If the sequence has more than one dimension, for iterates over the first dimension only. Deeper dimensions can be accessed by nesting for elements. 

Several common usage patterns are presented here. 

[ for (i = [start : step : end]) i ]
    Generate output based on a range definition, this version is mainly useful to calculate list values or access existing lists using the range value as index.

**Examples**
    
    
    // generate a list with all values defined by a range
    list1 = [ for (i = [0 : 2 : 10]) i ];
    echo(list1); // ECHO: [0, 2, 4, 6, 8, 10]
    
    
    
    // extract every second character of a string
    str = "SomeText";
    list2 = [ for (i = [0 : 2 : len(str) - 1]) str[i] ];
    echo(list2); // ECHO: ["S", "m", "T", "x"]
    
    
    
    // indexed list access, using function to map input values to output values
    function func(x) = x < 1 ? 0 : x + func(x - 1);
    input = [1, 3, 5, 8];
    output = [for (a = [ 0 : len(input) - 1 ]) func(input[a]) ];
    echo(output); // ECHO: [1, 6, 15, 36]
    

[ for (i = [a, b, c, ...]) i ]
    Use list parameter as input, this version can be used to map input values to calculated output values.

**Examples**
    
    
    // iterate over an existing list
    friends = ["John", "Mary", "Alice", "Bob"];
    list = [ for (i = friends) len(i)];
    echo(list); // ECHO: [4, 4, 5, 3]
    
    
    
    // map input list to output list
    list = [ for (i = [2, 3, 5, 7, 11]) i * i ];
    echo(list); // ECHO: [4, 9, 25, 49, 121]
    
    
    
    // calculate Fibonacci numbers
    function func(x) = x < 3 ? 1 : func(x - 1) + func(x - 2);
    input = [7, 10, 12];
    output = [for (a = input) func(a) ];
    echo(output); // ECHO: [13, 55, 144]
    

[ for (c = "String") c ]
    Generate output based on a string, this iterates over each character of the string.

[Note: Requires version 2019.05] 

**Examples**
    
    
    echo([ for (c = "String") c ]);
    // ECHO: ["S", "t", "r", "i", "n", "g"]
    

[ for (a = inita, b = initb, ...;condition;a = nexta, b = nextb, ...) expr ]
    Generator for expressing simple recursive call in a c-style for loop.

[Note: Requires version 2019.05] 

The recursive equivalent of this generator is 
    
    
    function f(a, b, ...) =
        condition
        ? concat([expr], f(nexta, nextb, ...))
        : [];
      f(inita, initb, ...)
    

**Examples**
    
    
    echo( [for (a = 0, b = 1;a < 5;a = a + 1, b = b + 2) [ a, b * b ] ] );
    // ECHO: [[0, 1], [1, 9], [2, 25], [3, 49], [4, 81]]
    
    // Generate fibonacci sequence
    echo([for (a = 0, b = 1;a < 1000;x = a + b, a = b, b = x) a]);
    // ECHO: [0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 610, 987]
    
    // Cumulative sum of values in v
    function cumsum(v) = [for (a = v[0]-v[0], i = 0; i < len(v); a = a+v[i], i = i+1) a+v[i]];
    echo(cumsum([1, 2, 3, 4]));
    // ECHO: [1, 3, 6, 10]
    echo(cumsum([[1, 1], [2, 2], [3, 3]]));
    // ECHO: [[1, 1], [3, 3], [6, 6]]
    

#### each

[Note: Requires version 2019.05] 

_each_ embeds the values of a list given as argument directly, effectively unwrapping the argument list. 
    
    
    // Without using "each", a nested list is generated
    echo([ for (a = [1 : 4]) [a, a * a] ]);
    // ECHO: [[1, 1], [2, 4], [3, 9], [4, 16]]
    
    // Adding "each" unwraps the inner list, producing a flat list as result
    echo([ for (a = [1 : 4]) each [a, a * a] ]);
    // ECHO: [1, 1, 2, 4, 3, 9, 4, 16]
    

_each_ unwraps ranges and helps to build more general _for_ lists when combined with multiple generator expressions. 
    
    
    A = [-2, each [1:2:5], each [6:-2:0], -1];
    echo(A);
    // ECHO: [-2, 1, 3, 5, 6, 4, 2, 0, -1]
    echo([ for (a = A) 2 * a ]);
    // ECHO: [-4, 2, 6, 10, 12, 8, 4, 0, -2]
    

#### if

The if element allows selection if the expression should be allocated and added to the result list or not. In the simplest case this allows filtering of an list. 

[ for (i = list) if (condition(i)) i ]
    When the evaluation of the condition returns true, the expression i is added to the result list.

_Example_
    
    
    list = [ for (a = [ 1 : 8 ]) if (a % 2 == 0) a ];
    echo(list); // ECHO: [2, 4, 6, 8]
    

Note that the if element cannot be inside an expression, it should be at the top. 

_Example_
    
    
    // from the input list include all positive odd numbers
    // and also all even number divided by 2
    
    list = [-10:5];
    echo([for(n=list) if(n%2==0 || n>=0) n%2==0 ? n/2 : n ]); 
    // ECHO: [-5, -4, -3, -2, -1, 0, 1, 1, 3, 2, 5]
    // echo([for(n=list) n%2==0 ? n/2 : if(n>=0) n ]); // this would generate a syntactical error
    

#### if/else

[Note: Requires version 2019.05] 

The if-else construct is equivalent to the conditional expression ?: except that it can be combined with filter if. 

[ for (i = list) if (condition(i)) x else y ]
    When the evaluation of the condition returns true, the expression x is added to the result list else the expression y.
    
    
    // even numbers are halved, positive odd numbers are preserved, negative odd numbers are eliminated
    echo([for (a = [-3:5]) if (a % 2 == 0) [a, a/2] else if (a > 0) [a, a] ]);
    // ECHO: [[-2, -1], [0, 0], [1, 1], [2, 1], [3, 3], [4, 2], [5, 5]];
    

Note that in the expression above the conditional operator could not substitute if-else. It is possible to express this same filter with the conditional operator but with a more cryptic logic: 
    
    
    // even numbers are halved, positive odd numbers are preserved, negative odd numbers are eliminated
    echo([for (a = [-3:5]) if (a % 2 == 0 || (a % 2 != 0 && a > 0)) a % 2 == 0 ? [a, a / 2] : [a, a] ]);
    // ECHO: [[-2, -1], [0, 0], [1, 1], [2, 1], [3, 3], [4, 2], [5, 5]];
    

To bind an else expression to a specific if, it's possible to use parenthesis. 
    
    
    // even numbers are dropped, multiples of 4 are substituted by -1 
    echo([for(i=[0:10]) if(i%2==0) (if(i%4==0) -1 ) else i]);
    // ECHO: [-1, 1, 3, -1, 5, 7, -1, 9]
    
    // odd numbers are dropped, multiples of 4 are substituted by -1 
    echo([for(i=[0:10]) if(i%2==0) if(i%4==0) -1 else i]);
    // ECHO: [-1, 2, -1, 6, -1, 10]
    

#### let

The let element allows sequential assignment of variables inside a list comprehension definition. 

[ for (i = list) let (assignments) a ]

_Example_
    
    
    list = [ for (a = [ 1 : 4 ]) let (b = a*a, c = 2 * b) [ a, b, c ] ];
    echo(list); // ECHO: [[1, 1, 2], [2, 4, 8], [3, 9, 18], [4, 16, 32]]
    

### Nested loops

There are different ways to define nested loops. Defining multiple loop variables inside one for element and multiple for elements produce both flat result lists. To generate nested result lists an additional [ ] markup is required. 
    
    
    // nested loop using multiple variables
    flat_result1 = [ for (a = [ 0 : 2 ], b = [ 0 : 2 ]) a == b ? 1 : 0 ];
    echo(flat_result1); // ECHO: [1, 0, 0, 0, 1, 0, 0, 0, 1]
    

  

    
    
    // nested loop using multiple for elements
    flat_result2 = [ for (a = [ 0 : 2 ]) for (b = [0 : 2])  a == b ? 1 : 0 ];
    echo(flat_result2); // ECHO: [1, 0, 0, 0, 1, 0, 0, 0, 1]
    

  

    
    
    // nested loop to generate a bi-dimensional matrix
    identity_matrix = [ for (a = [ 0 : 2 ]) [ for (b = [ 0 : 2 ]) a == b ? 1 : 0 ] ];
    echo(identity_matrix); // ECHO: [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
    

  

### Advanced Examples

This chapter lists some advanced examples, useful idioms and use-cases for the list comprehension syntax. 

#### Generating vertices for a polygon

[](//en.wikibooks.org/wiki/File:OpenSCAD-ellipse.png)Result

Using list comprehension, a parametric equation can be calculated at a number of points to approximate many curves, such as the following example for an ellipse (using [polygon()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/2D_Primitives#polygon "OpenSCAD User Manual/2D Primitives")): 
    
    
    sma = 20;  // semi-minor axis
    smb = 30;  // semi-major axis
    
    polygon(
        [ for (a = [0 : 5 : 359]) [ sma * sin(a), smb * cos(a) ] ]
    );
    

  

#### Flattening a nested vector

List comprehension can be used in a user-defined function to perform tasks on or for vectors. Here is a user-defined function that flattens a nested vector. 
    
    
    // input : nested list
    // output : list with the outer level nesting removed
    function flatten(l) = [ for (a = l) for (b = a) b ] ;
    
    nested_list = [ [ 1, 2, 3 ], [ 4, 5, 6 ] ];
    echo(flatten(nested_list)); // ECHO: [1, 2, 3, 4, 5, 6]
    
    nested_list_2 = [ 0, [ 1, 2, 3 ], [ 4, 5, 6 ] ,"abc", ["xyz"]];
    echo(flatten(nested_list_2)); // ECHO: [0, 1, 2, 3, 4, 5, 6, "a", "b", "c", "xyz"]
    

#### Sorting a vector

Even a complicated algorithm [Quicksort](https://en.wikipedia.org/wiki/Quicksort "w:Quicksort") becomes doable with for(), if(), let() and recursion: 
    
    
    // input : list of numbers
    // output : sorted list of numbers
    function quicksort(arr) = !(len(arr)>0) ? [] : let(
        pivot   = arr[floor(len(arr)/2)],
        lesser  = [ for (y = arr) if (y  < pivot) y ],
        equal   = [ for (y = arr) if (y == pivot) y ],
        greater = [ for (y = arr) if (y  > pivot) y ]
    ) concat(
        quicksort(lesser), equal, quicksort(greater)
    );
    
    // use seed in rands() to get reproducible results
    unsorted = [for (a = rands(0, 10, 6, 3)) ceil(a)];
    echo(unsorted); // ECHO: [6, 1, 8, 9, 3, 2]
    echo(quicksort(unsorted)); // ECHO: [1, 2, 3, 6, 8, 9]
    

#### Selecting elements of a vector

select() performs selection and reordering of elements into a new vector. 
    
    
    function select(vector, indices) = [ for (index = indices) vector[index] ];
       
    vector1 =   [[0,0],[1,1],[2,2],[3,3],[4,4]];
    selector1 = [4,0,3];
    vector2 =   select(vector1,selector1);    // [[4, 4], [0, 0], [3, 3]]
    vector3 =   select(vector1,[0,2,4,4,2,0]);// [[0, 0], [2, 2], [4, 4],[4, 4], [2, 2], [0, 0]]
    // range also works as indices
    vector4 =   select(vector1, [4:-1:0]);    // [[4, 4], [3, 3], [2, 2], [1, 1], [0, 0]]
    

#### Concatenating two vectors

Using indices: 
    
    
    function cat(L1, L2) = [for (i=[0:len(L1)+len(L2)-1]) 
                            i < len(L1)? L1[i] : L2[i-len(L1)]] ;
    
    echo(cat([1,2,3],[4,5])); //concatenates two OpenSCAD lists [1,2,3] and [4,5], giving [1, 2, 3, 4, 5]
    

Without using indices: 
    
    
    function cat(L1, L2) = [for(L=[L1, L2], a=L) a];
    
    echo(cat([1,2,3],[4,5])); //concatenates two OpenSCAD lists [1,2,3] and [4,5], giving [1, 2, 3, 4, 5]
    

## Other Language Features

| **The text in its current form is incomplete.**  
---|---  
  
## Special variables

Special variables provide an alternate means of passing arguments to modules and functions. All user, or OpenSCAD, defined variables starting with a '$' are special variables, similar to special variables in lisp. Modules and function see all outside variables in addition to those passed as arguments or defined internally. 

Currently valid special variable names can only be composed of $ followed by simple characters and underscores [a-zA-Z0-9_] and do not allow high-ascii or unicode characters. 

The value for a regular variable is assigned at compile time and is thus static for all calls. 

Special variables pass along their value from within the scope  (see scope of variables) from which the module or function is called. This means that special variables can potentially have a different value each time a module or function is called. 
    
    
    regular  = "regular global";
    $special = "special global";
    module show() echo("         in show    ", regular,"   ", $special );
    
    echo ("         outside    ", regular,"   ", $special );
              // ECHO: "         outside    ", "regular global", "   ", "special global"
      
    for ( regular = [0:1] ){ echo("in regular loop     ", regular,"   ", $special ); show();}
              // ECHO: "in regular loop     ", 0, "   ", "special global"
              // ECHO: "         in show    ", "regular global", "   ", "special global"
              // ECHO: "in regular loop     ", 1, "   ", "special global"
              // ECHO: "         in show    ", "regular global", "   ", "special global"
    
    for ( $special = [5:6] ){ echo("in special loop     ", regular,"   ", $special ); show();}
              // ECHO: "in special loop     ", "regular global", "   ", 5
              // ECHO: "         in show    ", "regular global", "   ", 5
              // ECHO: "in special loop     ", "regular global", "   ", 6
              // ECHO: "         in show    ", "regular global", "   ", 6
    
    show();
              // ECHO: "         in show    ", "regular global", "   ", "special global"
    

This is useful when multiple arguments need to be passed thru several layers of module calls. 

Several special variables are already defined by OpenSCAD. 

### Circle resolution: $fa, $fs, and $fn 

The $fa, $fs, and $fn special variables control the number of segments used to generate an arc: 

$fa is the minimum angle for a line segment. Even a huge circle does not have more line segments than 360 divided by this number. The default value is 12 (i.e. 30 line segments for a full circle). The minimum allowed value is 0.01. Attempting to set a lower value causes a warning. 

$fs is the minimum size of a line segment. The default value is 2 so very small circles have a smaller number of line segments than specified using $fa. The minimum allowed value is 0.01. Attempting to set a lower value causes a warning. 

$fn is number of line segments and usually has the default value of 0. When this variable has a value greater than zero, the other two variables are ignored, and a full circle is rendered using this number of line segments. 

The higher the number of line segments, the more memory and CPU consumed; large values can bring many systems to their knees. Depending on the design, $fn values, and the corresponding results of $fa & $fs, should be kept small, at least until the design is finalised when it can be increased for the final result. **A $fn over 128 is not recommended** or only for specific circumstances, and below 50 would be advisable for performance. 

You can also use two different values for preview and render 
    
    
         $fn = $preview ? 32 : 64;
    

**TIP:** If you want to create a circle/cylinder/sphere which has an axis aligned integer bounding box (i.e. a bounding box that has integral dimensions, and an integral position) use a value of $fn that is divisible by 4. The circular shape appears as a faceted polygon that is inscribed within the radius or diameter provided. 

When $fa and $fs are used to determine the number of line segments for a circle, then OpenSCAD never uses fewer than 5 line segments. 

This is the C code that calculates the number of line segments in a circle: 
    
    
          int get_line segments_from_r(double r, double fn, double fs, double fa)
          {
                 if (r < GRID_FINE) return 3;
                 if (fn > 0.0) return (int)(fn >= 3 ? fn : 3);
                 return (int)ceil(fmax(fmin(360.0 / fa, r*2*M_PI / fs), 5));
          }
    

Or you can embed this OpenSCAD version in your code to work out what's going on, you need to set r= to your size 
    
    
       echo(n=($fn>0?($fn>=3?$fn:3):ceil(max(min(360/$fa,r*2*PI/$fs),5))),a_based=floor(360/$fa),s_based=floor(r*2*PI/$fs));
    

Spheres are first sliced into as many slices as the number of line segments being used to render a circle of the sphere's radius, and then every slice is rendered into as many line segments as are needed for the slice radius. You might have recognized already that the pole of a sphere is usually a pentagon, because 5 is the minimum value for line segments when calculated from $fa and $fs. 

The number of line segments for a cylinder is determined using the greater of the two radii. 

The method is also used when rendering circles and arcs from DXF files. The variables have no effect when importing STL files. 

You can generate high resolution spheres by resetting the $fX values in the instantiating module: 
    
    
          $fs = 0.01;
          sphere(2);
    

or simply by passing the special variable as parameter: 
    
    
          sphere(2, $fs = 0.01);
    

You can even scale the special variable instead of resetting it: 
    
    
          sphere(2, $fs = $fs * 0.01);
    

### Animation: $t 

[](//en.wikibooks.org/wiki/File:Spring_100x20_in_OpenSCAD.gif)Simple harmonic motion, 20 FPS, 100 steps [](//en.wikibooks.org/wiki/File:Animated_gears_17T_and_31T.gif)Animated gears 17T and 31T

The $t variable is used in "rotate" and "translate" for animation, $t*360 giving complete cycles. To start animation, select **View/animate** and enter values for "FPS" and "Steps". The "Time" field shows the current value of $t as a decimal fraction. 

The value of $t will repeat from 0 through (1 - 1/_Steps_). It never reaches 1 because this would produce a "hitch" in the animation if using it for rotation -- two consecutive frames would be at the same angle. 

There is no variable to distinguish between the cases of animation running at the first frame ($t=0) and animation not running, so make $t=0 your rest position for the model. 

#### Simple harmonic motion

`translate ([0, 0, 10*sin($t*360)])`

`sphere(2);`

gives a sphere that oscillates between -10 and +10 on the Z-axis. 

#### Rotation

`rotate ([0, 0, $t*360])`

`square(5);`

rotates a square around one corner around the Z-axis. To rotate the square about its middle, use: 

`rotate ([0, 0, $t*360])`

`square(5, center=true);`

#### Part-rotation

All parts in an animation complete one cycle of motion in the same time, $t, jump back to zero, and start again. However, the cycles can be given different numbers of steps, to give the illusion of different speeds in the same animation. This can be used to animate meshing gears of different sizes. 

`rotate([0, 0, $t*360/17])`

`gear(teeth=17);`

and 

`rotate([0, 0, -$t*360/31])`

`gear(teeth=31);`

#### Circular orbit

`rotate ([0, 0, $t*360])`

`translate ([10, 0])`

`square(5, center=true);`

#### Circular orbit without rotation

`rotate ([0, 0, $t*360])`

`translate ([9, 0])`

[](//en.wikibooks.org/wiki/File:Elliptical_orbit.gif)Elliptical orbit

`rotate ([0, 0, -$t*360])`

`square(5, center=true);`

#### Elliptical orbit

`translate([10*sin($t*360), 20*cos($t*360)])`

`square(2, center=true);`

Note that with "translate", the object does not rotate. 

#### Elliptical motion

[](//en.wikibooks.org/wiki/File:Elliptical_motion.gif)Elliptical motion

`e=10;`

`rotate([0, 0, $t*360])`

`translate([e, 0])`

`rotate([0, 0, -$t*720])`

`square([2*e, 2], center=true);`

  

If "Dump Pictures" is checked, then images are created in the same directory as the .scad file. The exported PNG files can be turned into a gif via command line: 
    
    
    magick -delay 10 -loop 0 *.png myimage.gif
    

where `-delay 10` is the duration of each frame in milliseconds, and `-loop 0` specifies the number of loops (0 = loop forever). 

The `magick` command is part of ImageMagick, which can be installed on Linux, macOS, and Windows. Additional parameters are possible for cropping and scaling. 

### Viewport: $vpr, $vpt, $vpf and $vpd 

These contain the current viewport rotation and translation and camera distance - at the time of doing the rendering. Moving the viewport does not update them. During an animation they are updated for each frame. 

  * $vpr shows rotation
  * $vpt shows translation (i.e. won't be affected by rotate and zoom)
  * $vpf shows the FOV (Field of View) of the view [Note: Requires version 2021.01]
  * $vpd shows the camera distance [Note: Requires version 2015.03]

Example 
    
    
     cube([10, 10, $vpr[0] / 10]);
    

which makes the cube change size based on the view angle, if an animation loop is active (which does not need to use the $t variable) 

You can also make bits of a complex model vanish as you change the view. 

All four variables are writable, but only assignments at the top-level of the main file has an effect on the viewport. [Note: Requires version 2015.03] 

Example 
    
    
     $vpr = [0, 0, $t * 360];
    

which allows a simple 360 degree rotation around the Z axis in animation mode. 

The menu command _Edit - Paste Viewport Rotation/Translation_ copies the current value of the viewport, but not the current $vpr or $vpt. 

#### How to impose a view at first start?

You can detect the Openscad opening as it always have the same rotation vector [55,0,25] and then impose your own viewport values. As soon as you change the view, this vector will change and nothing will be imposed next time. 

Example: 
    
    
    firstview=$vpr==[55,0,25]; //Detect that we just started OpenScad
    //Camera distance
    $vpd=firstview?8200:$vpd;
    //Camera translation 
    $vpt=firstview?[160,-30,320]:$vpt; 
    //Camera rotation
    $vpr=firstview?[80,0,250]:$vpr;
    

#### To know your current viewport, you can create a small module for your own library
    
    
    module echo_camera () { // Echo camera variables on console
      if($preview) {
        echo("Camera distance: ",$vpd); 
        echo("Camera translation vector: ",$vpt);  
        echo("Camera rotation vector: ",$vpr);
      }
    }
    

### Execution mode: $preview 

[Note: Requires version 2019.05] 

$preview is true, when in OpenCSG preview (F5). $preview is false, when in render (F6). 

This can, for example, be used to reduce detail during preview to save time, without losing detail in the final rendered result: 
    
    
    $fn = $preview ? 12 : 72;
    sphere(r = 1);
    

Note that the render module does not affect $preview: 
    
    
    render(){
        $fn = $preview ? 12 : 72;
        sphere(r = 1);
    }
    

Another use could be to make the preview show an assembly view and the render generate just the printed parts laid out for printing. 

If printed parts need extra features that are removed post printing, for example support for suspended holes, then the preview can omit these to show the finished part after post processing. 

When OpenSCAD is run from the command line $preview is only true when generating a PNG image with OpenCSG. It is false when generating STL, DXF and SVG files with CGAL. It is also false when generating CSG and ECHO files. This may or may not be what you want, but you can always override it on the command line like any other variable with the -D option. 

## Echo module 

The echo() module prints the contents to the compilation window (aka Console). Useful for debugging code. Also see the String function [str()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/String_Functions#str "OpenSCAD User Manual/String Functions"). 

Numeric values are rounded to 5 significant digits. 

It can be handy to use 'variable=variable' as the expression to easily label the variables, see the example below. 

**Usage examples:**
    
    
     my_h=50;
     my_r=100;
     echo("This is a cylinder with h=", my_h, " and r=", my_r);
     echo(my_h=my_h,my_r=my_r); // shortcut
     cylinder(h=my_h, r=my_r);
    

Shows in the Console as 
    
    
    ECHO: "This is a cylinder with h=", 50, " and r=", 100
    ECHO: my_h = 50, my_r = 100
    

Note that the output will not have the extra double quotes and commas if converted to a string using str(). 

### Rounding examples

An example for the rounding: 
    
    
    a=1.0;
    b=1.000002;
    echo(a);
    echo(b);
    
    if(a==b){ //while echoed the same, the values are still distinct 
        echo ("a==b");
    }else if(a>b){
        echo ("a>b");
    }else if(a<b){
        echo ("a<b");
    }else{
        echo ("???");
    }
    

Shows in the Console as 
    
    
    ECHO: 1
    ECHO: 1
    ECHO: "a<b"
    

### Small and large Numbers
    
    
    c=1000002;
    d=0.000002;
    echo(c); //1e+06
    echo(d); //2e-06
    

### HTML

HTML output is not officially supported, however depending on the OpenSCAD version, some HTML tags were rendered in the console window. 

## Echo function

[Note: Requires version 2019.05] 

Echo can be used in expression context to print information while the function/expression is evaluated. The output is generated before the expression evaluation to allow debugging of recursive functions. 

**Example**
    
    
     a = 3; b = 5;
     
     // echo() prints values before evaluating the expression
     r1 = echo(a, b) a * b; // ECHO: 3, 5
     
     // using let it's still easy to output the result
     r2 = let(r = 2 * a * b) echo(r) r; // ECHO: 30
     
     // use echo statement for showing results 
     echo(r1, r2); // ECHO: 15, 30
    

A more complex example shows how echo() can be used in both descending and ascending path of a recursive function. The result() helper function is a simple way to output the value of an expression after evaluation. 

**Example printing both input values and result of recursive sum()**
    
    
     v = [4, 7, 9, 12];
     function result(x) = echo(result = x) x;
     function sum(x, i = 0) = echo(str("x[", i, "]=", x[i])) result(len(x) > i ? x[i] + sum(x, i + 1) : 0);
     echo("sum(v) = ", sum(v));
     
     // ECHO: "x[0]=4"
     // ECHO: "x[1]=7"
     // ECHO: "x[2]=9"
     // ECHO: "x[3]=12"
     // ECHO: "x[4]=undef"
     // ECHO: result = 0
     // ECHO: result = 12
     // ECHO: result = 21
     // ECHO: result = 28
     // ECHO: result = 32
     // ECHO: "sum(v) = ", 32
    

## render

[](//en.wikibooks.org/wiki/File:Screenshot_Render_Example_Wikibooks.png)example in preview [](//en.wikibooks.org/wiki/File:Screenshot_OpenSCAD_Edge_Render.png)render() effects show edges

Forces the generation of a mesh even in preview mode. 

This is useful in certain situations where preview has trouble, e.g.: 

  * When the subassembly becomes complex and pan/rotate/zoom get slow; the first run will be slower but then pan/rotate/zoom will be faster.
  * Can help with convexity-related artifacts, though you still need to specify convexity on the `render()` itself - See [OpenSCAD User Manual/FAQ#Why are some parts (e.g. holes) of the model not rendered correctly?](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/FAQ#Why_are_some_parts_\(e.g._holes\)_of_the_model_not_rendered_correctly? "OpenSCAD User Manual/FAQ")
  * When you want to move the camera inside part of the model (including invisible parts used in `difference()` or `intersection()` \- See [OpenSCAD User Manual/FAQ#Why_does_difference_(or_intersection)_sometimes_not_work_in_preview?](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/FAQ#Why_does_difference_\(or_intersection\)_sometimes_not_work_in_preview? "OpenSCAD User Manual/FAQ")
  * To avoid Z-fighting - See [OpenSCAD User Manual/FAQ#What_are_those_strange_flickering_artifacts_in_the_preview?](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/FAQ#What_are_those_strange_flickering_artifacts_in_the_preview? "OpenSCAD User Manual/FAQ")

**Usage examples:** _(Needs description)_
    
    
    render(convexity = 2) difference() {
     cube([20, 20, 150], center = true);
     translate([-10, -10, 0])
      cylinder(h = 80, r = 10, center = true);
     translate([-10, -10, +40])
      sphere(r = 10);
     translate([-10, -10, -40])
      sphere(r = 10);
    }
    

## surface

Surface reads [Heightmap](https://en.wikipedia.org/wiki/Heightmap "w:Heightmap") information from text or image files. 

**Parameters**

file
    String. The path to the file containing the heightmap data.

center
    Boolean. This determines the positioning of the generated object. If true, object is centered in X- and Y-axis. Otherwise, the object is placed in the positive quadrant. Defaults to false.

invert
    Boolean. Inverts how the color values of imported images are translated into height values. This has no effect when importing text data files. Defaults to false.: The geometry that results from using this parameter is positioned with its top in the z = 0 plane. A thin "footprint" layer, one unit thick, is added automatically just below the height map.:: [Note: Requires version 2015.03]

convexity
    Integer. The convexity parameter specifies the maximum number of front sides (back sides) a ray intersecting the object might penetrate. This parameter is only needed for correctly displaying the object in OpenCSG preview mode and has no effect on the final rendering.

### Text file format

The format for text based height maps is a matrix of numbers which represent the heights for specific points. Rows are mapped in Y-axis direction, columns in X axis direction, with one unit increment between adjacent rows and columns. The numbers must be separated by spaces or tabs. Empty lines and lines starting with a # character are ignored. 

### Images

[Note: Requires version 2015.03] 

Currently only PNG images are supported. Alpha channel information of the image is ignored and the height for the pixel is determined by converting the color value to [Grayscale](https://en.wikipedia.org/wiki/Grayscale "w:Grayscale") using the linear luminance for the sRGB color space (Y = 0.2126R + 0.7152G + 0.0722B). The gray scale values are scaled to be in the range 0 to 100. 

A thin "footprint" layer, one unit thick, is added automatically just below the height map. 

### Examples

**Example 1:**
    
    
    // OpenSCAD Script for Solar Panel Mounting Structure
    // Based on the provided blueprints.
    
    // --- KEY MEASUREMENTS (All in MM) ---
    
    // Bay Dimensions
    bay_length = 402; // Spacing between each row of posts (isometric view)
    structure_width = 942; // Distance between posts at the front (front elevation)
    num_bays = 5; // Assumed 5 bays as in isometric view
    
    // Post and Concrete Base Dimensions
    post_section_w = 80; // 80mm
    post_section_h = 80; // 80mm
    post_height_from_concrete = 233; // From concrete to rafter bottom
    concrete_base_w = 60; // 60x60mm
    concrete_base_height = 120; // 120mm
    
    // Rafter Dimensions
    rafter_section_w = 160; // 160mm
    rafter_section_h = 80; // 80mm
    rafter_total_width = 950; // Total width of rafter section
    
    // Purlin Dimensions (Z-Purlin)
    purlin_w = 152.4; // 6 inches = 152.4mm
    purlin_h = 76.2; // 3 inches = 76.2mm
    num_purlins_per_bay = 4; // Sample number of purlins per bay
    
    // Solar Panel Dimensions
    panel_length = 130; // 130mm (From front elevation text: "130 X 238 X 56")
    panel_width = 238; // 238mm
    panel_thickness = 56; // 56mm
    panel_spacing_front = 120; // Spacing between panels at the front
    panel_spacing_bay = 55; // Spacing from side
    num_panels_per_bay_front = 4; // Number of panels arrayed across bay width
    
    // Bracing (Cross bracing in isometric view)
    bracing_section_w = 60;
    bracing_section_h = 40;
    
    // --- STRUCTURE CONSTRUCTION ---
    
    // Concrete Bases and Posts
    module concrete_and_posts() {
        color("gray")
        for (i = [0 : num_bays]) {
            for (j = [0 : 1]) {
                translate([i * bay_length, j * structure_width - post_section_w/2, 0])
                    cube([concrete_base_w, concrete_base_w, concrete_base_height]);
                
                translate([i * bay_length + (concrete_base_w - post_section_w)/2, j * structure_width - post_section_w/2, concrete_base_height])
                    cube([post_section_w, post_section_h, post_height_from_concrete]);
            }
        }
    }
    
    // Rafters
    module rafters() {
        color("blue")
        for (i = [0 : num_bays]) {
            translate([i * bay_length + (concrete_base_w - rafter_section_w)/2, -rafter_section_w/2, concrete_base_height + post_height_from_concrete])
                cube([rafter_total_width, rafter_section_w, rafter_section_h]);
        }
    }
    
    // Purlins (Z-purlins are shown as boxes for visualization)
    module purlins() {
        color("cyan")
        for (i = [0 : num_bays - 1]) {
            for (j = [0 : num_purlins_per_bay - 1]) {
                translate([i * bay_length + bay_length/num_purlins_per_bay + j * (bay_length/num_purlins_per_bay) - purlin_h/2, 0, concrete_base_height + post_height_from_concrete + rafter_section_h])
                    cube([purlin_h, structure_width, purlin_w]);
            }
        }
    }
    
    // Solar Panels (A single array over the first bay for layout visualization)
    module solar_panels() {
        color("silver")
        translate([0, 0, concrete_base_height + post_height_from_concrete + rafter_section_h + purlin_w])
        for (i = [0 : 0]) { // Single bay only to show front view spacing
            for (j = [0 : num_panels_per_bay_front - 1]) {
                translate([panel_spacing_bay, panel_spacing_front * j, 0])
                    cube([panel_length, panel_width, panel_thickness]);
            }
        }
    }
    
    // Bracing (Cross bracing)
    module bracing() {
        color("yellow")
        for (i = [0 : num_bays - 1]) {
            for (j = [0 : 1]) {
                // Knee brace detail
                translate([i * bay_length + 10, j * structure_width - post_section_w/2 + post_section_w + 10, concrete_base_height + post_height_from_concrete - 100])
                    rotate([0, -45, 0])
                        cube([bracing_section_w, bracing_section_h, 150]);
                
                // Cross brace detail
                translate([i * bay_length + bay_length/2, j * structure_width - post_section_w/2 + post_section_w, concrete_base_height + post_height_from_concrete])
                    rotate([0, 45, 0])
                        cube([bracing_section_w, bracing_section_h, structure_width/2]);
            }
        }
    }
    
    // --- RENDERING ---
    
    concrete_and_posts();
    rafters();
    purlins();
    solar_panels(); // Note: Panels are based on front-view spacing
    bracing(); // Cross-bracing for stability
    
    // A note about the typo mentioned in the memo:
    // NOTE: Check for the typographical error in Item #2 list. The text "Posheng Galvanized Steel" should be read as "Post Galvanized Steel".
    

  

  

Result: 

[](//en.wikibooks.org/wiki/File:Openscad_surface_example_x1.png)

  
**Example 2**
    
    
    // example010.dat generated using octave or matlab:
    d = (sin(1:0.2:10)' * cos(1:0.2:10)) * 10;
    save("-ascii", "example010.dat", "d");
    
    
    
    //original surface
    surface(file = "example010.dat", center = true, convexity = 5);
    //rotated surface
    translate(v = [70, 0, 0]) rotate(45, [0, 0, 1]) surface(file = "example010.dat", center = true, convexity = 5);
    
    //intersection
    translate(v = [35, 60, 0])
    intersection() {
        surface(file = "example010.dat", center = true, convexity = 5);
        rotate(45, [0, 0, 1]) surface(file = "example010.dat", center = true, convexity = 5);
    }
    

[](//en.wikibooks.org/wiki/File:Surface_example_2_new.png)

  
**Example 3:**

[Note: Requires version 2015.03] 
    
    
    // Example 3a
    scale([1, 1, 0.1])
      surface(file = "smiley.png", center = true);
    
    
    
    // Example 3b
    scale([1, 1, 0.1])
      surface(file = "smiley.png", center = true, invert = true);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_surface_example_input_image.png)

Input image

[](//en.wikibooks.org/wiki/File:OpenSCAD_surface_example.png)

Example 3a: surface(invert = false)

[](//en.wikibooks.org/wiki/File:OpenSCAD_surface_example_\(inverted\).png)

Example 3b: surface (invert = true)

Example 3: Using surface() with a PNG image as heightmap input.

**Example 4:**

[Note: Requires version 2015.03] 
    
    
    // Example 4
    surface(file = "BRGY-Grey.png", center = true, invert = false);
    

  * [](//en.wikibooks.org/wiki/File:BRGY-Grey.png "PNG Test File")

PNG Test File

  * [](//en.wikibooks.org/wiki/File:BRGY-Grey-3D.png "3D Surface")

3D Surface

## search

The search() function is a general-purpose function to find one or more (or all) occurrences of a value or list of values in a vector, string or more complex list-of-list construct. 

### Search usage

    search( _match_value_ , _string_or_vector_ [, _num_returns_per_match_ [, _index_col_num_ ] ] );

### Search arguments

  * **match_value**

    

  * Can be a single string value. Search loops over the characters in the string and searches for each one in the second argument. The second argument must be a string or a list of lists (this second case is not recommended). The search function does **not** search for substrings.
  * Can be a single numerical value.
  * Can be a list of values. The search function searches for each item on the list.
  * To search for a list or a full string give the list or string as a single element list such as ["abc"] to search for the string "abc" (See **Example 9**) or [[6,7,8]] to search for the list [6,7,8]. Without the extra brackets, search looks separately for each item in the list.
  * If match_value is boolean then search returns undef.

  * **string_or_vector**

    

  * The string or vector to search for matches.
  * If **match_value** is a string then this should be a string and the string is searched for individual character matches to the characters in **match_value**
  * If this is a list of lists, v=[[a0,a1,a2...],[b0,b1,b2,...],[c0,c1,c2,...],...] then search looks only at one index position of the sublists. By default this is position 0, so the search looks only at a0, b0, c0, etc. The **index_col_num** parameter changes which index is searched.
  * If **match_value** is a string and this parameter is a list of lists then the characters of the string are tested against the appropriate index entry in the list of lists. However, if any characters fail to find a match a warning message is printed and that return value is excluded from the output (if **num_returns_per_match** is 1). This means that the length of the output is unpredictable.

  * **num_returns_per_match** (default: 1)

    

  * By default, search only looks for one match per element of match_value to return as a list of indices
  * If num_returns_per_match > 1, search returns a list of lists of up to num_returns_per_match index values for each element of match_value.

    

  * See **Example 8** below.

  * If num_returns_per_match = 0, search returns a list of lists of **all** matching index values for each element of match_value.

    

  * See **Example 6** below.

  * **index_col_num** (default: 0)

    

  * As noted above, when searching a list of lists, search looks only at one index position of each sublist. That index position is specified by **index_col_num**.
  * See **Example 5** below for a simple usage example.

### Search usage examples

    See **example023.scad** included with OpenSCAD for a renderable example.

#### Index values return as list

Example  | Code  | Result   
---|---|---  
1  |  `search("a","abcdabcd");` |  [0]   
2  |  `search("e","abcdabcd");` |  []   
3  |  `search("a","abcdabcd",0);` |  [[0,4]]   
4  |  `data=[ ["a",1],["b",2],["c",3],["d",4],["a",5],["b",6],["c",7],["d",8],["e",9] ];` `search("a", data, _num_returns_per_match_ =0);` |  [[0,4]] (see also Example 6 below)   
  
#### Search on different column; return Index values

**Example 5:**
    
    
     data= [ ["a",1],["b",2],["c",3],["d",4],["a",5],["b",6],["c",7],["d",8],["e",3] ];
     echo(search(3, data));    // Searches index 0, so it doesn't find anything
     echo(search(3, data, _num_returns_per_match_ =0, _index_col_num_ =1));
    

Outputs: 
    
    
     ECHO: []
     ECHO: [2, 8]
    

#### Search on list of values

**Example 6: Return all matches per search vector element.**
    
    
     data= [ ["a",1],["b",2],["c",3],["d",4],["a",5],["b",6],["c",7],["d",8],["e",9] ];
     search("abc", data, num_returns_per_match=0);
    

Returns: 
    
    
       [[0,4],[1,5],[2,6]]
    

**Example 7: Return first match per search vector element; special case return vector.**
    
    
     data= [ ["a",1],["b",2],["c",3],["d",4],["a",5],["b",6],["c",7],["d",8],["e",9] ];
     search("abc", data, num_returns_per_match=1);
    

Returns: 
    
    
       [0,1,2]
    

**Example 8: Return first two matches per search vector element; vector of vectors.**
    
    
     data= [ ["a",1],["b",2],["c",3],["d",4],["a",5],["b",6],["c",7],["d",8],["e",9] ];
     search("abce", data, num_returns_per_match=2);
    

Returns: 
    
    
     [[0,4],[1,5],[2,6],[8]]
    

#### Search on list of strings

**Example 9:**
    
    
     lTable2=[ ["cat",1],["b",2],["c",3],["dog",4],["a",5],["b",6],["c",7],["d",8],["e",9],["apple",10],["a",11] ];
     lSearch2=["b","zzz","a","c","apple","dog"];
     l2=search(lSearch2,lTable2);
     echo(str("Default list string search (",lSearch2,"): ",l2));
    

Returns 
    
    
     ECHO: "Default list string search (["b", "zzz", "a", "c", "apple", "dog"]): [1, [], 4, 2, 9, 3]"
    

#### Getting the right results
    
    
    // workout which vectors get the results
    v=[ ["O",2],["p",3],["e",9],["n",4],["S",5],["C",6],["A",7],["D",8] ];
    //
    echo(v[0]);					// -> ["O",2]
    echo(v[1]);                                     // -> ["p",3]
    echo(v[1][0],v[1][1]);                          // -> "p",3
    echo(search("p",v));                            // find "p" -> [1]
    echo(search("p",v)[0]);                         // -> 1
    echo(search(9,v,0,1));                          // find  9  -> [2] 
    echo(v[search(9,v,0,1)[0]]);                    // -> ["e",9]
    echo(v[search(9,v,0,1)[0]][0]);                 // -> "e"
    echo(v[search(9,v,0,1)[0]][1]);                 // -> 9
    echo(v[search("p",v,1,0)[0]][1]);               // -> 3
    echo(v[search("p",v,1,0)[0]][0]);               // -> "p"
    echo(v[search("d",v,1,0)[0]][0]);               // "d" not found -> undef
    echo(v[search("D",v,1,0)[0]][1]);               // -> 8
    

## OpenSCAD version 

version() and version_num() returns the OpenSCAD version number. 

  * The version() function returns the OpenSCAD version as a vector of three numbers, e.g. [2011, 9, 23]
  * The version_num() function returns the OpenSCAD version as a number, e.g. 20110923

## parent_module(n) and $parent_modules

$parent_modules contains the number of modules in the instantiation stack. parent_module(i) returns the name of the module i levels above the current module in the instantiation stack. The stack is independent of where the modules are defined. It's where they're instantiated that counts. This can, for example, be used to build a BOM (Bill Of Material). 

Example: 
    
    
     module top() {
       children();
     }
     module middle() {
       children();
     }
     top() middle() echo(parent_module(0)); // prints "middle"
     top() middle() echo(parent_module(1)); // prints "top"
    

## assert

[Note: Requires version 2019.05] 

_see also[Assertion (software development)](https://en.wikipedia.org/wiki/Assertion_\(software_development\) "w:Assertion \(software development\)")_

Assert evaluates a logical expression. If the expression evaluates to false, the generation of the preview/render is stopped, and an error condition is reported via the console. The report consists of a string representation of the expression and an additional string (optional) that is specified in the assert command. 
    
    
     assert(condition);
     assert(condition, message);
    

**Parameters**

condition
    Expression. The expression to be evaluated as check for the assertion.

message
    String. Optional message to be output in case the assertion failed.

### Example

The simplest example is a simple `assert(false);`, e.g. in a file named `assert_example1.scad`. 
    
    
    cube();
    assert(false);
    sphere();
      
    // ERROR: Assertion 'false' failed in file assert_example1.scad, line 2
    

This example has little use, but the simple `assert(false);` can be used in code sections that should be unreachable. 

### Checking parameters

A useful example is checking the validity of input parameters: 
    
    
    module row(cnt = 3){
        // Count has to be a positive integer greater 0
        assert(cnt > 0);
        for (i = [1 : cnt]) {
            translate([i * 2, 0, 0]) sphere();
        }
    }
    
    row(0);
    
    // ERROR: Assertion '(cnt > 0)' failed in file assert_example2.scad, line 3
    

### Adding message

When writing a library, it could be useful to output additional information to the user in case of an failed assertion. 
    
    
    module row(cnt = 3){
        assert(cnt > 0, "Count has to be a positive integer greater 0");
        for(i = [1 : cnt]) {
            translate([i * 2, 0, 0]) sphere();
        }
    }
    
    row(0);
    
    // ERROR: Assertion '(cnt > 0)': "Count has to be a positive integer greater 0" failed in file assert_example3.scad, line 2
    

### Using assertions in function

Assert returns its children, so when using it in a function you can write 
    
    
    function f(a, b) =
        assert(a < 0, "wrong a") // assert input
        assert(b > 0, "wrong b") // assert input
        let (c = a + b) // derive a new value from input
        assert(c != 0, "wrong c") // assert derived value
        a * b; // calculate
    

# Chapter 7 -- User-Defined Functions and Modules

OpenSCAD User Manual/The OpenSCAD Language Users can extend the language by defining their own **functions** and **modules**. This allows grouping portions of script for easy reuse with different values. Well chosen names also help document your script. 

**Functions** return values. 

**Modules** perform actions, but do not return values. 

OpenSCAD calculates the value of variables at compile-time, not run-time. The last variable assignment within a scope applies everywhere in that scope. It also applies to any inner scopes, or children, thereof. See [Scope of variables](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Scope_of_variables "OpenSCAD User Manual/General") for more details. It may be helpful to think of them as override-able constants rather than as variables. 

For functions and modules, OpenSCAD makes copies of pertinent portions of the script for each use. Each copy has its own scope, which contains fixed values for variables and expressions unique to that instance. 

The name of functions and modules is case sensitive, therefore **test()** and **TEST()** refer to different functions/modules. 

## Scope

Modules and functions can be defined within a module definition, where they are visible only in the scope of that module. 

For example 

[](//en.wikibooks.org/wiki/File:Parabola_Openscad_plot.jpg)
    
    
    function parabola(f,x) = ( 1/(4*f) ) * x*x; 
    module plotParabola(f,wide,steps=1) {
      function y(x) = parabola(f,x);
      module plot(x,y) {
        translate([x,y])
          circle(1,$fn=12);
      }
      xAxis=[-wide/2:steps:wide/2];
      for (x=xAxis) 
        plot(x, y(x));
    }
    color("red")  plotParabola(10, 100, 5);
    color("blue") plotParabola(4,  60,  2);
    

The function y() and module plot() cannot be called in the global scope. 

## Functions

Functions operate on values to calculate and return new values. 

function definition
    
    
    function name ( parameters ) = value ;
    

name
    Your name for this function. A meaningful name is helpful later. Currently valid names can only be composed of simple characters and underscores [a-zA-Z0-9_] and do not allow high-ascii or unicode characters.
parameters
    Zero or more arguments. Parameters can be assigned default values, to use in case they are omitted in the call. Parameter names are local and do not conflict with external variables of the same name.
value
    an expression that calculates a value. This value can be a vector.

### Function use

When used, functions are treated as values, and do not themselves end with a semicolon `;`. 
    
    
    // example 1
        
    function func0() = 5;
    function func1(x=3) = 2*x+1;
    function func2() = [1,2,3,4];
    function func3(y=7) = (y==7) ? 5 : 2 ;
    function func4(p0,p1,p2,p3) = [p0,p1,p2,p3];
        
    echo(func0());            // 5
    a =   func1();            // 7
    b =   func1(5);           // 11
    echo(func2());            // [1, 2, 3, 4]
    echo(func3(2), func3());  // 2, 5
       
    z = func4(func0(), func1(), func2(), func3());
    //  [5, 7, [1, 2, 3, 4], 5]
       
    translate([0, -4*func0(), 0])
      cube([func0(), 2*func0(), func0()]);
    // same as translate([0,-20,0]) cube([5,10,5]);
    
    
    
    // example 2  creates for() range to give desired no of steps to cover range
      
    function steps(start, no_steps, end) =
      [start : (end-start)/(no_steps-1) : end];
      
    echo(steps(10, 3, 5));                // [10 : -2.5 : 5]
    for (i = steps(10, 3, 5))  echo(i);   //  10 7.5 5
      
    echo(steps(10, 3, 15));               // [10 : 2.5 : 15]
    for (i = steps(10, 3, 15)) echo(i);   // 10 12.5 15
      
    echo(steps(0, 5, 5));                // [0 : 1.25 : 5]
    for (i = steps(0, 5, 5))   echo(i);  // 0 1.25 2.5 3.75 5
    

[](//en.wikibooks.org/wiki/File:OpenScad_func_ex1_Rhomboid.jpg)Example 3
    
    
    // example 3     rectangle with top pushed over, keeping same y
      
    function rhomboid(x=1, y=1, angle=90)
      = [[0,0],[x,0],
        [x+x*cos(angle)/sin(angle),y],
        [x*cos(angle)/sin(angle),y]];
        
    echo (v1); v1 = rhomboid(10,10,35);  // [[0, 0], 
                                         // [10, 0], 
                                         // [24.2815, 10],
                                         // [14.2815, 10]]
    polygon(v1);
    polygon(rhomboid(10,10,35));         // alternate
    
    
    
    //performing the same action with a module
       
    module parallelogram(x=1,y=1,angle=90)
        {polygon([[0,0],[x,0],
                  [x+x*cos(angle)/sin(angle),y],
                  [x*cos(angle)/sin(angle),y]]);};
      
    parallelogram(10,10,35);
    

You can also use the [**let** statement](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Mathematical_Functions#let "OpenSCAD User Manual/Mathematical Functions") to create variables in a function: 
    
    
    function get_square_triangle_perimeter(p1, p2) =
      let (hypotenuse = sqrt(p1*p1+p2*p2))
        p1 + p2 + hypotenuse;
    

It can be used to store values in recursive functions. See the [wikipedia page](https://en.wikipedia.org/wiki/let_expression "wikipedia:let expression") for more information on the general concept. 

### Recursive functions

[Recursive](https://en.wikipedia.org/wiki/recursion_\(computer_science\) "w:recursion \(computer science\)") function calls are supported. Using the Conditional Operator "... **?** ... **:** ... ", it is possible to ensure the recursion is terminated. 
    
    
    // recursion example: add all integers up to n
    function add_up_to(n) = ( n==0 ? 
                                     0 : 
                                     n + add_up_to(n-1) );
    

There is a built-in recursion limit to prevent an application crash (a few thousands). If the limit is hit, you get an error like: ERROR: Recursion detected calling function ... . 

For any [tail-recursive](https://en.wikipedia.org/wiki/Tail_call "w:Tail call") function that calls itself, OpenSCAD is able to eliminate internally the recursion transforming it in an iterative loop. 

The previous example code is not tail recursion, as the binary '+' can only execute when both its operand values are available. Its execution will therefore occur after the recursive call 
    
    
    add_up_to(n-1)

has generated its second operand value. 

However, the following is entitled to tail-recursion elimination: 
    
    
    // tail-recursion elimination example: add all integers up to n
    function add_up_to(n, sum=0) =
        n==0 ?
            sum :
            add_up_to(n-1, sum+n);
     
    echo(sum=add_up_to(100000));
    // ECHO: sum = 5.00005e+009
    

Tail-recursion elimination allows much higher recursion limits (up to 1000000). 

### Function Literals

[Note: Requires version 2021.01] 

[Function literals](https://en.wikipedia.org/wiki/Anonymous_function "w:Anonymous function") are expressions that define functions, other names for this are lambdas or closures. 

    **function literal**
    
    
    function (x) x + x
    

Function literals can be assigned to variables and passed around like any value. Calling the function uses the normal function call syntax with parenthesis. 
    
    
    func = function (x) x * x;
    echo(func(5)); // ECHO: 25
    

It's possible to define functions that return functions. Unbound variables are captured by lexical scope. 
    
    
    a = 1;
    selector = function (which)
                 which == "add"
                 ? function (x) x + x + a
                 : function (x) x * x + a;
                 
    echo(selector("add"));     // ECHO: function(x) ((x + x) + a)
    echo(selector("add")(5));  // ECHO: 11
    
    echo(selector("mul"));     // ECHO: function(x) ((x * x) + a)
    echo(selector("mul")(5));  // ECHO: 26
    

### Overwriting built-in functions

It is possible to overwrite the built-in functions. Note that definitions are handled first, so the evaluation does indeed return `true` for both `echo()` calls as those are evaluated in a later processing step. 

Source Code  | Console output   
---|---  
      
    
    echo (sin(1));
    function sin(x) = true;
    echo (sin(1));
    

| 
    
    
    Compiling design (CSG Tree generation)...
    ECHO: true
    ECHO: true
    Compiling design (CSG Products generation)...
      
  
## Modules

Modules can be used to define objects or, using `children()`, define operators. Once defined, modules are temporarily added to the language. 

module definition
    
    
    module name ( parameters ) { actions }
    

name
    Your name for this module. Try to pick something meaningful. Currently, valid names can only be composed of simple characters and underscores [a-zA-Z0-9_] and do not allow high-ASCII or Unicode characters.
parameters
    Zero or more arguments. Parameters may be assigned default values, to use in case they are omitted in the call. Parameter names are local and do not conflict with external variables of the same name.
actions
    Nearly any statement valid outside a module can be included within a module. This includes the definition of functions and other modules. Such functions and modules can be called only from within the enclosing module.

Variables can be assigned, but their scope is limited to within each individual use of the module. There is no mechanism in OpenSCAD for modules to return values to the outside. See [Scope of variables](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Scope_of_variables "OpenSCAD User Manual/General") for more details. 

### Object modules

Object modules use one or more primitives, with associated operators, to define new objects. 

In use, object modules are actions ending with a semi-colon ';'. 
    
    
    name ( parameter values );
    

[](//en.wikibooks.org/wiki/File:OpenScad_Module_ex1_Color_bar.jpg)Color bar
    
    
    //example 1
       
    translate([-30,-20,0])
       ShowColorBars(Expense);
       
    ColorBreak=[[0,""],
               [20,"lime"],  // upper limit of color range
               [40,"greenyellow"],
               [60,"yellow"],
               [75,"LightCoral"],
               [200,"red"]];
    Expense=[16,20,25,85,52,63,45];
       
    module ColorBar(value,period,range){  // 1 color on 1 bar
       RangeHi = ColorBreak[range][0];
       RangeLo = ColorBreak[range-1][0];
       color( ColorBreak[range][1] ) 
       translate([10*period,0,RangeLo])
          if (value > RangeHi)      cube([5,2,RangeHi-RangeLo]);
          else if (value > RangeLo) cube([5,2,value-RangeLo]);
      }  
    module ShowColorBars(values){
        for (month = [0:len(values)-1], range = [1:len(ColorBreak)-1])
          ColorBar(values[month],month,range);
    }
    

[](//en.wikibooks.org/wiki/File:OpenScad_module_ex2_House.jpg)House
    
    
    //example 2
    module house(roof="flat",paint=[1,0,0]) {
       color(paint)
       if(roof=="flat") { translate([0,-1,0]) cube(); }
       else if(roof=="pitched") {
         rotate([90,0,0]) linear_extrude(height=1)
         polygon(points=[[0,0],[0,1],[0.5,1.5],[1,1],[1,0]]); }
       else if(roof=="domical") {
         translate([0,-1,0]){
           translate([0.5,0.5,1]) sphere(r=0.5,$fn=20); cube(); }
    } }
    
                       house();
    translate([2,0,0]) house("pitched");
    translate([4,0,0]) house("domical",[0,1,0]);
    translate([6,0,0]) house(roof="pitched",paint=[0,0,1]);
    translate([0,3,0]) house(paint=[0,0,0],roof="pitched");
    translate([2,3,0]) house(roof="domical");
    translate([4,3,0]) house(paint=[0,0.5,0.5]);
    
    
    
    //example 3
       
    element_data = [[0,"","",0],  // must be in order
        [1,"Hydrogen","H",1.008],   // indexed via atomic number
        [2,"Helium",  "He",4.003]   // redundant atomic number to preserve your sanity later
    ];
       
    Hydrogen = 1;
    Helium   = 2;
          
    module coaster(atomic_number){
        element     = element_data[atomic_number][1];
        symbol      = element_data[atomic_number][2];
        atomic_mass = element_data[atomic_number][3];
        //rest of script
    }
    

### Operator modules

#### Children

Use of children() allows modules to act as operators applied to any or all of the objects within this module instantiation. In use, operator modules do not end with a semi-colon. 
    
    
    name ( parameter values ){scope of operator}
    

Basicly the children() command is used to apply modifications to objects that are focused by a scope: 
    
    
     module myModification() { rotate([0,45,0]) children(); } 
     
     myModification()                 // The modification
     {                                // Begin focus
       cylinder(10,4,4);              // First child
       cube([20,2,2], true);          // Second child
     }                                // End focus
    

  
Objects are indexed via integers from 0 to $children-1. OpenSCAD sets $children to the total number of objects within the scope. Objects grouped into a sub scope are treated as one child. See example of separate children below and [Scope of variables](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Scope_of_variables "OpenSCAD User Manual/General"). Note that `children()`, `echo()` and empty block statements (including `if`s) count as `$children` objects, even if no geometry is present (as of v2017.12.23). 
    
    
     children();                         all children
     children(index);                    value or variable to select one child
     children([start : step : end]);     select from start to end incremented by step
     children([start : end]);            step defaults to 1 or -1
     children([vector]);                 selection of several children
    

**Deprecated child() module**

Up to release 2013.06 the now deprecated `child()` module was used instead. This can be translated to the new children() according to the table: 

up to 2013.06 | 2014.03 and later   
---|---  
child() | children(0)   
child(x) | children(x)   
for (a = [0:$children-1]) child(a) | children([0:$children-1])   
[](//en.wikibooks.org/wiki/File:OpenSCAD_Manual_Modules_Module_move.jpg)Use all children

_Examples_
    
    
    //Use all children
        
    module move(x=0,y=0,z=0,rx=0,ry=0,rz=0)
    { translate([x,y,z])rotate([rx,ry,rz]) children(); }
       
    move(10)           cube(10,true);
    move(-10)          cube(10,true);
    move(z=7.07, ry=45)cube(10,true);
    move(z=-7.07,ry=45)cube(10,true);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Manual_Modules_Module_lineuo.jpg)Use only the first child, multiple times
    
    
    //Use only the first child, multiple times
      
    module lineup(num, space) {
       for (i = [0 : num-1])
         translate([ space*i, 0, 0 ]) children(0);
    }
    
    lineup(5, 65){ sphere(30);cube(35);}
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Manual_Modules_Module_SeparateChildren.jpg)Separate action for each child
    
    
      //Separate action for each child
       
      module SeparateChildren(space){
        for ( i= [0:1:$children-1])   // step needed in case $children < 2  
          translate([i*space,0,0]) {children(i);text(str(i));}
      }
       
      SeparateChildren(-20){
        cube(5);              // 0
        sphere(5);            // 1
        translate([0,20,0]){  // 2
          cube(5);
          sphere(5);
        }     
        cylinder(15);         // 3
        cube(8,true);         // 4
      }
      translate([0,40,0])color("lightblue")
        SeparateChildren(20){cube(3,true);}
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_Manual_Modules_Module_MultiRange.jpg)Multiple ranges
    
    
    //Multiple ranges
    module MultiRange(){
       color("lightblue") children([0:1]);
       color("lightgreen")children([2:$children-2]);
       color("lightpink") children($children-1);
    }
       
    MultiRange()
    {
       cube(5);              // 0
       sphere(5);            // 1
       translate([0,20,0]){  // 2
         cube(5);
         sphere(5);
       }     
       cylinder(15);         // 3
       cube(8,true);         // 4
    }
    

### Further module examples

    **Objects**
    
    
    module arrow(){
        cylinder(10);
        cube([4,.5,3],true);
        cube([.5,4,3],true);
        translate([0,0,10]) cylinder(4,2,0,true);
    }
      
    module cannon(){
        difference(){union()
          {sphere(10);cylinder(40,10,8);} cylinder(41,4,4);
    } }
      
    module base(){
        difference(){
          cube([40,30,20],true);
          translate([0,0,5])  cube([50,20,15],true);
    } }
    

    **Operators**
[](//en.wikibooks.org/wiki/File:OpenSCAD_Manual_Modules_Module_RotaryCluster_v2.jpg)Rotary Clusters
    
    
    module aim(elevation,azimuth=0)
        { rotate([0,0,azimuth])
          { rotate([0,90-elevation,0]) children(0);
          children([1:1:$children-1]);   // step needed in case $children < 2
    } }
       
    aim(30,20)arrow();
    aim(35,270)cannon();
    aim(15){cannon();base();}
    
    module RotaryCluster(radius=30,number=8)
        for (azimuth =[0:360/number:359])
          rotate([0,0,azimuth])    
            translate([radius,0,0]) { children();
              translate([40,0,30]) text(str(azimuth)); }
       
    RotaryCluster(200,7) color("lightgreen") aim(15){cannon();base();}
    rotate([0,0,110]) RotaryCluster(100,4.5) aim(35)cannon();
    color("LightBlue")aim(55,30){cannon();base();}
    

### Recursive modules

Like functions, modules may contain recursive calls. However, there is no tail-recursion elimination for recursive modules. 

The code below generates a crude model of a tree. Each tree branch is itself a modified version of the tree and produced by recursion. Be careful to keep the recursion depth (branching) n below 7 as the number of primitives and the preview time grow exponentially. 

[](//en.wikibooks.org/wiki/File:Simple_recursive_tree.png)A simple tree created with a recursive OpenSCAD module
    
    
        module simple_tree(size, dna, n) {   
            if (n > 0) {
                // trunk
                cylinder(r1=size/10, r2=size/12, h=size, $fn=24);
                // branches
                translate([0,0,size])
                    for(bd = dna) {
                        angx = bd[0];
                        angz = bd[1];
                        scal = bd[2];
                            rotate([angx,0,angz])
                                simple_tree(scal*size, dna, n-1);
                    }
            }
            else { // leaves
                color("green")
                scale([1,1,3])
                    translate([0,0,size/6]) 
                        rotate([90,0,0]) 
                            cylinder(r=size/6,h=size/10);
            }
        }
        // dna is a list of branching data bd of the tree:
        //      bd[0] - inclination of the branch
        //      bd[1] - Z rotation angle of the branch
        //      bd[2] - relative scale of the branch
        dna = [ [12,  80, 0.85], [55,    0, 0.6], 
                [62, 125, 0.6], [57, -125, 0.6] ];
        simple_tree(50, dna, 5);
    

Another example of recursive module may be found in [Tips and Tricks](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Tips_and_Tricks#Stack_cylinders_on_top_of_each_other "OpenSCAD User Manual/Tips and Tricks")

### Overwriting built-in modules

It is possible to overwrite the built-in modules. 

A simple, but pointless example would be: 
    
    
    module sphere(){
        square();
    }
    sphere();
    

Note that the built-in sphere module can not be called when over written. 

A more sensible way to use this language feature is to overwrite the 3D primitives with extruded 2D-primitives. This allows additional customization of the default parameters and adding additional parameters. 

# Chapter 8 -- Debugging aids

OpenSCAD User Manual/The OpenSCAD Language

| **The text in its current form is incomplete.**  
---|---  
  
**Modifier characters** are used to change the appearance or behaviors of child nodes. They are particularly useful in debugging where they can be used to highlight specific objects, or include or exclude them from rendering. 

## Advanced concept

OpenSCAD uses different libraries to implement capabilities, and this can introduce some inconsistencies to the F5 preview behavior of transformations. Traditional transforms (translate, rotate, scale, mirror & multimatrix) are performed using OpenGL in preview, while other more advanced transforms, such as resize, perform a CGAL operation, behaving like a CSG operation affecting the underlying object, not just transforming it. In particular this can affect the display of modifier characters, specifically "#" and "%", where the highlight may not display intuitively, such as highlighting the pre-resized object, but highlighting the post-scaled object. 

Note: The color changes triggered by character modifiers appear only in "Compile" mode, not "Compile and Render (CGAL)" mode. ([As per the color section](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Transformations#color "OpenSCAD User Manual/Transformations").) 

## Background Modifier

Ignore this subtree for the normal rendering process and draw it in transparent gray (all transformations are still applied to the nodes in this tree). 

Because the marked subtree is completely ignored, it might have unexpected effects in case it's used, for example, with the first object in a difference(). In that case this object is rendered in transparent gray, but it is _not_ used as the base for the difference()! 

**Usage**
    
    
     % { ... }
    

**Example**
    
    
    difference() {
    	cylinder (h = 12, r=5, center = true, $fn=100);
    	// first object to be subtracted
    	rotate ([90,0,0]) cylinder (h = 15, r=1, center = true, $fn=100);
    	// second object to be subtracted
    	%rotate ([0,90,0]) cylinder (h = 15, r=3, center = true, $fn=100);
    }
    

**Example output**

[](//en.wikibooks.org/wiki/File:OpenSCAD_Background_Modifier_\(off\).png)

Output without the modifier.

[](//en.wikibooks.org/wiki/File:OpenSCAD_Background_Modifier_\(on\).png)

Output with modifier added.

[](//en.wikibooks.org/wiki/File:OpenSCAD_Background_Modifier_\(render\).png)

Rendered Model.

  

## Debug Modifier

Use this subtree as usual in the rendering process but also draw it unmodified in transparent pink. 

**Usage**
    
    
     # { ... }
    

**Example**
    
    
    difference() {
    	// start objects
    	cylinder (h = 12, r=5, center = true, $fn=100);
            // first object to be subtracted
    	#rotate ([90,0,0]) cylinder (h = 15, r=1, center = true, $fn=100);
            // second object to be subtracted
    	#rotate ([0,90,0]) cylinder (h = 15, r=3, center = true, $fn=100);
    }
    

**Example output**

[](//en.wikibooks.org/wiki/File:OpenSCAD_Debug_Modifier_\(off\).png)

Output without the modifier.

[](//en.wikibooks.org/wiki/File:OpenSCAD_Debug_Modifier_\(on\).png)

Output with modifier added.

  

## Root Modifier

Ignore the rest of the design and use this subtree as design root. 

**Usage**
    
    
     ! { ... }
    

_Example_
    
    
    difference() {
    	cube(10, center = true);
    	translate([0, 0, 5]) {
    		!rotate([90, 0, 0]) {
    			#cylinder(r = 2, h = 20, center = true, $fn = 40);
    		}
    	}
    }
    

**Example output**

[](//en.wikibooks.org/wiki/File:OpenSCAD_Root_Modifier_\(off\).png)

Output without the modifier.

[](//en.wikibooks.org/wiki/File:OpenSCAD_Root_Modifier_\(on\).png)

Output with modifier added.

  
As shown in the example output with the root modifier active, the rotate() is executed as it's part of the subtree marked with the root modifier, but the translate() has no effect. 

## Disable Modifier

Simply ignore this entire subtree. 

**Usage**
    
    
     * { ... }
    

**Example**
    
    
    difference() {
    	cube(10, center = true);
    	translate([0, 0, 5]) {
    		rotate([0, 90, 0]) {
    			cylinder(r = 2, h = 20, center = true, $fn = 40);
    		}
    		*rotate([90, 0, 0]) {
    			#cylinder(r = 2, h = 20, center = true, $fn = 40);
    		}
    	}
    }
    

**Example output**

[](//en.wikibooks.org/wiki/File:OpenSCAD_Disable_Modifier_\(off\).png)

Output without the modifier.

[](//en.wikibooks.org/wiki/File:OpenSCAD_Disable_Modifier_\(on\).png)

Output with modifier added.

  
The disable modifier allows you to comment out one or multiple subtrees. Compared to using the usual line or multi-line comments, it's aware of the hierarchical structure, which makes it easier to disable even larger trees without the need to search for the end of the subtree. 

## Echo statements

    _See also:[OpenSCAD User Manual/Other Language Features#Echo function](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Other_Language_Features#Echo_function "OpenSCAD User Manual/Other Language Features")_

This function prints the contents to the compilation window (aka Console). Useful for debugging code. Also see the String function [str()](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/String_Functions#str "OpenSCAD User Manual/String Functions"). 

Numeric values are rounded to 5 significant digits. 

It can be handy to use 'variable=variable' as the expression to easily label the variables, see the example below. 

**Usage examples:**
    
    
    my_h=50;
    my_r=100;
    echo("This is a cylinder with h=", my_h, " and r=", my_r);
    echo(my_h=my_h,my_r=my_r); // shortcut
    cylinder(h=my_h, r=my_r);
    

Shows in the Console as 
    
    
    ECHO: "This is a cylinder with h=", 50, " and r=", 100
    ECHO: my_h = 50, my_r = 100
    

# Chapter 9 -- External libraries and code files

OpenSCAD User Manual/The OpenSCAD Language

## Use and Include

For including code from external files in OpenSCAD, there are two commands available: 

  * **`include<_filename_ >`** acts as if the contents of the included file were written in the including file, and
  * **`use<_filename_ >`** imports modules and functions, but does not execute any commands other than those definitions.

Library files are searched for in the same folder as the design was opened from, in the library folder of the OpenSCAD installation, and in folders given by the OPENSCADPATH environment variable. You can use a relative path specification to either. If they lie elsewhere you must give the complete path. Newer versions have predefined user libraries, see the [OpenSCAD_User_Manual/Libraries](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Libraries "OpenSCAD User Manual/Libraries") page, which also documents a number of library files included in OpenSCAD. 

Wildcards (e.g. **`include<MCAD/*.scad>`**) can **not** be used to include multiple files. 

## `include <_filename_ >`

When file **A** includes file **B** , it is almost exactly as if **B** was dropped at that point in **A**. Everything in **B** is visible to **A** , and everything in **A** is visible to **B**. 

### Variables in included files

Generally, a particular instance of an OpenSCAD variable has only one value; it cannot be set to one value and then reset to another value. Attempting to change the value of a variable triggers a warning; if the warning is ignored then the last value assigned is used throughout its entire life. (See the [ Variables](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/General#Variables "OpenSCAD User Manual/General") section for more information.) 

Inclusion is a special exception to this rule. If included file **B** defines a variable, and main file **A** subsequently assigns a value to it, the warning that would normally be triggered is suppressed; the definition from file **A** is used throughout the life of the variable. 

This behavior allows a library file to define a default value for a variable, and the main file to override that default. 

**B.scad**
    
    
    v = 1;
    

**A.scad**
    
    
    include <B.scad>
    v = 5;
    echo(v=v);
    
    

Produces the following without any warning: 
    
    
    ECHO: v = 5
    

#### Caution: Order of Execution

The assignment by **A** is executed as if it was located at the original assignment in **B**. This can be an issue if the expression is dependent on other variables. 

**B.scad**
    
    
    a = 1;
    b = 2;
    

**A.scad**
    
    
    include <B.scad>
    a = b + 1;
    echo(a=a, b=b);
    

fails, producing 
    
    
    WARNING: Ignoring unknown variable "b" in file a.scad, line 2
    WARNING: undefined operation (undefined + number) in file a.scad, line 2
    ECHO: a = undef, b = 2
    

## `var = include <_filename_ >;`

Because `include` is functionally equivalent to dropping an included file into the spot in the parent file where the `include` statement appeared (replacing the `include` statement with the new file) it is possible to assign data in an external file to a local variable name. 

For example, suppose the file data.txt contains a comma-delimited list of numbers: 
    
    
    8, 6, 3, 8, 6, 4, 5, 99, 8, 1, 3, 5
    

Then in OpenSCAD, putting the `include` inside array brackets imports the data as an OpenSCAD array: 
    
    
    numlist = [ include <data.txt> ];
    echo(numlist);
    

produces: 
    
    
    ECHO: [8, 6, 3, 8, 6, 4, 5, 99, 8, 1, 3, 5]
    

One would think that it's possible to import CSV data in a similar fashion, by knowing the number of columns in the CSV file in advance, and split the array into a list of row arrays, but this wouldn't work. CSV allows for empty data between commas, which are ignored by OpenSCAD, causing differences in the lengths of each row. It is best to preprocess a CSV file into a more compatible format before including it. 

Another example: suppose the file cube.poly contains an array describing a [polyhedron](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/Primitive_Solids#polyhedron "OpenSCAD User Manual/Primitive Solids") for a cube, with a list of 8 vertices followed by a list of 6 faces. 
    
    
    [
        [ // vertices
            [37.5,67.5,0], [37.5,42.5,0], [12.5,42.5,0], [12.5,67.5,0],
            [37.5,67.5,25], [12.5,67.5,25], [12.5,42.5,25], [37.5,42.5,25]
        ],
        [ // faces
            [3,2,1,0], [7,6,5,4], [1,7,4,0], [2,6,7,1], [3,5,6,2], [5,3,0,4]
        ]
    ]
    

Because `include` replaces itself with the included file, one can assign the include to a variable name: 
    
    
    cube_poly = include <cube.poly>;
    vertices = cube_poly[0];
    faces = cube_poly[1];
    polyhedron(vertices, faces);
    

When using this trick to assign the contents of an included file to a variable name, don't use a.scad extension. Your data files should have some other extension, because the included file should contain data rather than OpenSCAD source code. 

## `use <_filename_ >`

When file **A** uses file **B** : 

  * A can see B's modules and functions.
  * A cannot see B's global variables.
  * B cannot see A's global variables.
  * B cannot see A's modules and functions.
  * B's top-level module invocations are not executed.
  * B's top-level assignments are executed on every call from **A** to **B**. (This can be useful if they are dependent on $ variables defined by **A** , or can be a performance problem.) (It is controversial whether this is a bug or a feature; use caution and be prepared for change.)

`use <_filename_ >` is allowed only at the top level of a file. 

## Example "Ring Library"

A library file for generating rings might look like this: 

**ring.scad:**
    
    
    module ring(r1, r2, h) {
        difference() {
            cylinder(r = r1, h = h);
            translate([ 0, 0, -1 ]) cylinder(r = r2, h = h+2);
        }
    }
    
    ring(5, 4, 10);
    

Including the library using 
    
    
    include <ring.scad>
    rotate([90, 0, 0]) ring(10, 1, 1);
    

would result in the example ring being shown in addition to the rotated ring, but 
    
    
    use <ring.scad>
    rotate([90, 0, 0]) ring(10, 1, 1);
    

shows only the rotated ring. 

## Additional Notes

#### Directory separators

Windows and Linux/Mac use different separators for directories. Windows uses **\** , e.g. **`directory\file.ext`** , while the others use **/** , e.g. **`directory/file.ext`**. This could lead to cross platform issues. However OpenSCAD on Windows correctly handles the use of **/** , so using **/** in all **include** or **use** statements works on all platforms. 

#### Nested Include and Use

OpenSCAD executes nested calls to **include** and **use**. There is one caveat to this, that **use** brings functions and modules only into the local file context. As a result, nested calls to **use** have no effect on the environment of the base file; the child **use** call works in the parent **use** context, but the modules and functions so imported fall out of context before they are seen by the base context. 

| **The text in its current form is incomplete.**  
---|---  
  
Importing is achieved by the import() command. 

[Note: Requires version 2015.03-2] The _File >> Open_ command may be used to insert this command. The file type filter of the Open File dialog may show only OpenSCAD files, but file name can be replaced with a wildcard (e.g. *.stl) to browse to additional fiImports a file for use in the current OpenSCAD model. The file extension is used to determine which type. 

3D geometry formats

// Simple Rattlesnake Model 

$fn = 64; 

// --- Snake Body (coiled) --- 

module snake_body() { 

for (i = [0:20]) { 

angle = i * 18; 

radius = 20 - i * 0.5; 

x = radius * cos(angle); 

y = radius * sin(angle); 

z = i * 1.2; 

translate([x, y, z]) 

sphere(r = 3.5 - i * 0.08); 

} 

} 

// --- Head --- 

module snake_head() { 

translate([0, 0, 26]) 

scale([1.5, 1.2, 1]) 

sphere(r = 4); 

// Eyes 

translate([1.5, 2, 27]) 

sphere(r = 0.6); 

translate([-1.5, 2, 27]) 

sphere(r = 0.6); 

// Fangs 

translate([0.8, 3.5, 25.5]) 

cylinder(h = 2, r = 0.2); 

translate([-0.8, 3.5, 25.5]) 

cylinder(h = 2, r = 0.2); 

} 

// --- Rattle --- 

module rattle() { 

for (i = [0:4]) { 

translate([20 + i*1.2, 0, 0]) 

sphere(r = 1.2 - i*0.1); 

} 

} 

// --- Assemble --- 

snake_body(); 

snake_head(); 

rattle(); 

  * STL (both ASCII and Binary)
  * OFF
  * OBJ
  * AMF (deprecated)
  * 3MF

2D geometry formats

  * DXF
  * PDF
  * [SVG](//en.wikibooks.org/wiki/OpenSCAD_User_Manual/SVG_Import "OpenSCAD User Manual/SVG Import")

Data formats

  * JSON [Note: Requires version Development snapshot]

Other

  * CSG can be imported using include<> or loaded like an SCAD file
  * PNG can be imported using surface()

### Parameters

<file>
    A string containing the path to file. If the given path is not absolute, it is resolved relative to the importing script. Note that when using `include<>` with a script that uses `import()`, this is relative to the script doing the `include<>`.
<center>
    Boolean. If true, the center of the object is placed at the origin. [Note: Requires version Development snapshot]
<convexity>
    An Integer. The convexity parameter specifies the maximum number of front sides (or back sides) a ray intersecting the object might penetrate. This parameter is needed only for correctly displaying the object in OpenCSG preview mode and has no effect on the polyhedron rendering. Optional.
<id>
    String. For SVG import only, the id of an element or group to import. Optional. Elements in an SVG can have both an **ID** and a **Label** , and the label will not work here. In your vector editing program, examine the object's properties to find (or assign) the ID. [Note: Requires version Development snapshot]
<layer>
    For DXF and SVG import only, specify a specific layer to import. Optional.
$fn
    Double. The number of polygon segments to use when converting circles, arcs, and curves to polygons. [Note: Requires version Development snapshot]
$fa
    Double. The minimum angle step to use when converting circles and arcs to polygons. [Note: Requires version Development snapshot]
$fs
    Double. The minimum segment length to use when converting circles and arcs to polygons. [Note: Requires version Development snapshot]:
    
    
    import("example012.stl", convexity=3);
    
    
    
    import("D:/Documents and Settings/User/My Documents/Gear.stl", convexity=3);
    (Windows users must "escape" the backslashes by writing them doubled, or replace the backslashes with forward slashes.)
    
    
    
    data = import("data.json"); // for data formats the file content is assigned to a variable
    

Read a layer of a 2D DXF file and create a 3D shape. 
    
    
    linear_extrude(height = 5, center = true, convexity = 10)
    		import_dxf(file = "example009.dxf", layer = "plate");
    

#### Convexity

[](//en.wikibooks.org/wiki/File:Openscad_convexity.jpg)

This image shows a 2D shape with a convexity of 2, as the ray indicated in red intersects with the 2D shape in at most two sections. The convexity of a 3D shape would be determined in a similar way. Setting it to 10 should work fine for most cases. 

#### Notes

In the latest version of OpenSCAD, import() is now used for importing both 2D (DXF for extrusion) and 3D (STL) files. 

#### CGAL ERROR: assertion violation!

If you want to render the imported STL file later, you have to make sure that the STL file is "clean". This means that the mesh has to be manifold and should not contain holes nor self-intersections. If the STL is not clean, it might initially import and preview fine, but then as soon as you attempt to perform computational geometry on it by rendering a combination of it with something else, you might get warnings about it not being manifold, your imported stl might disappear from the output entirely, or you might get errors like: 
    
    
     CGAL error in CGAL_Build_PolySet: CGAL ERROR: assertion violation!
     Expr: check_protocoll == 0
     File: /home/don/openscad_deps/mxe/usr/i686-pc-mingw32/include/CGAL/Polyhedron_incremental_builder_3.h
     Line: 199
    

or 
    
    
     CGAL error in CGAL_Nef_polyhedron3(): CGAL ERROR: assertion violation!
     Expr: pe_prev->is_border() || !internal::Plane_constructor<Plane>::get_plane(pe_prev->facet(),pe_prev->facet()->plane()).is_degenerate()
     File: /home/don/openscad_deps/mxe/usr/i686-pc-mingw32/include/CGAL/Nef_3/polyhedron_3_to_nef_3.h
     Line: 253
    

In order to clean the STL file, you have the following options: 

  * use <http://wiki.netfabb.com/Semi-Automatic_Repair_Options> to repair the holes but not the self-intersections.
  * use netfabb basic. This free software doesn't have the option to close holes nor can it fix the self-intersections.
  * use MeshLab, This free software can fix all the issues.

Using MeshLab, you can do: 

  * Render - Show non Manif Edges
  * Render - Show non Manif Vertices
  * if found, use Filters - Selection - Select non Manifold Edges or Select non Manifold Vertices - Apply - Close. Then click button 'Delete the current set of selected vertices...' or check [http://www.youtube.com/watch?v=oDx0Tgy0UHo](https://www.youtube.com/watch?v=oDx0Tgy0UHo) for an instruction video. The screen should show "0 non manifold edges", "0 non manifold vertices"

  
Next, you can click the icon 'Fill Hole', select all the holes and click Fill and then Accept. You might have to redo this action a few times. 

Use File - Export Mesh to save the STL. 

  
If Meshlab can't fill the last hole then Blender might help: 

  1. Start Blender
  2. `X, 1` to remove the default object
  3. File, Import, Stl
  4. `Tab` to edit the mesh
  5. `A` to de-select all vertices
  6. `Alt+Ctrl+Shift+M` to select all non-manifold vertices
  7. `MMB` to rotate, `Shift+MMB` to pan, `wheel` to zoom
  8. `C` for "circle" select, `Esc` to finish
  9. `Alt+M, 1` to merge or `Space` and search for "merge" as alternative
  10. Merging vertices is a useful way of filling holes where the vertices are so closely packed that the slight change in geometry is unimportant compared to the precision of a typical 3D printer

### Importing JSON

This requires enabling **import-function** feature in development build. If you import a file with the suffix "json" or "csv", import returns a JSON-object datatype which there is not a way to express as a literal value -- it can only be imported. 

**Note:** Files with the ".csv" file suffix are also treated as JSON files, though these formats are not the same -- a CSV file saved from a spreadsheet program cannot be used here.
    
    
    /* input file contains:
    
    {"people":[{"name":"Helen", "age":19}, {"name":"Chris", "age":32}]}
    */
    t = import("people.json");
    echo(t);
    people = t.people;
    for(i=[0:len(people)-1]) {
    	person = people[i];
    	echo(str(person.name, ": ", person.age));
    }
    

Which results in this output:
    
    
    ECHO: { people = [{ age = 19; name = "Helen"; }, { age = 32; name = "Chris"; }]; }
    ECHO: "Helen: 19"
    ECHO: "Chris: 32"
    

## ~~import_dxf~~

[Deprecated: import_dxf() is deprecated and will be removed in a future release. Use **import()** instead.**]**

Read a DXF file and create a 3D shape. 
    
    
    linear_extrude(height = 5, center = true, convexity = 10)
    		import_dxf(file = "example009.dxf", layer = "plate");
    

## ~~import_stl~~

[Deprecated: import_stl() is deprecated and will be removed in a future release. Use **import()** (see above) instead.**]**

Imports an STL file for use in the current OpenSCAD model 
    
    
    import_stl("body.stl", convexity = 5);
    

## surface

`surface()` reads [Heightmap](https://en.wikipedia.org/wiki/Heightmap "w:Heightmap") information from text or image files. It can read **PNG** files. 

### Parameters

file
    String. The path to the file containing the heightmap data.
center
    Boolean. This determines the positioning of the generated object. If true, object is centered in X- and Y-axis. Otherwise, the object is placed in the positive quadrant. Defaults to false.
invert
    Boolean. Inverts how the color values of imported images are translated into height values. This has no effect when importing text data files. Defaults to false. [Note: Requires version 2015.03]
convexity
    Integer. The convexity parameter specifies the maximum number of front sides (back sides) a ray intersecting the object might penetrate. This parameter is needed only for correct display of the object in OpenCSG preview mode and has no effect on the final rendering.

### Text file format

The format for text based height maps is a matrix of numbers that represent the height for a specific point. Rows are mapped to the Y-axis, columns to the X axis. The numbers must be separated by spaces or tabs. Empty lines and lines starting with a # character are ignored. 

### Images

[Note: Requires version 2015.03] 

Currently only PNG images are supported. Alpha channel information of the image is ignored and the height for the pixel is determined by converting the color value to [Grayscale](https://en.wikipedia.org/wiki/Grayscale "w:Grayscale") using the linear luminance for the sRGB color space (Y = 0.2126R + 0.7152G + 0.0722B). The gray scale values are scaled to be in the range 0 to 100. 

### Examples

**Example 1:**
    
    
    //surface.scad
    surface(file = "surface.dat", center = true, convexity = 5);
    %translate([0,0,5])cube([10,10,10], center =true);
    
    
    
    #surface.dat
    10 9 8 7 6 5 5 5 5 5 
    9 8 7 6 6 4 3 2 1 0 
    8 7 6 6 4 3 2 1 0 0
    7 6 6 4 3 2 1 0 0 0
    6 6 4 3 2 1 1 0 0 0
    6 6 3 2 1 1 1 0 0 0
    6 6 2 1 1 1 1 0 0 0
    6 6 1 0 0 0 0 0 0 0
    3 1 0 0 0 0 0 0 0 0
    3 0 0 0 0 0 0 0 0 0
    

Result: 

[](//en.wikibooks.org/wiki/File:Openscad_surface_example_x1.png)

**Example 2**
    
    
     // example010.dat generated using octave:
     // d = (sin(1:0.2:10)' * cos(1:0.2:10)) * 10;
     // save("example010.dat", "d");
     intersection() {
       surface(file = "example010.dat", center = true, convexity = 5);
       rotate(45, [0, 0, 1]) surface(file = "example010.dat", center = true, convexity = 5); 
     }
    

[](//en.wikibooks.org/wiki/File:Openscad_surface_example_x2.png)

**Example 3:**

[Note: Requires version 2015.03] 
    
    
    // Example 3a
    scale([1, 1, 0.1])
      surface(file = "smiley.png", center = true);
    
    
    
    // Example 3b
    scale([1, 1, 0.1])
      surface(file = "smiley.png", center = true, invert = true);
    

[](//en.wikibooks.org/wiki/File:OpenSCAD_surface_example_input_image.png)

Input image

[](//en.wikibooks.org/wiki/File:OpenSCAD_surface_example.png)

Example 3a: surface(invert = false)

[](//en.wikibooks.org/wiki/File:OpenSCAD_surface_example_\(inverted\).png)

Example 3b: surface(invert = true)

Example 3: Using surface() with a PNG image as heightmap input.