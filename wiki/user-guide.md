# User Guide: From Idea to 3D Print

This guide helps you work with your AI design assistant to go from "I need a thing" to a printed part on your desk.

## What You'll Need

- **Digital calipers** ($15-30) for measuring objects your part will interact with
- **A 3D printer** (or access to a printing service)
- **Claude Code** (or another AI coding assistant)
- **OpenSCAD** (installed via `./scripts/setup.sh`)

## The Process

### Step 1: Describe What You Need

Start with the **purpose**, not the shape. The AI will figure out the shape.

**Good descriptions:**
- "I need a wall mount for my Raspberry Pi 4 that holds it vertically"
- "I broke the battery cover on my remote -- it's 52mm x 28mm inside"
- "I want a desk organizer with slots for 4 pens and a phone"
- "I need a bracket to attach a GoPro to a 25mm handlebar"

**What to include:**
- What the part does
- What it attaches to / holds / fits around
- How big the thing it interacts with is
- Whether it needs to be strong, flexible, waterproof, etc.
- Any aesthetic preferences (rounded corners, minimal, industrial)

**You don't need to know:**
- OpenSCAD syntax
- CAD terminology
- Exact shapes or geometry
- How to specify technical details -- the AI will ask

### Step 2: Answer the AI's Questions

The AI will ask you to clarify things. Common questions and how to answer them:

**"What are the dimensions of X?"**
Measure with calipers. If you don't have calipers, describe what you're measuring:
- "It's about as thick as a pencil"
- "It's 2 credit cards wide"
- "It's the same size as an AA battery"

See [Reference Dimensions](reference-dimensions.md) for common object sizes.

**"How tight should the fit be?"**
Think about how you want the parts to go together:
- "It should snap in and stay" → press/snug fit
- "I need to slide it on and off easily" → loose fit
- "It should be a firm push to insert" → tight fit
- "It just needs to sit in there loosely" → clearance fit

**"Which direction will force be applied?"**
Think about real use:
- "I'll be hanging it from a hook, so gravity pulls down"
- "It clips onto a shelf edge, so it needs to grip sideways"
- "It's just sitting on a desk, no real forces"

**"What's your printer/material?"**
If you know:
- Printer model (e.g., "Prusa MK4", "Ender 3 V3")
- Material (e.g., "PLA", "PETG", "TPU")
- Nozzle size (usually 0.4mm)
- Layer height (usually 0.2mm)

If you don't know, that's fine. The AI will use safe defaults.

### Step 3: Review the Preview

The AI will write the OpenSCAD code, render it to a preview image, and show you what it looks like. Tell the AI what you think:

**Be specific about problems:**
- "The hole needs to be bigger -- the bolt doesn't fit"
- "The wall is too thin, it'll break"
- "The slots are too close together"
- "Can you round off those sharp edges?"
- "It looks good but make it 10mm taller"

**Be specific about what works:**
- "The base is perfect, don't change that"
- "The screw holes are in the right spot"

### Step 4: Test Print

Before printing the final version:

1. **Print a test piece** for critical fits (the AI can generate one)
2. **Try the fit** with the actual object/screw/connector
3. **Report back** -- "the M3 screw was too tight" or "the phone rattles"
4. **The AI adjusts** and you print again

This test-print-adjust loop is normal. Professional engineers do this too.

### Step 5: Export and Print

When the design looks right:
- The AI exports to STL or 3MF
- Import into your slicer (Cura, PrusaSlicer, etc.)
- Set your print settings and print

## Learning Along the Way

### Concepts the AI Can Explain

Ask about anything you don't understand:

- "What does wall thickness mean and why does it matter?"
- "Why did you add that small offset to the hole?"
- "What's the difference between union and difference?"
- "Why did you use hull() there?"
- "What does $fn do?"
- "How do I make this stronger?"
- "Why does my print have gaps at the top?"

### Building Your Skills

As you work on more projects, you'll naturally pick up:

1. **Spatial vocabulary** -- how to describe 3D shapes and positions
2. **Measurement habits** -- what to measure and how precisely
3. **Material intuition** -- what's strong enough, what's too thin
4. **Tolerance sense** -- how much gap different fits need
5. **Design thinking** -- breaking complex shapes into simple operations

### Recording What You Learn

After each project, note:
- What clearance values worked for your printer
- What wall thickness was strong enough
- What material worked best
- Any printer-specific quirks

This helps the AI give you better results on future projects.

## Example Conversations

### Simple: Replacement Part

> **You:** I broke the clip on my laptop stand. It was a small hook that grabs a ledge about 3mm thick. The hook was maybe 15mm wide.
>
> **AI:** I can design a replacement clip. Let me ask a few questions:
> 1. How thick was the original clip material?
> 2. How far did the hook extend over the ledge?
> 3. Does the clip need to flex to snap on, or slide on?
>
> **You:** It was about 2mm thick, hooked over maybe 5mm, and it slid into a slot.
>
> **AI:** Got it. Let me also know: how wide is the slot it slides into? And how deep?

### Medium: Functional Part

> **You:** I want a wall-mounted holder for my electric toothbrush. The handle is round, about 28mm diameter.
>
> **AI:** I'll design a wall mount. A few things to figure out:
> 1. Should it hold the toothbrush upright (bristles up) or hanging (bristles down)?
> 2. How do you want to mount it to the wall? Screws, adhesive tape, or suction?
> 3. Should the toothbrush drop in from the top, or slide in from the front?
>
> **You:** Bristles up, two screws, and drop in from the top. Also can you make a spot for the charger cable?

### Complex: Multi-Part Assembly

> **You:** I need an enclosure for a Raspberry Pi 4 with a cooling fan and room for a small HAT board on top.
>
> **AI:** Nice project. I'll need to know:
> 1. What size fan? (Common sizes: 25mm, 30mm, 40mm)
> 2. Which HAT board? (So I can check its dimensions and connector position)
> 3. Do you need access to the GPIO pins, or can they be enclosed?
> 4. What ports need to be accessible? (USB, HDMI, Ethernet, power?)
> 5. How should it open? Snap-fit lid, screwed lid, or sliding cover?

## Tips for Best Results

1. **Measure twice** -- incorrect measurements are the #1 cause of parts that don't fit
2. **Start simple** -- get the basic shape right before adding details
3. **Test critical fits** -- always print a small test piece before the full model
4. **Be specific** -- "make it bigger" is vague; "add 5mm to the height" is actionable
5. **Mention constraints** -- "I only have PLA" or "my printer's max is 220x220mm"
6. **Share photos** -- if you can describe what you're looking at, the AI can help better
7. **Iterate** -- expect 2-3 versions. Even experienced engineers rarely get it perfect on the first try
