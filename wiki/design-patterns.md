# Design Patterns

Common OpenSCAD patterns for practical 3D-printable designs.

## Parametric Enclosure (Box with Lid)

```scad
module box(size, wall, corner_r=3) {
    difference() {
        rounded_cube(size, corner_r);
        translate([wall, wall, wall])
            rounded_cube([size[0]-wall*2, size[1]-wall*2, size[2]],
                         max(corner_r-wall, 0.5));
    }
}

module lid(size, wall, corner_r=3, tolerance=0.3) {
    lip = wall - tolerance;
    // Top plate
    rounded_cube([size[0], size[1], wall], corner_r);
    // Inner lip
    translate([wall+tolerance/2, wall+tolerance/2, -lip])
        rounded_cube([size[0]-wall*2-tolerance,
                      size[1]-wall*2-tolerance, lip],
                     max(corner_r-wall, 0.5));
}
```

## Shell (Hollow Any Shape)

### 2D offset approach (for extruded shapes)
```scad
linear_extrude(height)
    difference() {
        children();
        offset(r=-wall_thickness) children();
    }
```

### 3D difference approach
```scad
module shell(wall) {
    difference() {
        children();
        // Slightly smaller version
        translate([wall, wall, wall])
            scale([(size[0]-wall*2)/size[0],
                   (size[1]-wall*2)/size[1],
                   1])
                children();
    }
}
```

## Rounded Cube (Most Common Shape)

### Rounded vertical edges only
```scad
module rounded_cube(size, r) {
    hull() {
        for (x = [r, size[0]-r], y = [r, size[1]-r])
            translate([x, y, 0])
                cylinder(h=size[2], r=r);
    }
}
```

### All edges rounded
```scad
module rounded_cube_all(size, r) {
    hull() {
        for (x=[r,size[0]-r], y=[r,size[1]-r], z=[r,size[2]-r])
            translate([x, y, z])
                sphere(r=r);
    }
}
```

### Minkowski approach
```scad
// Adds 'r' to each dimension -- subtract from base size to compensate
minkowski() {
    cube([size[0]-2*r, size[1]-2*r, size[2]-r]);
    sphere(r=r);
}
```

## Fillet (Smooth Corner Transition)

```scad
// 2D fillet at inner corner, then extrude
module fillet(r, h) {
    translate([r, r, 0])
    difference() {
        cube([r, r, h]);
        translate([0, 0, -eps])
            cylinder(h=h+eps*2, r=r);
    }
}
```

### Using offset for 2D fillets
```scad
// Round interior corners of a 2D shape
module fillet_2d(r) {
    offset(r=r) offset(r=-r) children();
}

// Round exterior corners
module round_2d(r) {
    offset(r=-r) offset(r=r) children();
}
```

## Screw Boss (Internal Mounting Post)

```scad
module screw_boss(h, screw="M3", wall=1.5) {
    dims = metric_screw(screw);
    difference() {
        cylinder(h=h, d=dims[3]+wall*2);
        translate([0, 0, -eps])
            cylinder(h=h+eps*2, d=dims[2]);
    }
}
```

## Snap Fit Clip

### Cantilever snap
```scad
module snap_clip(length=10, width=5, thickness=1.2, overhang=0.8) {
    // Beam
    cube([width, thickness, length]);
    // Hook
    translate([0, 0, length])
        cube([width, thickness+overhang, thickness]);
}
```

### Annular snap (for cylindrical parts)
```scad
module snap_ring(inner_d, height=3, overhang=0.5) {
    rotate_extrude()
        translate([inner_d/2, 0])
            polygon([
                [0, 0],
                [0, height],
                [overhang, height-overhang],
                [overhang, overhang],
                [0, 0]
            ]);
}
```

## Living Hinge

```scad
module living_hinge(width, length, thickness=0.4, cuts=8, gap=1) {
    cut_spacing = length / cuts;
    difference() {
        cube([width, length, thickness*3]);
        for (i = [0:cuts-1]) {
            offset = (i%2==0) ? 0 : width*0.3;
            translate([offset, i*cut_spacing, -eps])
                cube([width*0.7, gap, thickness*3+eps*2]);
        }
    }
}
```

