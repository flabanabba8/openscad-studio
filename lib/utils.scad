// utils.scad — Common utilities for OpenSCAD Studio
// Use: use <../lib/utils.scad>

// Epsilon for preventing z-fighting in boolean operations
eps = 0.01;

// Mirror and keep original (for symmetric designs)
module mirror_copy(v = [1, 0, 0]) {
    children();
    mirror(v) children();
}

// Distribute children along an axis
module distribute(spacing, direction = [1, 0, 0]) {
    for (i = [0 : $children - 1]) {
        translate(direction * spacing * i)
            children(i);
    }
}

// 2D grid layout
module grid(spacing = [10, 10], count = [3, 3]) {
    for (x = [0 : count[0] - 1], y = [0 : count[1] - 1]) {
        translate([x * spacing[0], y * spacing[1], 0])
            children();
    }
}

// Circular array of children
module circular_array(n, r = 0) {
    for (i = [0 : n - 1]) {
        rotate([0, 0, i * 360 / n])
            translate([r, 0, 0])
                children();
    }
}

// Hollow out a shape with wall thickness
module shell(thickness) {
    difference() {
        children();
        offset(r = -thickness) children();
    }
}

// 2D fillet (smooth inner corners)
// Apply to 2D shapes before linear_extrude
module fillet_2d(r) {
    offset(r = r) offset(r = -r) children();
}

// 2D chamfer (cut inner corners)
module chamfer_2d(r) {
    offset(delta = r) offset(delta = -r) children();
}
