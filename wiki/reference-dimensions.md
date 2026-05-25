# Reference Dimensions

Common real-world dimensions for designing parts that interact with standard objects. All measurements in **millimeters**.

## Metric Fasteners (Screws, Bolts, Nuts)

### Screw Dimensions

| Size | Major Diameter | Coarse Pitch | Clearance Hole | Close Hole | Tap Drill |
|------|---------------|-------------|----------------|------------|-----------|
| M2 | 2.0 | 0.4 | 2.4 | 2.2 | 1.6 |
| M2.5 | 2.5 | 0.45 | 2.9 | 2.7 | 2.05 |
| M3 | 3.0 | 0.5 | 3.4 | 3.2 | 2.5 |
| M4 | 4.0 | 0.7 | 4.5 | 4.3 | 3.3 |
| M5 | 5.0 | 0.8 | 5.5 | 5.3 | 4.2 |
| M6 | 6.0 | 1.0 | 6.6 | 6.4 | 5.0 |
| M8 | 8.0 | 1.25 | 8.4 | 8.2 | 6.8 |

### Socket Head Cap Screw (SHCS) Heads

| Size | Head Diameter | Head Height |
|------|--------------|-------------|
| M2 | 3.8 | 2.0 |
| M2.5 | 4.5 | 2.5 |
| M3 | 5.5 | 3.0 |
| M4 | 7.0 | 4.0 |
| M5 | 8.5 | 5.0 |
| M6 | 10.0 | 6.0 |
| M8 | 13.0 | 8.0 |

### Hex Nuts

| Size | Width Across Flats | Height |
|------|-------------------|--------|
| M2 | 4.0 | 1.6 |
| M2.5 | 5.0 | 2.0 |
| M3 | 5.5 | 2.4 |
| M4 | 7.0 | 3.2 |
| M5 | 8.0 | 4.7 |
| M6 | 10.0 | 5.2 |
| M8 | 13.0 | 6.8 |

### Heat-Set Inserts (Typical)

| Screw Size | Insert OD | Insert Length | Hole Diameter | Hole Depth |
|------------|-----------|--------------|---------------|------------|
| M2 | 3.5 | 3.0 | 3.2 | 3.5 |
| M2.5 | 4.0 | 4.0 | 3.6 | 4.5 |
| M3 | 4.6 | 5.0 | 4.1 | 5.5 |
| M4 | 6.3 | 6.0 | 5.6 | 6.5 |
| M5 | 7.1 | 7.0 | 6.4 | 7.5 |

*Note: Insert dimensions vary by manufacturer. Always measure your specific inserts.*

## Batteries

| Type | Diameter | Length | Notes |
|------|----------|--------|-------|
| AAA | 10.5 | 44.5 | Alkaline |
| AA | 14.5 | 50.5 | Alkaline |
| C | 26.2 | 50.0 | Alkaline |
| D | 34.2 | 61.5 | Alkaline |
| 9V | 26.5 x 17.5 | 48.5 | Rectangular |
| CR2032 | 20.0 | 3.2 | Coin cell |
| CR2025 | 20.0 | 2.5 | Coin cell |
| CR123A | 17.0 | 34.5 | Lithium |
| 18650 | 18.0-18.6 | 65.0-65.5 | Li-ion (unprotected) |
| 18650 (protected) | 18.5-19.0 | 67.0-70.0 | Li-ion with circuit board |
| 21700 | 21.0 | 70.0 | Li-ion |
| 14500 | 14.0 | 50.0 | Li-ion (AA size) |

*Add 0.5-1.0mm clearance to battery holder dimensions for easy insertion/removal.*

## Electronics Boards

### Arduino

| Board | PCB Size (mm) | Mounting Holes | Hole Diameter |
|-------|--------------|----------------|---------------|
| Uno R3 | 68.6 x 53.4 | 4 | 3.2 (M3) |
| Nano | 43.2 x 18.5 | 0 (breadboard pins) | -- |
| Mega 2560 | 101.5 x 53.3 | 4 | 3.2 (M3) |
| Micro | 48.3 x 17.8 | 0 | -- |
| Leonardo | 68.6 x 53.3 | 4 | 3.2 (M3) |

### Arduino Uno Mounting Hole Positions (from bottom-left)
```
[14.0, 2.54], [66.04, 7.62], [66.04, 35.56], [15.24, 50.8]
```

### Raspberry Pi

| Board | PCB Size (mm) | Mounting Holes | Hole Spacing | Hole Diameter |
|-------|--------------|----------------|--------------|---------------|
| Pi Zero / Zero W | 65.0 x 30.0 | 4 | 58.0 x 23.0 | 2.75 (M2.5) |
| Pi 3B / 3B+ | 85.0 x 56.0 | 4 | 58.0 x 49.0 | 2.75 (M2.5) |
| Pi 4B | 85.0 x 56.0 | 4 | 58.0 x 49.0 | 2.75 (M2.5) |
| Pi 5 | 85.0 x 56.0 | 4 | 58.0 x 49.0 | 2.75 (M2.5) |
| Pi Pico | 51.0 x 21.0 | 4 | 47.0 x 11.4 | 2.1 (M2) |

