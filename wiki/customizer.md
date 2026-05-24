# Customizer

The OpenSCAD Customizer provides a GUI for modifying parameters without editing code. Parameters are annotated using special comments.

## Parameter Annotation Syntax

Place a description comment on the line before the variable, and an optional constraint comment on the same line after the assignment:

```scad
// Description shown in the GUI
variable = default_value; // constraint
```

**Important:** All parameter assignments must appear before the first `{` in the file.

## Widget Types

### Drop-down (Combo Box)

```scad
// Number options
wall_thickness = 2; // [1, 2, 3, 4, 5]

// String options
material = "PLA"; // [PLA, PETG, ABS, TPU]

// Labeled number options
size = 20; // [10:Small, 20:Medium, 30:Large]

// Labeled string options
quality = "M"; // [L:Low, M:Medium, H:High]
```

### Slider

```scad
// Slider with max only
width = 34; // [50]

// Slider with range (min:max)
height = 34; // [10:100]

// Slider with step (min:step:max)
angle = 45; // [0:5:90]

// Centered slider with decimals
offset = 0; // [-10:0.1:10]
```

### Checkbox

Any boolean variable automatically becomes a checkbox:
```scad
// Enable ventilation holes
with_vents = true;
```

### Spinbox

Numeric variables without constraints become spinboxes:
```scad
// Number of mounting holes
hole_count = 4;

// Step of 0.5 for decimals
layer_height = 0.2; // .5
```

### Text Input

String variables without constraints become text fields:
```scad
// Label text
label = "OpenSCAD";

// Text with max length
name = "default"; // 20
```

### Vector Input

Vectors of 2-4 elements get individual input fields:
```scad
// Position
position = [10, 20];

// Size with constraints
box_size = [30, 20, 10]; // [1:100]

// 4D vector
padding = [5, 10, 5, 10]; // [0:50]
```

## Tabs and Sections

Group parameters into tabs using section comments:

```scad
/* [Dimensions] */
width = 60;
depth = 40;
height = 25;

/* [Construction] */
wall = 2;
corner_r = 3;

/* [Mounting] */
screw_size = "M3"; // [M2, M2.5, M3, M4, M5]
boss_d = 8;
```

### Special Tab Names

```scad
/* [Global] */
// Parameters shown on ALL tabs
units = "mm"; // [mm, inches]

/* [Hidden] */
// Never displayed in the GUI
// Stored in JSON but not loaded from JSON
debug_mode = false;
eps = 0.01;
```

The default "Parameters" tab contains ungrouped parameters.

## JSON Parameter Files

Presets are saved as JSON files alongside the `.scad` file.

### Format

```json
{
    "parameterSets": {
        "Default": {
            "width": "60",
            "depth": "40",
            "wall": "2"
        },
        "Large": {
            "width": "100",
            "depth": "80",
            "wall": "3"
        },
        "Small": {
            "width": "30",
            "depth": "20",
            "wall": "1.5"
        }
    },
    "fileFormatVersion": "1"
}
```

### Partial Datasets
When a parameter set is loaded, only the parameters defined in that set are modified. Other parameters keep their current values. This allows "modifier" presets that change only specific aspects.

### Hidden Parameters
Parameters in the `[Hidden]` group are stored in JSON but **not retrieved** from JSON. This lets designers reserve variables for future customization without breaking existing presets.

## CLI Usage

```bash
# Apply a parameter set from a JSON file
openscad -o output.stl -p parameters.json -P "Large" model.scad

# Override individual variables (takes precedence)
openscad -o output.stl -D 'width=100' -D 'wall=3' model.scad

# Combine: load preset, then override specific values
openscad -o output.stl -p params.json -P "Default" -D 'wall=4' model.scad
```

### Batch Export Pattern
```bash
# Export multiple configurations
for preset in "Small" "Medium" "Large"; do
    openscad -o "export_${preset}.stl" \
             -p parameters.json -P "$preset" \
             model.scad
done
```

## Supported Types

**Supported:** Simple literals only -- string, number, boolean, or lists of up to 4 numeric literals.

**Not supported:** Expressions like `e = str("a", " ", "b")` or `f = 12 + 0.5`. These will be ignored by the Customizer.

## Example: Complete Parametric File

```scad
// Parametric Cable Organizer

/* [Dimensions] */
// Width of the organizer
width = 60; // [30:10:100]
// Number of cable slots
slots = 4; // [2:1:8]
// Slot diameter
slot_d = 8; // [4:1:15]

/* [Construction] */
// Wall thickness
wall = 2; // [1:0.5:5]
// Corner radius
corner_r = 3; // [0:1:10]

/* [Mounting] */
// Include mounting holes
with_mount = true;
// Screw size
screw = "M3"; // [M2:M2, M3:M3, M4:M4]

/* [Hidden] */
eps = 0.01;
$fn = $preview ? 60 : 120;

// ... modules and assembly below ...
```
