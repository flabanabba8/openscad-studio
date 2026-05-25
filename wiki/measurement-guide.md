# Measurement Guide

How to measure real-world objects so you can design parts that fit.

## The One Tool You Need

A **digital caliper** ($15-30) is the single most important tool for 3D printing design. It measures:

- **Outside dimensions** (large jaws) -- width of a bolt head, diameter of a tube, thickness of a phone
- **Inside dimensions** (small jaws) -- diameter of a hole, width of a slot, inside of a tube
- **Depth** (depth rod) -- how deep a pocket goes, length of a blind hole

Most switch between **mm** and **inches** with a button. Always use **millimeters** -- that's what OpenSCAD and slicers expect.

### How to Use Calipers

1. **Zero** the calipers fully closed before each session
2. **Clean** both the tool and the object
3. Open the jaws, place around the object, close gently until firm contact
4. **Don't squeeze** -- overtightening deforms soft materials and gives wrong readings
5. **Take 3 measurements** at different spots and average them
6. Read the display -- that's your dimension

### What to Measure

When measuring an object you want to fit something to:

| Feature | How to Measure | What to Record |
|---------|----------------|----------------|
| Overall size | Outside jaws across longest/widest/tallest points | Length, width, height |
| Hole diameter | Inside jaws expanded into the hole | Inner diameter |
| Wall thickness | Outside jaws across the wall | Thickness |
| Slot width | Inside jaws in the slot | Width |
| Depth/recess | Depth rod into the pocket | Depth |
| Screw hole | Inside jaws or drop in known drill bits | Diameter |
| Round object | Outside jaws across the widest point | Diameter |
| Spacing between holes | Outside jaws between near edges, add one hole diameter | Center-to-center distance |

### Without Calipers

If you don't have calipers yet:

- **Ruler/tape measure** -- good to ~1mm accuracy, fine for rough sizing
- **Coins as reference** -- US quarter = 24.26mm diameter, penny = 19.05mm
- **Paper method** -- wrap paper around a cylinder, mark overlap, measure flat = circumference. Divide by pi (3.14) for diameter
- **Graph paper** -- place object on mm graph paper and trace
- **Known objects** -- credit card = 85.6 x 53.98 x 0.76mm

## How to Describe What You Need

When asking for a 3D printed part, these are the key things to communicate:

### 1. What is it for?

Start with the **purpose**, not the shape. Say:
- "I need a holder for my soldering iron" (not "make me a cylinder with a hole")
- "I need a bracket to mount a sensor to a 20mm rail" (not "make an L-shaped thing")

The purpose tells the designer what matters most (strength, precision, flexibility, etc.).

### 2. What does it connect to?

**Mating parts** define your critical dimensions:
- "It needs to fit over a 25mm diameter pipe"
- "It mounts with M3 screws, 40mm apart"
- "It holds an 18650 battery"
- "It clips onto a 1.5mm thick shelf edge"

### 3. How tight should the fit be?

| Fit Type | Description | Example |
|----------|-------------|---------|
| **Snug/press** | Stays put by friction | Battery holder, pen cap |
| **Sliding** | Moves freely but not floppy | Drawer, telescope tube |
| **Loose** | Falls out on its own | Funnel, cover that lifts off |
| **Snap** | Clicks in place, removable | Phone case, lid clip |

### 4. What are the critical dimensions?

Not everything matters equally. Identify:
- **Must be exact** -- screw holes, mating surfaces, board mounting
- **Should be close** -- overall size, pocket depth
- **Flexible** -- aesthetic dimensions, non-functional features

### 5. Is there a direction it can't be weak?

FDM prints are weakest along layer lines (the Z-axis). If your part will be pulled or stressed in a specific direction, mention it so the design can account for print orientation.

## Understanding Tolerances

### Why Parts Don't Match the CAD Exactly

FDM printers have inherent inaccuracy:
- **External dimensions**: typically ±0.2mm of designed size
- **Holes**: print 0.1-0.3mm **undersized** (the nozzle path inscribes a polygon, not a perfect circle)
- **First layer squish**: bottom features may be slightly wider/shorter

### Clearance: The Gap You Design In

Clearance is the **intentional space** between parts. It's separate from printer accuracy.

| Fit Type | Clearance | Use Case |
|----------|-----------|----------|
| Press fit | 0 to +0.1mm | Permanent assembly, bearing seats |
| Tight fit | +0.1 to +0.15mm | Parts that stay together, light press |
| Snug fit | +0.2mm | Removable but secure |
| Normal fit | +0.25mm | General purpose, easy assembly |
| Loose fit | +0.3 to +0.5mm | Sliding parts, things that need to move freely |
| Very loose | +0.5mm+ | Covers, funnels, non-precision fits |

### Nozzle-Based Rule of Thumb

A practical approach from engineering literature: base clearance on your **extrusion width** (typically ≈ nozzle diameter):

- **Sliding fit**: 1x extrusion width (~0.4mm with 0.4mm nozzle)
- **Free-running fit**: 2x extrusion width (~0.8mm)

This scales naturally with your nozzle size.

### Test Prints

**Always print a test for critical fits.** A tolerance test block takes 10 minutes and saves hours:

```scad
// Tolerance test: cylinder + holes at different clearances
module tolerance_test(d=10) {
    // Pin
    cylinder(h=10, d=d);
    // Holes with increasing clearance
    for (i = [0:5]) {
        tol = i * 0.1;  // 0.0, 0.1, 0.2, 0.3, 0.4, 0.5
        translate([d + 5 + i * (d + 5), 0, 0])
        difference() {
            cube([d + 4, d + 4, 10], center=true);
            cylinder(h=11, d=d + tol, center=true);
        }
    }
}
tolerance_test();
```

Print this, try pushing the pin into each hole, and note which clearance gives you the fit you want for your specific printer and material.

## Common Mistakes

| Mistake | Result | Fix |
|---------|--------|-----|
| Measuring with a ruler for precision parts | Parts don't fit | Use digital calipers |
| Not accounting for hole undersizing | Screws don't go in | Add 0.2-0.4mm to hole diameters |
| Designing at exact dimensions | Parts too tight | Add clearance based on fit type |
| Measuring a worn/damaged original | New part doesn't fit either | Measure the mating surface instead |
| Using inches in OpenSCAD | Part is 25x too small/large | Always use millimeters |
| Measuring once | Random error ruins the part | Measure 3 times, average |
| Forgetting material thickness | Enclosures too small inside | Subtract 2x wall thickness for interior |

## Step-by-Step: Measuring for a Replacement Part

1. **Identify what the part connects to** -- measure the mating surfaces, not the broken part
2. **Measure the mating dimensions** with calipers -- holes, shafts, slots
3. **Sketch the basic shape** -- doesn't need to be pretty, just label dimensions
4. **Note the critical vs. flexible dimensions** -- what must be exact?
5. **Decide on fit type** for each interface -- press, snug, loose?
6. **Add clearance** to your measurements based on fit type
7. **Describe the purpose** to the AI -- it can infer structural requirements
8. **Print a test piece** for critical fits before the full part