### Common Breakout Boards

| Board | Approximate Size (mm) |
|-------|-----------------------|
| ESP32 DevKit | 55 x 28 |
| ESP8266 NodeMCU | 49 x 26 |
| Adafruit Feather | 51 x 23 |
| Teensy 4.0 | 35.6 x 17.8 |

## Smartphones (Typical Ranges)

Modern smartphones vary widely, but these ranges cover most:

| Dimension | Small Phone | Average Phone | Large Phone |
|-----------|-------------|---------------|-------------|
| Width | 60-67 | 68-74 | 75-80 |
| Height | 125-140 | 145-158 | 160-170 |
| Thickness | 7.5-8.5 | 8.0-9.5 | 8.5-12.0 |

*Always measure the specific phone. Cases add 1-3mm to each dimension.*

**Common reference phones (with case, approximate):**
- iPhone SE/13 mini: ~135 x 67 x 9
- iPhone 15/16: ~150 x 73 x 9
- iPhone 15/16 Pro Max: ~163 x 80 x 10
- Samsung Galaxy S24: ~150 x 72 x 9
- Samsung Galaxy S24 Ultra: ~163 x 80 x 10

## USB Connectors

| Type | Width | Height | Depth (plug) |
|------|-------|--------|-------------|
| USB-A | 12.0 | 4.5 | 16.0 |
| USB-B | 12.0 | 11.0 | 16.0 |
| USB-C | 8.4 | 2.6 | 7.5 |
| Micro-USB | 6.9 | 1.8 | 7.0 |
| Mini-USB | 6.8 | 3.0 | 8.0 |

*For port cutouts, add 1-2mm clearance on each side.*

## Common Round Objects

| Object | Diameter | Notes |
|--------|----------|-------|
| Pen/pencil | 7-8 | Standard writing instrument |
| Marker (fine) | 10-12 | Sharpie-size |
| Marker (thick) | 18-22 | Whiteboard marker |
| Dowel rod | 6, 8, 10, 12 | Standard sizes |
| Broom handle | 22-25 | Standard US |
| PVC pipe 1/2" | 21.3 OD / 15.8 ID | Schedule 40 |
| PVC pipe 3/4" | 26.7 OD / 20.9 ID | Schedule 40 |
| PVC pipe 1" | 33.4 OD / 26.6 ID | Schedule 40 |

## FDM Design Constraints

### Minimum Feature Sizes (0.4mm nozzle)

| Feature | Minimum | Recommended |
|---------|---------|-------------|
| Wall thickness | 0.8 | 1.2-2.0 |
| Feature/detail | 1.8 | 2.0+ |
| Pin/boss diameter | 2.0 | 3.0+ |
| Hole diameter (vertical) | 1.0 | 2.0+ |
| Hole diameter (horizontal) | 2.0 | 3.0+ |
| Slot/groove width | 0.8 | 1.0+ |
| Fillet radius | 0.5 | 1.0+ |

### Text and Engraving

| Feature | Minimum Width | Minimum Depth/Height | Recommended Font Size |
|---------|--------------|---------------------|-----------------------|
| Embossed (raised) | 0.9 | 0.5 | 8mm+ |
| Engraved (sunken) | 0.5 | 0.5 | 6mm+ |
| Vertical text | 0.9 | 0.5 | 8mm+ |

### Overhangs and Bridges

| Feature | Limit | Notes |
|---------|-------|-------|
| Max overhang without support | 45 degrees | Some printers handle up to 60 |
| Max bridge span | 10mm reliable | Up to 30mm with sag |
| Max unsupported edge | 1.2mm | Beyond this needs support |

### Fit and Clearance Summary

| Fit Type | Gap (mm) | Use Case |
|----------|----------|----------|
| Press/interference | 0.0 | Permanent, bearing seats |
| Tight | 0.1-0.15 | Friction hold, removable with effort |
| Snug | 0.2 | Secure but removable |
| Normal | 0.25 | General purpose |
| Sliding | 0.3-0.4 | Moving parts, drawers |
| Loose | 0.5+ | Easy assembly, covers |

## Everyday Objects as Size References

When you don't have calipers, these are useful comparison objects:

| Object | Dimension |
|--------|-----------|
| Credit card | 85.6 x 54.0 x 0.76 |
| US quarter | 24.26 diameter x 1.75 thick |
| US penny | 19.05 diameter x 1.52 thick |
| US nickel | 21.21 diameter x 1.95 thick |
| Standard paper (A4) | 210 x 297 |
| Standard paper (Letter) | 215.9 x 279.4 |
| SD card | 32.0 x 24.0 x 2.1 |
| MicroSD card | 15.0 x 11.0 x 1.0 |
| LEGO brick (1x1) | 7.8 x 7.8 x 11.4 (with stud) |
| LEGO stud spacing | 8.0 center-to-center |
