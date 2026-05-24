// Parametric Box with Lid
// A snap-fit enclosure demonstrating project conventions

// === Parameters ===

// Interior dimensions
inner_width  = 60;
inner_depth  = 40;
inner_height = 25;

// Construction
wall       = 2;       // 5 perimeters @ 0.4mm nozzle
corner_r   = 3;
lid_height = 8;

// Print tolerances (tune per printer — test with calibration cube)
tolerance  = 0.3;     // Mating clearance (lid fits into base)
press_fit  = 0.1;     // Interference fit (not used here, for reference)
chamfer    = 0.4;     // Elephant foot compensation on bottom edges

// Screw mounting
screw_size = "M3";
boss_d     = 8;

// Quality
$fn = $preview ? 60 : 120;

// === Derived ===
eps = 0.01;
outer_w = inner_width + wall * 2;
outer_d = inner_depth + wall * 2;

// === Library Imports ===
use <../lib/rounded.scad>
use <../lib/hardware.scad>

// === Modules ===

module box_base() {
    difference() {
        // Outer shell with elephant foot chamfer
        hull() {
            translate([0, 0, chamfer])
                rounded_cube([outer_w, outer_d, inner_height + wall - chamfer], corner_r);
            translate([chamfer, chamfer, 0])
                rounded_cube([outer_w - chamfer*2, outer_d - chamfer*2, inner_height + wall],
                             max(corner_r - chamfer, 0.5));
        }

        // Interior cavity
        translate([wall, wall, wall])
            rounded_cube([inner_width, inner_depth, inner_height + eps],
                         max(corner_r - wall, 0.5));

        // Screw holes in corners
        for (pos = corner_positions()) {
            translate([pos[0], pos[1], -eps])
                screw_hole(size = screw_size, depth = wall + 5);
        }
    }

    // Screw bosses
    for (pos = corner_positions()) {
        translate([pos[0], pos[1], wall])
            standoff(h = inner_height - lid_height, outer_d = boss_d,
                     inner_d = metric_screw(screw_size)[2]);
    }
}

module box_lid() {
    lip = wall - tolerance;

    // Lid top plate
    rounded_cube([outer_w, outer_d, wall], corner_r);

    // Inner lip that fits inside the base
    translate([wall + tolerance / 2, wall + tolerance / 2, -lid_height + wall])
        rounded_cube([inner_width - tolerance, inner_depth - tolerance, lid_height],
                     max(corner_r - wall, 0.5));

    // Counterbore screw holes
    difference() {
        // Reinforcement around screws
        translate([0, 0, -lid_height + wall])
        for (pos = corner_positions()) {
            translate([pos[0], pos[1], 0])
                cylinder(h = lid_height, d = boss_d - tolerance);
        }

        // Screw holes with counterbore
        for (pos = corner_positions()) {
            translate([pos[0], pos[1], -lid_height + wall - eps])
                counterbore(size = screw_size, depth = lid_height + wall,
                           head_depth = 4);
        }
    }
}

// Corner positions for screw bosses (relative to box origin)
function corner_positions() = [
    [wall + boss_d / 2, wall + boss_d / 2],
    [outer_w - wall - boss_d / 2, wall + boss_d / 2],
    [wall + boss_d / 2, outer_d - wall - boss_d / 2],
    [outer_w - wall - boss_d / 2, outer_d - wall - boss_d / 2]
];

// === Assembly ===

// Base
box_base();

// Lid (placed next to base for preview)
translate([outer_w + 10, 0, lid_height - wall])
    rotate([180, 0, 0])
        translate([0, -outer_d, 0])
            box_lid();
