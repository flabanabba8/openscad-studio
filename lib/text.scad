// text.scad — Text and label helpers
// Use: use <../lib/text.scad>

// Embossed or engraved text label
// depth > 0: raised text (add with union)
// depth < 0: sunken text (subtract with difference)
module label(txt, size = 5, depth = 0.5, font = "Liberation Sans:style=Bold", halign = "center", valign = "center") {
    linear_extrude(height = abs(depth))
        text(txt, size = size, font = font, halign = halign, valign = valign);
}

// Text on a rounded rectangular plate
module label_plate(txt, size = 5, plate_size = [40, 15], plate_thickness = 2, depth = 0.5, radius = 2, font = "Liberation Sans:style=Bold") {
    // Plate
    hull() {
        for (x = [radius, plate_size[0] - radius],
             y = [radius, plate_size[1] - radius]) {
            translate([x, y, 0])
                cylinder(h = plate_thickness, r = radius);
        }
    }
    // Text on top
    translate([plate_size[0] / 2, plate_size[1] / 2, plate_thickness])
        label(txt, size = size, depth = depth, font = font);
}

// Text arranged along a circular arc
module circular_text(txt, r, size = 5, start_angle = 0, font = "Liberation Sans:style=Bold") {
    chars = len(txt);
    char_angle = size * 1.2 * 180 / (PI * r); // approximate spacing
    for (i = [0 : chars - 1]) {
        angle = start_angle + i * char_angle;
        rotate([0, 0, -angle])
            translate([0, r, 0])
                linear_extrude(height = 1)
                    text(txt[i], size = size, font = font, halign = "center", valign = "center");
    }
}
