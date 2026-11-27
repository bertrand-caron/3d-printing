# Soap Dispenser Holder

This object was designed to hold soap dispensers I purchased on [Amazon](https://www.amazon.com.au/dp/B0BCKDQKRH), plus two electric toothbrushes (Braun / Oral-B handles) and a comb.

It is fitted in my van: it rests on the kitchen counter and is screwed through its back wall into the vertical surface behind it.

## Files

- `Soap_Dispenser_Holder.scad`: parametric source (OpenSCAD; all options are in the Customizer).
- `Soap_Dispenser_Holder.stl`: the holder with default settings (138 x 72.8 x 77.4 mm).
- `Soap_Dispenser_Holder_fit_test.stl`: thin-walled toothbrush tubes + comb slit, full height, to test the fits.

Other variants can be exported from the command line, e.g.:

```sh
openscad -D 'PART="bottle_test"' -o bottle_test.stl Soap_Dispenser_Holder.scad
openscad -D ACCESSORIES_ON_LEFT=false -o right.stl Soap_Dispenser_Holder.scad
```

## v2 design

v1 (4 bottles, black PLA) deformed from the heat in the van, rattled (2 mm clearance) and cracked at the top of a triangle cutout, where only 5 mm of material was left above a sharp apex. v2 addresses all of these.

### Layout

- `NUM_BOTTLES` (default 2), `NUM_TOOTHBRUSHES` (default 2) and `COMB_SLIT` (default on).
- `ACCESSORIES_ON_LEFT` (default `true`): toothbrushes and comb on the left or right, seen from the front (the side with the triangle cutouts). The whole model is mirrored, so screws and cutouts stay consistent.
- `PART`: `"full"`, `"fit_test"` or `"bottle_test"` (bottom 12 mm of the bottle bays).

### Fits

- **Bottles** (`BOTTLE_DIMENSIONS = [45, 67, 75]`): 0.5 mm clearance per side. Measure the actual bottles with calipers if in doubt: if the nominal size is off, clearance will not fix the fit.
- **Toothbrushes:** handle is 25 mm at the base and 28 x 27.5 mm at rim height (75 mm above the base, as it stands on the floor). The bore is tapered: 1.0 mm clearance per side at the bottom (generous, in case the handle bulges between the two measured points) and 0.5 mm at the top, plus a 1 mm lead-in chamfer and an 8 mm drain hole. If a brush stops above the floor, increase `TB_BOTTOM_CLEARANCE` / `TB_TOP_CLEARANCE`.
- **Comb** (3 mm thick, 30 mm wide, standing on its end): the slit is a wedge, 3.8 mm wide at the rim narrowing to 2.5 mm at the floor, so the comb drops in and jams on both faces about 30 mm above the floor: no rattle. 0.1 mm of thickness error only moves the stop by ~6 mm. Tune with `COMB_BOTTOM_INTERFERENCE` (lower if it grips too hard, higher if it drops to the bottom). The slit is open at the bottom so water and fluff fall out. Its faces stay solid on purpose (teeth would snag in slots, and the wedge needs both faces).
- Clearances already account for ASA shrinking ~0.5–0.7%: **do not enable shrinkage compensation in the slicer.**

### Structure and material

- ASA is ~40% less stiff than PLA but tougher and heat resistant to ~95–100 °C; loads are small, so walls are sized as multiples of a 0.4 mm line: 2.4 mm outer walls and floor (6 lines), 1.6 mm dividers, tubes and ribs (4 lines).
- **Triangle cutouts** have rounded corners and leave an 8 mm solid band under the rim, matching the bottom band. `WINDOW_TOP_MARGIN` is measured to the tip of the rounded apex (rounding a tall narrow triangle otherwise pulls the tip down by ~10 mm).
- **Toothbrush/comb zone** is hollow: 1.6 mm tubes and comb sleeve, tied to the walls by ribs, open at the top and bottom so anything falling in drops through (wipe under the holder occasionally). The tubes have 4 vertical slots each (between the ribs), which also help the handles dry.
- Walls around the toothbrush/comb zone are solid by default (`ACCESSORY_WINDOWS = true` adds triangles, ~6 g, but busier look, more splashes, less stiff). The end wall next to the comb always stays solid: the comb sleeve is merged into it.
- **Drain channels** (`DRAIN_CHANNELS`): 1.2 mm deep channels front to back under each bay (10 mm wide) and under the toothbrush tubes (6 mm, narrower than the drain hole so the hole edge starts on the bed). They act as feet without needing supports.
- **Chamfers:** 2 mm 45° where the bay walls meet the floor (no grime corner, no stress corner), 0.5 mm on the bottom outer edge (hides elephant foot), 0.4 mm on the top edges.
- Default model: ~128 cm³ (slicer: **122 g** of ASA), vs 238 cm³ for a solid 3 mm version. The cutouts are roughly print-time neutral: they save little extrusion but add no loops.

### Mounting

- `SCREW_MOUNT` (default `"back"`; also `"floor"`, `"both"`, `"none"`): 4 x **6g x 10 mm countersunk** screws (4.0 mm hole, 7.5 mm 90° countersink, head on the inside).
- The holder **rests on the counter** (which carries the weight); the screws only stop it tipping or sliding.
- Screws sit at the centre of the two end bays, 15.4 mm and 55.7 mm from the bottom, **lined up with the front triangle cutouts so a straight screwdriver reaches them through the front**.
- Back wall of the screw bays is solid by default (`BACK_STRAP_SLOTS = true` adds slots either side of a 12 mm screw strap: only ~5 g saved, and it weakens the mounting face).
- Installation: put the holder in place, drill pilot holes in the panel through the back holes, then screw through the front cutouts. A 10 mm screw leaves ~7.5 mm in the panel: use at least 9 mm plywood (or hit a batten).

## Printing (Qidi Q2, ASA)

Printed on a Qidi Q2 (heated chamber and bed) with OrcaSlicer, Overture ASA. The default model sliced at 0.16 mm: **484 layers, 5 h 22 min, 122 g**.

- **Orientation:** upright, on its floor. **Supports: off** (the "With Supports" process preset would add tree supports in the cutout tips). Nothing needs support: triangle sides are ~78°, slots and holes have rounded tops, the toothbrush and comb chamfers are 45°, the comb slit widens upwards, and the drain channels are short (6–10 mm) bridges.
- **Temperatures:** chamber 60 °C (let it heat soak), bed 105 °C first layer then 100 °C, nozzle 255 °C.
- **Cooling:** part fan 10–80%, off for the first 3 layers, auxiliary fan off.
- **Layers:** 0.16 mm (0.2 mm first layer) for smoother cutout tops and chamfers, or 0.20 / 0.24 mm to print faster (floor and channel heights are whole layers at both). **No adaptive layer height:** the model is almost all vertical walls.
- **Walls:** **Arachne** wall generator (Process > Quality > Wall generator, with Advanced mode on), 3–4 wall loops: every wall prints as solid lines.
- **Bottom shell:** ≥ 2.4 mm (15 layers at 0.16, 12 at 0.20) so the floor is solid. **Top shell:** default (4–6 layers). **Infill:** irrelevant (almost no sparse regions), default 15%.
- **Brim:** optional with the heated chamber; 3 mm at the corners is cheap insurance.
- **Seam:** back (on the face against the panel) rather than aligned.
- Elephant foot compensation (0.15 mm) is fine alongside the bottom chamfer. **Shrinkage compensation: off.**
- Suggested order: `fit_test` (~50 g), then `bottle_test`, then the full holder.