## Ventilation Grid

```scad
module vent_grid(area, hole=[2,8], spacing=[4,10], depth=5) {
    nx = floor(area[0] / spacing[0]);
    ny = floor(area[1] / spacing[1]);
    ox = (area[0] - nx*spacing[0])/2 + (spacing[0]-hole[0])/2;
    oy = (area[1] - ny*spacing[1])/2 + (spacing[1]-hole[1])/2;
    for (x=[0:nx-1], y=[0:ny-1])
        translate([ox + x*spacing[0], oy + y*spacing[1], -eps])
            cube([hole[0], hole[1], depth+eps*2]);
}
```

## Dovetail Joint

```scad
module dovetail_2d(width=10, height=5, taper=2) {
    polygon([
        [-width/2+taper, 0], [width/2-taper, 0],
        [width/2, height], [-width/2, height]
    ]);
}

module dovetail(width, height, length) {
    linear_extrude(height=length)
        dovetail_2d(width, height);
}
```

## Thread Profile (Simplified)

```scad
module simple_thread(d, pitch, length, starts=1) {
    segments = length/pitch * 360;
    linear_extrude(height=length, twist=-segments*starts,
                   slices=length/pitch*30)
        translate([d/2-pitch/2, 0])
            circle(d=pitch*0.6, $fn=3);
}
```

## PCB Standoff Layout

```scad
module pcb_standoffs(holes, h=5, screw="M2.5") {
    dims = metric_screw(screw);
    for (pos = holes)
        translate([pos[0], pos[1], 0])
            standoff(h=h, outer_d=5, inner_d=dims[2]);
}

// Arduino Uno holes
arduino_holes = [[14, 2.54], [66.04, 7.62],
                 [66.04, 35.56], [15.24, 50.8]];
pcb_standoffs(arduino_holes);
```

## Cable Routing

```scad
module cable_channel(path, d=5, wall=1.5) {
    for (i = [0:len(path)-2]) {
        hull() {
            translate(path[i]) sphere(d=d/2+wall);
            translate(path[i+1]) sphere(d=d/2+wall);
        }
    }
}

module cable_cutout(path, d=5) {
    for (i = [0:len(path)-2]) {
        hull() {
            translate(path[i]) sphere(d=d/2);
            translate(path[i+1]) sphere(d=d/2);
        }
    }
}
```

## Symmetric Designs

### Mirror-copy helper
```scad
module mirror_copy(v=[1,0,0]) {
    children();
    mirror(v) children();
}

// Usage: creates symmetric features
mirror_copy([1,0,0])
    translate([20, 0, 0])
        screw_boss(10);
```

### Circular array
```scad
module circular_array(n, r=0) {
    for (i = [0:n-1])
        rotate([0, 0, i*360/n])
            translate([r, 0, 0])
                children();
}

// 6 mounting holes in a circle
circular_array(6, r=25)
    cylinder(h=10, d=3.4);
```

## Grid/Distribute

```scad
module grid(spacing=[10,10], count=[3,3]) {
    for (x=[0:count[0]-1], y=[0:count[1]-1])
        translate([x*spacing[0], y*spacing[1], 0])
            children();
}

// 3x4 grid of standoffs
grid([15, 15], [3, 4])
    standoff(h=5, outer_d=6, inner_d=2.5);
```

## Text/Labels

### Embossed (raised)
```scad
// Add to surface with union
union() {
    base_part();
    translate([x, y, surface_z])
        linear_extrude(0.5)
            text("LABEL", size=5, halign="center", valign="center",
                 font="Liberation Sans:style=Bold");
}
```

### Engraved (sunken)
```scad
// Subtract from surface with difference
difference() {
    base_part();
    translate([x, y, surface_z - 0.3])
        linear_extrude(0.5)
            text("LABEL", size=5, halign="center", valign="center",
                 font="Liberation Sans:style=Bold");
}
```
