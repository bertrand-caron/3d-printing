# Soap Dispenser Holder

This object was designed to hold soap dispensers I purchased on [Amazon](https://www.amazon.com.au/dp/B0BCKDQKRH), plus two electric toothbrushes (Braun / Oral-B handles), a comb and (as an add-on module) a toothpaste tube.

It is fitted in my van: it rests on the kitchen counter and is screwed through its back wall into the vertical surface behind it.

## Files

- `Soap_Dispenser_Holder.scad`: parametric source (OpenSCAD; all options are in the Customizer).
- `Soap_Dispenser_Holder.stl`: the holder with default settings (138 x 72.8 x 77.4 mm).

Generated locally and git-ignored (`*.stl`), re-export them from the `.scad` with the `PART` option:

- `Soap_Dispenser_Holder_fit_test.stl` (`PART = "fit_test"`): thin-walled toothbrush tubes + comb slit, full height, to test the fits.
- `Soap_Dispenser_Holder_toothpaste.stl` (`PART = "toothpaste"`): toothpaste module, printed separately and mounted to the left of the holder (38.5 x 72.8 x 77.4 mm).
- `Soap_Dispenser_Holder_toothpaste_preview.stl` (`PART = "toothpaste_preview"`) and `Soap_Dispenser_Holder_toothpaste_tube.stl` (`PART = "toothpaste_tube"`): the module with an approximate tube in it, and the tube on its own. Visualisation only, do not print.

```sh
openscad -D 'PART="bottle_test"' -o bottle_test.stl Soap_Dispenser_Holder.scad
openscad -D 'PART="toothpaste"' -o Soap_Dispenser_Holder_toothpaste.stl Soap_Dispenser_Holder.scad
openscad -D ACCESSORIES_ON_LEFT=false -o right.stl Soap_Dispenser_Holder.scad
```

## v2 design

v1 (4 bottles, black PLA) deformed from the heat in the van, rattled (2 mm clearance, I had to add furniture pads) and cracked at the top of a triangle cutout, where only 5 mm of material was left above a sharp apex. v2 addresses all of these.

### Layout

- `NUM_BOTTLES` (default 2), `NUM_TOOTHBRUSHES` (default 2, stacked front to back in a column; extra columns are added as needed) and `COMB_SLIT` (default on).
- `ACCESSORIES_ON_LEFT` (default `true`): toothbrushes and comb on the left or right, seen from the front (the side with the triangle cutouts). The whole model is mirrored, so screws and cutouts stay consistent.
- `PART`: `"full"`, `"fit_test"`, `"bottle_test"` (bottom 12 mm of the bottle bays), `"toothpaste"`, `"toothpaste_preview"` or `"toothpaste_tube"`.
- `TOOTHPASTE` (default `false`): also include the toothpaste module, to the left of the holder, in the `"full"` part (for a single print in future).

### Fits

- **Bottles** (`BOTTLE_DIMENSIONS = [45, 67, 75]`): 0.5 mm clearance per side. v1's 2 mm was far too loose; 0.2 mm was considered but rejected, since ASA shrinkage (~0.3–0.45 mm over these sizes) and wall bulge would make it a jam fit, and the bottles come out for refilling. 0.5 mm leaves ~0.2–0.3 mm real clearance after printing. Measure the actual bottles with calipers if in doubt: if the nominal size is off, clearance will not fix the fit.
- **Toothbrushes:** handle is 25 mm at the base and 28 x 27.5 mm at rim height (75 mm above the base, since it stands on the 2.4 mm floor of a 77.4 mm holder). The bore is tapered (round at the base, slightly oval at the rim, long axis along the row): 1.0 mm clearance per side at the bottom and 0.5 mm at the top (first drafted at 1.5 / 1.0 mm, then tightened). The bottom stays more generous because the flare was only measured at two points and could bulge in between; the taper is forgiving (a tight bore just makes the brush sit slightly higher), and some gap lets air reach the drain so it dries. Plus a 1 mm lead-in chamfer and an 8 mm drain hole. If a brush stops above the floor, increase `TB_BOTTOM_CLEARANCE` / `TB_TOP_CLEARANCE`.
- **Comb** (3 mm thick, 30 mm wide spine-to-tooth-tips, standing on its end with its long side vertical): the slit is a wedge, 3.8 mm wide at the rim narrowing to 2.5 mm at the floor, so the comb drops in and jams on both faces about 30 mm above the floor: no rattle. 0.1 mm of thickness error only moves the stop by ~6 mm, so it tolerates print and shrinkage variation. Tune with `COMB_BOTTOM_INTERFERENCE` (lower if it grips too hard, higher if it drops to the bottom). The slit is open at the bottom so water and fluff fall out, and has a 0.8 mm lead-in chamfer. Its faces stay solid on purpose (teeth would snag in slots, and the wedge needs both faces). Alternatives considered but not built: a printed flexure tab pressing the comb against one face, or a glued felt/TPU strip.
- Clearances already account for ASA shrinking ~0.5–0.7%: **do not enable shrinkage compensation in the slicer.**

### Structure and material

- ASA is ~40% less stiff than PLA (~2.0–2.3 vs 3.5 GPa) with similar strength, but tougher and heat resistant to ~95–100 °C (PLA softens around 55 °C). v1 failed from heat and a stress concentration, not wall thickness, and loads are small, so walls are sized as multiples of a 0.4 mm line: 2.4 mm outer walls and floor (6 lines), 1.6 mm dividers, tubes and ribs (4 lines). ASA layer adhesion is weaker than PLA's, so solid bands are kept under the rim.
- **Triangle cutouts** (front walls and bay dividers) have 4 mm rounded corners (no sharp apex to start a crack) and leave an 8 mm solid band under the rim, matching the 8 mm bottom band. The top band was briefly 15 mm, but rounding a tall narrow triangle pulls its tip down by ~10 mm, so the real band was ~25 mm: `WINDOW_TOP_MARGIN` is now measured to the tip of the rounded apex. The sides are ~78° from horizontal, so they print without supports.
- **Toothbrush/comb zone** is hollow (it was a solid block: ~150 cm³, 60% of the model): 1.6 mm tubes and comb sleeve, tied by ribs to the divider, end wall, and front and back walls, open at the top and bottom so anything falling in drops through to the counter (wipe under the holder occasionally). Closing the top was considered to keep grime out and rejected: with the bottom open, grime does not collect. The tubes have 4 vertical slots each (between the ribs), which also help the handles dry.
- Walls around the toothbrush/comb zone are solid by default: triangles there (`ACCESSORY_WINDOWS = true`) save ~6 g, but look busier (narrow triangles showing tube curves), let in more splashes and are less stiff. With them on, the front-to-back rib is shortened to between the tubes to free the walls. The end wall next to the comb always stays solid: the comb sleeve is merged into it (side slots there were tried and removed: ~2 g, purely cosmetic).
- **Drain channels** (`DRAIN_CHANNELS`): 1.2 mm deep channels front to back under each bay (10 mm wide) and under the toothbrush tubes (6 mm, narrower than the 8 mm drain hole so the hole edge starts on the bed instead of hanging in a bridge). They were chosen over feet, which would leave the whole floor floating and need supports; channels are just short bridges.
- **Chamfers:** 2 mm 45° where the bay walls meet the floor (no grime corner, no stress corner; bottles with square bottom edges sit 2 mm narrower at the floor, check with `bottle_test`), 0.5 mm on the bottom outer edge (hides elephant foot), 0.4 mm on the top edges.
- **Weight:** ~128 cm³ (slicer: **122 g** of ASA), vs 238 cm³ for a solid 3 mm version (and ~143 g of PLA for the 4-bottle v1). Most of the saving came from thinner walls and hollowing the toothbrush block (~110 g); the slots and cutouts are a small trim. The cutouts are roughly print-time neutral: they save little extrusion, and since they join the outer wall to the open inside rather than adding separate loops, they add little time.

### Toothpaste module

Added after the holder was printed, so it is a separate part with its own screws, matching the holder's height, depth, bands, chamfers and drain channels. It sits against the left end of the holder (the comb end with the default layout).

- Modelled on a **full** Sensodyne Daily Care + whitening (100 g): 45 mm wide, 1 mm thick crimped end, 150 mm from the crimp to the shoulder, then a 7 mm shoulder tapering to a 21 mm tall flip cap (15 mm cylinder, 18 mm across the lid hinge). The body is not a constant oval: it flattens linearly from the shoulder towards the crimp, 30 x 32 mm just above the shoulder (`TP_BODY`) and 24 x 34 mm 45 mm higher, at about the rim (`TP_BODY_UPPER`, `TP_BODY_UPPER_H`).
- The first print was sized from an almost empty tube (a constant 28 x 31 mm oval) and a full tube did not fit: it is wider front to back near the rim (34 mm) and fuller near the shoulder.
- The tube stands **cap down**. Cap up (crimp in a slot at the bottom) was designed first and rejected: most of the length and the heavy cap sat above a 1 mm crimp, and the body flattens as the tube empties, so it would swing and fall. Cap down, the part inside the module (cap, shoulder, lower body) stays round as the tube is squeezed and rolled from the crimp end, the paste and cap keep the weight low, and the paste stays at the nozzle. Downside: the cap sits where drips collect, hence the drain under it (and the flip cap is closed when stored).
- **Fit:** the cap stands on the floor of a round 19 mm cup that is exactly as deep as the cap (21 mm; round so the hinge can face any way, so the cylinder itself is loose). The shoulder sits just above a matching tapered seat (~0.5–2 mm gap) that guides the tube in. The body is held by a tapered oval bore (0.5 mm per side, ~0.3–0.4 mm after shrinkage, `TP_CLEARANCE`) for ~47 mm up to the rim, with a 1 mm lead-in chamfer. The tube goes in from the top, so each section of the bore must let through every section of the tube below it: per axis, the bore never narrows going up. X stays at the full 31 mm (30 + clearance), while Y widens from 33 mm at the shoulder to 35.1 mm at the rim (the measured taper extrapolated to the rim). The tube is held snugly at the bottom (cap cup and lower body); near the rim it has ~3.5 mm of slack per side in X, so it can lean a little that way.
- **Printed (ASA) as above:** the full tube fits but is a bit loose. `TP_BODY = [29, 32]` (instead of `[30, 32]`) would probably have been enough; left as printed. If the cap is shorter than 21 mm, the shoulder simply rests on the seat.
- The bore is a 1.6 mm shell inside the box; the spaces around it are open at the top and drain through holes in the floor. A 6 mm drain under the cap opens into the drain channel.
- **Mounting:** 2 x 6g countersunk screws through the back wall on the centre line, 39.4 mm and 63.4 mm from the bottom (above the shoulder seat), reached with a straight screwdriver through a round-ended slot in the front wall (on the same 8 mm bands as the holder's triangles) and slots in the front and back of the shell (above the shoulder seat only). The front slot was kept over two round 9 mm access holes (it matches the holder better). A triangle would be too narrow at the upper screw on a face this narrow. The end walls are solid (side cutouts removed: ~3 g, cleaner visible end, easier to wipe). Put it against the holder's left end and screw it to the panel; the counter carries its weight.
- 38.5 x 72.8 x 77.4 mm (the first version, 36.5 mm wide, sliced to 47.7 g of ASA, 1 h 38 min at 0.16 mm). The shoulder seat is a ~45° taper and needs no support.
- The preview tube is approximate: it flattens linearly from `TP_BODY` to `TP_BODY_UPPER`, then on to the crimp. That only affects the visualisation, not the module.

### Mounting

- Back wall (`SCREW_MOUNT = "back"`, default) rather than floor: no holes in the counter top, no countersinks in the floor collecting soap, and the holder can still be lifted to clean under once unscrewed. `"floor"`, `"both"` and `"none"` are also available.
- 4 x **6g x 10 mm countersunk** screws (~3.5 mm shank, ~7 mm head): 4.0 mm hole, 7.5 mm 90° countersink (~1.75 mm deep, so the 2.4 mm wall needs no extra pads), head on the inside.
- The holder **rests on the counter** (which carries the weight); the screws only stop it tipping or sliding.
- Screws sit at the centre of the two end bays, 15.4 mm and 55.7 mm from the bottom, **lined up with the front triangle cutouts so a straight screwdriver reaches them through the front**. Placing them by the side walls (stiffer) was considered, but there is no room for a screwdriver in a 68 mm deep bay unless it comes through the front. The upper screw is as high as the cutout allows (12 mm wide there for the screwdriver) since it resists tipping.
- Back wall of the screw bays is solid by default (`BACK_STRAP_SLOTS = true` adds slots either side of a 12 mm screw strap: only ~5 g saved, and it weakens the mounting face).
- Installation: put the holder in place, drill pilot holes in the panel through the back holes, then screw through the front cutouts. A 10 mm screw leaves ~7.5 mm in the panel: use at least 9 mm plywood (or hit a batten).

## Printing (Qidi Q2, ASA)

Printed on a Qidi Q2 (heated chamber and bed) with OrcaSlicer 2.5, Overture ASA (on T1), process "0.16mm Optimal @Qidi Q2 - Better cooling". Holder: **484 layers, 5 h 22 min, 122 g**. Toothpaste module: **1 h 38 min, 47.7 g**.

- **Orientation:** upright, on its floor. **Supports: off.** The "0.20mm Standard @Qidi Q2 - With Supports" preset has tree supports at 40° and only 4 bottom layers: do not use it as is. Nothing needs support: triangle sides are ~78°, slots and holes have rounded tops, the toothbrush, comb and toothpaste chamfers and the shoulder seat are ~45°, the comb slit widens upwards, the tubes widen by < 2°, the horizontal back screw holes print fine sideways, and the drain channels are short (6–10 mm) bridges.
- **Temperatures:** chamber 60 °C (let it heat soak), bed 105 °C first layer then 100 °C, nozzle 255 °C.
- **Cooling:** part fan 10–40% (up to 80% is fine), off for the first 3 layers, auxiliary fan off.
- **Layers:** 0.16 mm (0.2 mm first layer) for smoother cutout tops and chamfers (~25% more layers than 0.20 mm). 0.20 / 0.24 mm print faster and land the floor (2.4 mm) and channels (1.2 mm) on whole layers; at 0.16 mm they are within half a layer, which does not matter since no fit depends on heights. **No adaptive layer height:** the model is almost all vertical walls.
- **Walls:** **Arachne** wall generator (Process > Quality > Wall generator, with Advanced mode on), 3–4 wall loops: every wall prints as solid lines (2.4 mm = 6 lines, 1.6 mm = 4 lines).
- **Bottom shell:** ≥ 2.4 mm (15 layers at 0.16, 12 at 0.20), or set bottom shell thickness to 2.4 mm, so the floor is solid. **Top shell:** default (4–6 layers). **Infill:** irrelevant (almost no sparse regions), default 15%.
- **Brim:** optional with the heated chamber; 3 mm at the corners is cheap insurance.
- **Seam:** back (on the face against the panel) rather than aligned.
- Elephant foot compensation (0.15 mm) is fine alongside the bottom chamfer. **Shrinkage compensation: off.**

### Test prints

Suggested order: `fit_test` (~50 g), then `bottle_test`, then the full holder; the toothpaste module uses the same settings.

- `fit_test`: push a brush all the way down: it should reach the floor with the top at the rim and only slight wobble. If it stops above the floor, note where it catches and loosen that end. Drop the comb in: it should stop ~30 mm above the floor and not rattle.
- `bottle_test`: the bottles should slide in without play and sit flat on the chamfered floor.
