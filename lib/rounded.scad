// rounded.scad — Rounded primitive shapes
// Use: use <../lib/rounded.scad>

// Cube with rounded vertical edges (common for enclosures)
// size: [x, y, z], radius: corner radius
module rounded_cube(size, radius, center = false) {
    r = min(radius, min(size[0], size[1]) / 2 - 0.01);
    offset = center ? -size / 2 : [0, 0, 0];
    translate(offset)
    hull() {
        for (x = [r, size[0] - r], y = [r, size[1] - r]) {
            translate([x, y, 0])
                cylinder(h = size[2], r = r);
        }
    }
}

// Cube with ALL edges rounded (8 spheres at corners)
// size: [x, y, z], radius: corner radius
module rounded_cube_all(size, radius, center = false) {
    r = min(radius, min(size[0], size[1], size[2]) / 2 - 0.01);
    offset = center ? -size / 2 : [0, 0, 0];
    translate(offset)
    hull() {
        for (x = [r, size[0] - r],
             y = [r, size[1] - r],
             z = [r, size[2] - r]) {
            translate([x, y, z])
                sphere(r = r);
        }
    }
}

// Thin plate with rounded corners
// size: [x, y], radius: corner radius, thickness: plate height
module rounded_plate(size, radius, thickness) {
    rounded_cube([size[0], size[1], thickness], radius);
}

// Cylinder with rounded top edge
// h: height, r: radius, rounding: edge radius
module rounded_cylinder(h, r, rounding, center = false) {
    rnd = min(rounding, r - 0.01, h / 2 - 0.01);
    offset = center ? -h / 2 : 0;
    translate([0, 0, offset])
    hull() {
        // Bottom disk
        cylinder(h = rnd, r = r);
        // Top rounded torus
        translate([0, 0, h - rnd])
            rotate_extrude()
                translate([r - rnd, 0, 0])
                    circle(r = rnd);
        // Fill center
        cylinder(h = h - rnd, r = r - rnd);
    }
}
