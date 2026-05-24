// hardware.scad — Metric fastener dimensions and modules
// Use: use <../lib/hardware.scad>

// --- Metric screw dimension tables ---
// Returns [clearance_d, close_d, tap_d, head_d, head_h, nut_w, nut_h]
function metric_screw(size) =
    size == "M2"   ? [2.4, 2.2, 1.6, 3.8, 2.0, 4.0, 1.6] :
    size == "M2.5" ? [2.9, 2.7, 2.05, 4.5, 2.5, 5.0, 2.0] :
    size == "M3"   ? [3.4, 3.2, 2.5, 5.5, 3.0, 5.5, 2.4] :
    size == "M4"   ? [4.5, 4.3, 3.3, 7.0, 4.0, 7.0, 3.2] :
    size == "M5"   ? [5.5, 5.3, 4.2, 8.5, 5.0, 8.0, 4.7] :
    size == "M6"   ? [6.6, 6.4, 5.0, 10.0, 6.0, 10.0, 5.2] :
    size == "M8"   ? [8.4, 8.2, 6.8, 13.0, 8.0, 13.0, 6.8] :
    [3.4, 3.2, 2.5, 5.5, 3.0, 5.5, 2.4]; // default M3

// Screw through-hole
// size: "M2" to "M8", depth: hole depth, fit: "clearance" or "close"
module screw_hole(size = "M3", depth = 10, fit = "clearance") {
    dims = metric_screw(size);
    d = fit == "close" ? dims[1] : dims[0];
    cylinder(h = depth + 0.01, d = d);
}

// Counterbore for socket head cap screws
// size: screw size, depth: total depth, head_depth: counterbore depth
module counterbore(size = "M3", depth = 10, head_depth = 0) {
    dims = metric_screw(size);
    hd = head_depth > 0 ? head_depth : dims[4];
    // Shaft hole
    cylinder(h = depth + 0.01, d = dims[0]);
    // Head pocket
    translate([0, 0, depth - hd])
        cylinder(h = hd + 0.01, d = dims[3] + 0.4);
}

// Countersink for flat head screws
// size: screw size, depth: total depth, angle: countersink angle
module countersink(size = "M3", depth = 10, angle = 90) {
    dims = metric_screw(size);
    sink_d = dims[3] + 0.4;
    sink_h = (sink_d - dims[0]) / 2 / tan(angle / 2);
    // Shaft hole
    cylinder(h = depth + 0.01, d = dims[0]);
    // Conical countersink
    translate([0, 0, depth - sink_h])
        cylinder(h = sink_h + 0.01, d1 = dims[0], d2 = sink_d);
}

// Cylindrical standoff with center hole
module standoff(h = 10, outer_d = 6, inner_d = 3.2) {
    difference() {
        cylinder(h = h, d = outer_d);
        translate([0, 0, -0.01])
            cylinder(h = h + 0.02, d = inner_d);
    }
}

// Hexagonal nut trap
// size: screw size, depth: nut pocket depth
module nut_trap(size = "M3", depth = 0) {
    dims = metric_screw(size);
    w = dims[5];       // across-flats width
    h = depth > 0 ? depth : dims[6];
    // Hexagonal prism
    cylinder(h = h + 0.01, d = w / cos(30) + 0.3, $fn = 6);
}

// Hole sized for heat-set threaded inserts
// Slightly undersized for press-in fit
module heat_set_hole(size = "M3", depth = 5) {
    dims = metric_screw(size);
    // Insert OD is typically screw_d + 1.0mm, hole is insert_od - 0.2
    insert_d = dims[0] - 0.4 + 1.0 - 0.2;
    cylinder(h = depth + 0.01, d = insert_d);
}
