// Soap Dispenser Holder (v2)
// - Parametric number of bottles and toothbrushes
// - Tapered toothbrush bores (Braun / Oral-B style handles)
// - Triangle cutouts kept well away from the top rim and side walls, with rounded corners
// - Designed for ASA (PLA deformed from heat in the van)
//
// Coordinates: X = along the row, Y = depth (front -> back), Z = up.

/* [Part] */
// "full": the holder
// "fit_test": thin-walled copies of the toothbrush bores and comb slit only (full height, to test the fit)
// "bottle_test": bottom ring of the holder only (to test the bottle fit)
// "toothpaste": the toothpaste module only (separate print, own screws)
// "toothpaste_preview": the toothpaste module with an approximate tube in it (to visualise; do not print)
// "toothpaste_tube": the approximate tube on its own, cap down at the origin (to review its shape)
PART = "full"; // ["full", "fit_test", "bottle_test", "toothpaste", "toothpaste_preview", "toothpaste_tube"]
// Wall thickness around the bores / slit for the fit test print
TEST_WALL = 1.6; // mm
// Height of the bottle test print (floor included)
BOTTLE_TEST_HEIGHT = 12; // mm

/* [Toothpaste] */
// Add the toothpaste module to the left of the holder in the "full" part
// (PART = "toothpaste" prints it on its own, e.g. to add to an already printed holder)
TOOTHPASTE = false;
// The tube stands cap down (Sensodyne Daily Care + whitening 100 g, measured full):
// body (oval, short axis along X), then a shoulder tapering to the flip cap.
// The body flattens linearly towards the crimp: TP_BODY just above the shoulder,
// TP_BODY_UPPER at TP_BODY_UPPER_H above the shoulder (~ the rim of the module)
TP_BODY = [30, 32];       // mm
TP_BODY_UPPER = [24, 34]; // mm
TP_BODY_UPPER_H = 45;     // mm
TP_SHOULDER_H = 7;      // mm
TP_CAP_H = 21;          // mm
TP_CAP_D = 18;          // mm (15 mm cylinder, 18 mm across the flip-lid hinge)
// Clearance per side around the body and the cap
TP_CLEARANCE = 0.5; // mm
// Lead-in chamfer at the rim of the bore
TP_CHAMFER = 1; // mm
// Drain hole under the cap
TP_DRAIN_DIAMETER = 6; // mm
// Preview only: tube length from the crimp to the shoulder, crimp width and thickness
TP_TUBE_LENGTH = 150;  // mm
TP_CRIMP = [45, 1];    // mm

/* [Layout] */
// Put the toothbrush holes and comb slit on the left (true) or right (false), seen from the front
ACCESSORIES_ON_LEFT = true;

/* [Bottles] */
// Size of a single bottle [width (X), depth (Y), height (Z)]
BOTTLE_DIMENSIONS = [45, 67, 75];
// Number of bottles in the row
NUM_BOTTLES = 2;
// Clearance between bottle and walls, per side
INTERNAL_CLEARANCE = 0.5; // mm (v1 used 2 mm: far too loose; ASA shrink eats ~0.2-0.3 mm of this)

/* [Toothbrushes] */
// Number of toothbrush bores (0 to disable)
NUM_TOOTHBRUSHES = 2;
// Diameter of the toothbrush at its base
TB_BASE_DIAMETER = 25; // mm
// Toothbrush size at rim height (long axis along X, short axis along Y)
TB_TOP_LONG = 28;   // mm
TB_TOP_SHORT = 27.5; // mm
// Clearance per side at the bottom of the bore (generous: the flare may not be linear)
TB_BOTTOM_CLEARANCE = 1.0; // mm
// Clearance per side at the top of the bore
TB_TOP_CLEARANCE = 0.5; // mm
// Lead-in chamfer at the top of each bore
TB_CHAMFER = 1.0; // mm
// Drain hole at the bottom of each bore (0 to disable)
TB_DRAIN_DIAMETER = 8; // mm

/* [Comb] */
// Add a comb slit at the far end (comb stands on its end, spine and teeth side by side in the slit)
COMB_SLIT = true;
// Nominal comb thickness (spine)
COMB_THICKNESS = 3; // mm
// Comb width, spine edge to tooth tips (slit length)
COMB_WIDTH = 30; // mm
// Anti-rattle wedge: the slit tapers from COMB_THICKNESS + COMB_TOP_CLEARANCE at the rim
// down to COMB_THICKNESS - COMB_BOTTOM_INTERFERENCE at the floor, so the comb drops in and
// jams on both faces partway down. 0.1 mm of real thickness error moves the stop ~6 mm.
COMB_TOP_CLEARANCE = 0.8;      // mm (total, not per side)
COMB_BOTTOM_INTERFERENCE = 0.5; // mm
// Clearance at each end of the slit (along its length)
COMB_END_CLEARANCE = 0.5; // mm
// Lead-in chamfer at the top of the slit
COMB_CHAMFER = 0.8; // mm

/* [Structure] */
// ASA: ~40% less stiff than PLA but tougher and heat resistant to ~95 C. Loads are small,
// so walls are sized as multiples of a 0.4 mm line: 2.4 = 6 lines, 1.6 = 4 lines.
// Outer walls (front, back, ends)
OUTER_WALL = 2.4; // mm
// Dividers between bottle bays (and between bays and the toothbrush/comb zone)
DIVIDER_WALL = 1.6; // mm
// Floor thickness (countersink for 6g heads is ~1.75 mm deep)
FLOOR_THICKNESS = 2.4; // mm
// Wall of the toothbrush tubes and comb sleeve (the zone around them is hollow)
TUBE_WALL = 1.6; // mm
// Ribs tying the tubes to the outer walls
RIB_THICKNESS = 1.6; // mm
// Outer vertical corner radius
OUTER_RADIUS = 4; // mm
// Inner pocket vertical corner radius
INNER_RADIUS = 2; // mm
// 45 degree chamfer where bay walls meet the floor (no grime-trapping corner, prints without support)
BAY_FLOOR_CHAMFER = 2; // mm
// Chamfer on the bottom outer edge (hides first-layer squish / elephant foot)
BOTTOM_CHAMFER = 0.5; // mm
// Chamfer on the top edges (outer rim and bottle bays)
TOP_CHAMFER = 0.4; // mm

/* [Cutouts] */
// Solid band left at the top of every wall, measured to the tip of the rounded apex
// (the v1 break happened with 5 mm and a sharp apex)
WINDOW_TOP_MARGIN = 8; // mm
// Solid band at the bottom of every wall
WINDOW_BOTTOM_MARGIN = 8; // mm
// Solid band on each side of a window (from the inner face of adjacent walls)
WINDOW_SIDE_MARGIN = 8; // mm
// Rounding radius of the triangle corners (removes the sharp apex)
WINDOW_CORNER_RADIUS = 4; // mm
// Margin between the floor cutout and the bay walls
FLOOR_WINDOW_MARGIN = 8; // mm
// Triangle windows in the back wall of bays without back screws (inner bays, or all bays
// when not back-mounted)
BACK_WINDOWS = true;
// Vertical slots either side of a solid strap in the bays carrying back screws.
// Off by default: saves only ~5 g and weakens the mounting face.
BACK_STRAP_SLOTS = false;
// Width of the solid vertical strap around the back screws (6g head is ~7.5 mm)
SCREW_STRAP_WIDTH = 12; // mm

// Triangle windows in the walls around the toothbrush/comb zone (placed between rib attachments).
// Off by default: ~6 g saved, but the faces look busier, splash more and are less stiff.
ACCESSORY_WINDOWS = false;
// Vertical slots in the toothbrush tubes (between the ribs; also helps handles dry)
TUBE_SLOTS = 4; // [0, 4]
TUBE_SLOT_WIDTH = 6; // mm

/* [Drainage] */
// Channels under the floor (front to back) so water under the holder can dry out
DRAIN_CHANNELS = true;
CHANNEL_WIDTH = 10;  // mm (bridged when printing)
CHANNEL_HEIGHT = 1.2; // mm
// Channel under the toothbrush tubes: narrower than the drain hole so the hole edge starts on the bed
TUBE_CHANNEL_WIDTH = 6; // mm

/* [Mounting] */
// "back": screws through the back wall into a vertical surface (holder rests on the counter)
// "floor": screws through the floor into the counter
SCREW_MOUNT = "back"; // ["back", "floor", "both", "none"]
SCREW_DIAMETER = 4.0;      // mm (clearance hole; sized for 6g ~3.5 mm screws)
SCREW_HEAD_DIAMETER = 7.5; // mm (90 degree countersink; 6g head ~7 mm)
// Floor screws: distance of the screw centre from the bay inner walls
SCREW_INSET = 6; // mm
// Back screws sit at the centre of the end bays, lined up with the front triangle window
// so a screwdriver can reach them straight through it. Minimum window width at the
// screwdriver position (sets the height of the upper screw):
SCREW_ACCESS_WIDTH = 12; // mm
// Gap between the bottom of the window and the lower screw centre
SCREW_ACCESS_BOTTOM = 5; // mm

$fn = 96;

// ---------------------------------------------------------------- derived
EPS = 0.01;

BAY_W = BOTTLE_DIMENSIONS[0] + 2 * INTERNAL_CLEARANCE; // inner bay width (X)
BAY_D = BOTTLE_DIMENSIONS[1] + 2 * INTERNAL_CLEARANCE; // inner bay depth (Y)
WALL_H = BOTTLE_DIMENSIONS[2];
HEIGHT = FLOOR_THICKNESS + WALL_H;
PITCH = BAY_W + DIVIDER_WALL;
DEPTH = BAY_D + 2 * OUTER_WALL;

HAS_ACCESSORIES = NUM_TOOTHBRUSHES > 0 || COMB_SLIT;
BAYS_END = OUTER_WALL + NUM_BOTTLES * BAY_W + (NUM_BOTTLES - 1) * DIVIDER_WALL; // inner face of last bay
ZONE_START = BAYS_END + (HAS_ACCESSORIES ? DIVIDER_WALL : 0);

TB_BOTTOM_D = TB_BASE_DIAMETER + 2 * TB_BOTTOM_CLEARANCE;
TB_TOP_X = TB_TOP_LONG + 2 * TB_TOP_CLEARANCE;
TB_TOP_Y = TB_TOP_SHORT + 2 * TB_TOP_CLEARANCE;
TB_RIM_X = TB_TOP_X + 2 * TB_CHAMFER; // bore size at the rim, chamfer included
TB_RIM_Y = TB_TOP_Y + 2 * TB_CHAMFER;
TB_PER_COLUMN = max(1, floor((BAY_D + TUBE_WALL) / (TB_RIM_Y + TUBE_WALL)));
TB_COLUMNS = NUM_TOOTHBRUSHES > 0 ? ceil(NUM_TOOTHBRUSHES / TB_PER_COLUMN) : 0;
TB_COLUMN_W = TB_RIM_X + TUBE_WALL;

COMB_TOP_W = COMB_THICKNESS + COMB_TOP_CLEARANCE;
COMB_BOTTOM_W = COMB_THICKNESS - COMB_BOTTOM_INTERFERENCE;
COMB_LENGTH = COMB_WIDTH + 2 * COMB_END_CLEARANCE;
COMB_RIM_W = COMB_TOP_W + 2 * COMB_CHAMFER;
COMB_RIM_L = COMB_LENGTH + 2 * COMB_CHAMFER;
COMB_START = ZONE_START + TB_COLUMNS * TB_COLUMN_W;
COMB_CENTER = [COMB_START + COMB_RIM_W / 2, DEPTH / 2];

ZONE_END = COMB_START + (COMB_SLIT ? COMB_RIM_W : 0);
TOTAL_LENGTH = (HAS_ACCESSORIES ? ZONE_END : BAYS_END) + OUTER_WALL;
BOTTLES_LENGTH = BAYS_END + (HAS_ACCESSORIES ? DIVIDER_WALL : OUTER_WALL);

// Front window geometry (shared by all bays), used to place the back screws
WIN_W = BAY_W - 2 * WINDOW_SIDE_MARGIN;
WIN_H = WALL_H - WINDOW_TOP_MARGIN - WINDOW_BOTTOM_MARGIN;
WIN_Z0 = FLOOR_THICKNESS + WINDOW_BOTTOM_MARGIN;

// Rounding the apex of a triangle of base w and height h pulls its tip down by
// r * (sqrt(1 + (2h/w)^2) - 1). Solve for the sharp-triangle height whose rounded tip lands at `target`.
function window_nominal_h(w, target, r, h, n = 10) =
    let(hh = is_undef(h) ? target : h)
    n == 0 ? hh : window_nominal_h(w, target, r, target + r * (sqrt(1 + pow(2 * hh / w, 2)) - 1), n - 1);

WIN_H_NOMINAL = window_nominal_h(WIN_W, WIN_H, WINDOW_CORNER_RADIUS);
SCREW_BACK_Z = [WIN_Z0 + SCREW_ACCESS_BOTTOM, WIN_Z0 + WIN_H_NOMINAL * (1 - SCREW_ACCESS_WIDTH / WIN_W)];

assert(TB_PER_COLUMN * (TB_RIM_Y + TUBE_WALL) - TUBE_WALL <= BAY_D, "toothbrush bores do not fit in the depth");

echo(str("Overall size (X x Y x Z): ", TOTAL_LENGTH, " x ", DEPTH, " x ", HEIGHT, " mm"));
echo(str("Toothbrush layout: ", TB_COLUMNS, " column(s) of up to ", TB_PER_COLUMN));
if (SCREW_MOUNT == "back" || SCREW_MOUNT == "both")
    echo(str("Back screws at bay centres, heights ", SCREW_BACK_Z, " mm from the bottom"));

// ---------------------------------------------------------------- helpers
module rounded_rect(size, r) {
    rr = min(r, size[0] / 2 - EPS, size[1] / 2 - EPS);
    translate([rr, rr]) offset(r = rr) square([size[0] - 2 * rr, size[1] - 2 * rr]);
}

// Triangle with rounded corners, base on the X axis, sitting in [0, w] x [0, h]
module rounded_triangle(w, h, r) {
    offset(r = r) offset(delta = -r) polygon([[0, 0], [w / 2, h], [w, 0]]);
}

// Window profile for a wall face spanning [0, face_w] horizontally (inner faces of adjacent walls)
module window_2d(face_w) {
    w = face_w - 2 * WINDOW_SIDE_MARGIN;
    if (w > 2 * WINDOW_CORNER_RADIUS && WIN_H > 2 * WINDOW_CORNER_RADIUS)
        translate([WINDOW_SIDE_MARGIN, WIN_Z0])
        rounded_triangle(w, window_nominal_h(w, WIN_H, WINDOW_CORNER_RADIUS), WINDOW_CORNER_RADIUS);
}

// Back-wall window for a bay carrying screws: two round-ended vertical slots either side of the strap
module strap_window_2d(face_w) {
    w = (face_w - SCREW_STRAP_WIDTH) / 2 - WINDOW_SIDE_MARGIN;
    h = WALL_H - WINDOW_TOP_MARGIN - WINDOW_BOTTOM_MARGIN;
    if (w > 2)
        for (x = [WINDOW_SIDE_MARGIN, face_w / 2 + SCREW_STRAP_WIDTH / 2])
            translate([x, WIN_Z0]) rounded_rect([w, h], w / 2);
}

// Extrude a 2D wall profile (X = along the wall, Y = up) through a wall lying in the XZ plane,
// wall occupying y in [0, t]
module xz_cut(t) {
    translate([0, t + 1, 0]) rotate([90, 0, 0])
    linear_extrude(t + 2) children();
}

module xz_window(face_w, t) { xz_cut(t) window_2d(face_w); }

// Window through a wall lying in the YZ plane (sides), wall occupying x in [0, t]
module yz_window(face_w, t) {
    translate([-1, 0, 0]) rotate([90, 0, 90])
    linear_extrude(t + 2) window_2d(face_w);
}

function bay_x(i) = OUTER_WALL + i * PITCH;

// Free spans of [lo, hi] not covered by any of the half-open intervals in `obs`
function covered(y, obs) = len([for (o = obs) if (y >= o[0] && y < o[1]) 1]) > 0;
function free_spans(lo, hi, obs) =
    [for (s = concat([lo], [for (o = obs) o[1]]))
        if (s >= lo && s < hi && !covered(s, obs))
            [s, min(concat([hi], [for (o = obs) if (o[0] > s) o[0]]))]];

BACK_SCREW_BAYS = NUM_BOTTLES > 1 ? [0, NUM_BOTTLES - 1] : [0];
function back_screw_bay(i) =
    (SCREW_MOUNT == "back" || SCREW_MOUNT == "both") && len([for (b = BACK_SCREW_BAYS) if (b == i) b]) > 0;

function tb_center(k) =
    let(c = floor(k / TB_PER_COLUMN),
        j = k % TB_PER_COLUMN,
        // last column may be partially filled: centre its bores
        n = min(TB_PER_COLUMN, NUM_TOOTHBRUSHES - c * TB_PER_COLUMN))
    [ZONE_START + TB_RIM_X / 2 + c * TB_COLUMN_W,
     OUTER_WALL + BAY_D * (j + 0.5) / n];

// ---------------------------------------------------------------- parts
// Rounded box with bottom and top outer chamfers (convex footprint, so a hull of three slices works)
module rounded_box(size) {
    hull() {
        linear_extrude(EPS) offset(delta = -BOTTOM_CHAMFER) rounded_rect([size[0], size[1]], OUTER_RADIUS);
        translate([0, 0, BOTTOM_CHAMFER])
            linear_extrude(size[2] - BOTTOM_CHAMFER - TOP_CHAMFER) rounded_rect([size[0], size[1]], OUTER_RADIUS);
        translate([0, 0, size[2] - EPS])
            linear_extrude(EPS) offset(delta = -TOP_CHAMFER) rounded_rect([size[0], size[1]], OUTER_RADIUS);
    }
}

module body() { rounded_box([TOTAL_LENGTH, DEPTH, HEIGHT]); }

module bottle_pocket() {
    // Floor chamfer
    hull() {
        translate([0, 0, FLOOR_THICKNESS])
            linear_extrude(EPS) offset(delta = -BAY_FLOOR_CHAMFER) rounded_rect([BAY_W, BAY_D], INNER_RADIUS);
        translate([0, 0, FLOOR_THICKNESS + BAY_FLOOR_CHAMFER])
            linear_extrude(EPS) rounded_rect([BAY_W, BAY_D], INNER_RADIUS);
    }
    // Straight walls
    translate([0, 0, FLOOR_THICKNESS + BAY_FLOOR_CHAMFER])
        linear_extrude(WALL_H - BAY_FLOOR_CHAMFER + 1) rounded_rect([BAY_W, BAY_D], INNER_RADIUS);
    // Top chamfer
    hull() {
        translate([0, 0, HEIGHT - TOP_CHAMFER]) linear_extrude(EPS) rounded_rect([BAY_W, BAY_D], INNER_RADIUS);
        translate([0, 0, HEIGHT])
            linear_extrude(1) offset(delta = TOP_CHAMFER) rounded_rect([BAY_W, BAY_D], INNER_RADIUS);
    }
}

module bottle_pockets() {
    for (i = [0 : NUM_BOTTLES - 1])
        translate([bay_x(i), OUTER_WALL, 0]) bottle_pocket();
}

// Toothbrush/comb zone is emptied (open top and bottom), then tubes, sleeve and ribs are added back
module accessory_cavity() {
    if (HAS_ACCESSORIES)
        translate([ZONE_START, OUTER_WALL, -1]) cube([ZONE_END - ZONE_START, BAY_D, HEIGHT + 2]);
}

module wall_windows() {
    // Front wall
    for (i = [0 : NUM_BOTTLES - 1])
        translate([bay_x(i), 0, 0]) xz_window(BAY_W, OUTER_WALL);
    // Back wall
    for (i = [0 : NUM_BOTTLES - 1])
        translate([bay_x(i), DEPTH - OUTER_WALL, 0])
        if (back_screw_bay(i)) { if (BACK_STRAP_SLOTS) xz_cut(OUTER_WALL) strap_window_2d(BAY_W); }
        else if (BACK_WINDOWS) xz_window(BAY_W, OUTER_WALL);
    // End wall
    translate([0, OUTER_WALL, 0]) yz_window(BAY_D, OUTER_WALL);
    // Dividers between bays
    for (k = [1 : NUM_BOTTLES - 1])
        translate([bay_x(k) - DIVIDER_WALL, OUTER_WALL, 0]) yz_window(BAY_D, DIVIDER_WALL);
    // Far wall
    if (!HAS_ACCESSORIES)
        translate([BAYS_END, OUTER_WALL, 0]) yz_window(BAY_D, OUTER_WALL);
    else if (ACCESSORY_WINDOWS) {
        // Front and back walls of the zone
        for (y = [0, DEPTH - OUTER_WALL])
            translate([ZONE_START, y, 0]) xz_window(ZONE_END - ZONE_START, OUTER_WALL);
        // Divider and end wall, in the spans between rib / comb sleeve attachments
        for (sp = free_spans(OUTER_WALL, DEPTH - OUTER_WALL, row_rib_spans()))
            translate([BAYS_END, sp[0], 0]) yz_window(sp[1] - sp[0], DIVIDER_WALL);
        for (sp = free_spans(OUTER_WALL, DEPTH - OUTER_WALL,
                             concat(row_rib_spans(), COMB_SLIT ? [comb_sleeve_span()] : [])))
            // (with a comb slit, the spans either side of its sleeve are too narrow: wall stays solid)
            translate([ZONE_END, sp[0], 0]) yz_window(sp[1] - sp[0], OUTER_WALL);
    }
}

module floor_windows() {
    a = BAY_W - 2 * FLOOR_WINDOW_MARGIN;
    b = BAY_D - 2 * FLOOR_WINDOW_MARGIN;
    if (a > 0 && b > 0)
        for (i = [0 : NUM_BOTTLES - 1])
            translate([bay_x(i) + BAY_W / 2, OUTER_WALL + BAY_D / 2, -1])
            scale([a / b, 1, 1]) cylinder(d = b, h = FLOOR_THICKNESS + 2);
}

module drain_channels() {
    if (DRAIN_CHANNELS) {
        channels = concat(
            [for (i = [0 : NUM_BOTTLES - 1]) [bay_x(i) + BAY_W / 2, CHANNEL_WIDTH]],
            [for (c = [0 : TB_COLUMNS - 1]) if (TB_COLUMNS > 0)
                [ZONE_START + TB_RIM_X / 2 + c * TB_COLUMN_W, TUBE_CHANNEL_WIDTH]]);
        for (ch = channels)
            translate([ch[0] - ch[1] / 2, -1, -1]) cube([ch[1], DEPTH + 2, CHANNEL_HEIGHT + 1]);
    }
}

// Countersunk hole through a plate of thickness t lying on z in [0, t], head on the z = t side
module screw_hole(t) {
    head_depth = (SCREW_HEAD_DIAMETER - SCREW_DIAMETER) / 2;
    translate([0, 0, -1]) cylinder(d = SCREW_DIAMETER, h = t + 2);
    translate([0, 0, t - head_depth])
        cylinder(d1 = SCREW_DIAMETER, d2 = SCREW_HEAD_DIAMETER, h = head_depth + EPS);
    translate([0, 0, t]) cylinder(d = SCREW_HEAD_DIAMETER, h = 1);
}

module floor_screw_holes() {
    y0 = OUTER_WALL + SCREW_INSET;
    y1 = OUTER_WALL + BAY_D - SCREW_INSET;
    x0 = bay_x(0) + SCREW_INSET;
    x1 = bay_x(NUM_BOTTLES - 1) + BAY_W - SCREW_INSET;
    for (p = [[x0, y0], [x0, y1], [x1, y0], [x1, y1]])
        translate([p[0], p[1], 0]) screw_hole(FLOOR_THICKNESS);
}

module back_screw_holes() {
    // Head on the inside face of the back wall
    for (i = BACK_SCREW_BAYS)
        for (z = SCREW_BACK_Z)
            translate([bay_x(i) + BAY_W / 2, DEPTH, z]) rotate([90, 0, 0]) screw_hole(OUTER_WALL);
}

module screw_holes() {
    if (SCREW_MOUNT == "floor" || SCREW_MOUNT == "both") floor_screw_holes();
    if (SCREW_MOUNT == "back" || SCREW_MOUNT == "both") back_screw_holes();
}

// Toothbrush bore grown by `wall` (wall = 0 gives the bore itself, without chamfer)
module toothbrush_shape(wall) {
    hull() {
        cylinder(d = TB_BOTTOM_D + 2 * wall, h = EPS);
        translate([0, 0, HEIGHT - EPS])
            scale([(TB_RIM_X + 2 * wall) / (TB_RIM_Y + 2 * wall), 1, 1])
            cylinder(d = TB_RIM_Y + 2 * wall, h = EPS);
    }
}

module toothbrush_bore() {
    // Tapered bore: round at the base, slightly elliptical at the rim
    hull() {
        translate([0, 0, FLOOR_THICKNESS]) cylinder(d = TB_BOTTOM_D, h = EPS);
        translate([0, 0, HEIGHT - TB_CHAMFER]) scale([TB_TOP_X / TB_TOP_Y, 1, 1]) cylinder(d = TB_TOP_Y, h = EPS);
    }
    // Lead-in chamfer
    hull() {
        translate([0, 0, HEIGHT - TB_CHAMFER]) scale([TB_TOP_X / TB_TOP_Y, 1, 1]) cylinder(d = TB_TOP_Y, h = EPS);
        translate([0, 0, HEIGHT]) scale([TB_RIM_X / TB_RIM_Y, 1, 1]) cylinder(d = TB_RIM_Y, h = 1);
    }
    if (TB_DRAIN_DIAMETER > 0)
        translate([0, 0, -1]) cylinder(d = TB_DRAIN_DIAMETER, h = FLOOR_THICKNESS + 2);
}

module toothbrush_bores() {
    if (NUM_TOOTHBRUSHES > 0)
        for (k = [0 : NUM_TOOTHBRUSHES - 1])
            translate(concat(tb_center(k), 0)) toothbrush_bore();
}

// Wedge-shaped comb slit, long axis along Y, open at the bottom so water and fluff drop out
module comb_slit() {
    hull() {
        translate([-COMB_BOTTOM_W / 2, -COMB_LENGTH / 2, -1]) cube([COMB_BOTTOM_W, COMB_LENGTH, EPS]);
        translate([-COMB_TOP_W / 2, -COMB_LENGTH / 2, HEIGHT - COMB_CHAMFER]) cube([COMB_TOP_W, COMB_LENGTH, EPS]);
    }
    // Lead-in chamfer
    hull() {
        translate([-COMB_TOP_W / 2, -COMB_LENGTH / 2, HEIGHT - COMB_CHAMFER]) cube([COMB_TOP_W, COMB_LENGTH, EPS]);
        translate([-COMB_RIM_W / 2, -COMB_RIM_L / 2, HEIGHT]) cube([COMB_RIM_W, COMB_RIM_L, 1]);
    }
}

module comb_slits() {
    if (COMB_SLIT) translate(concat(COMB_CENTER, 0)) comb_slit();
}

// Solid parts of the toothbrush/comb zone: tubes, comb sleeve and ribs
module accessory_solids() {
    if (NUM_TOOTHBRUSHES > 0)
        for (k = [0 : NUM_TOOTHBRUSHES - 1])
            translate(concat(tb_center(k), 0)) toothbrush_shape(TUBE_WALL);
    if (COMB_SLIT)
        translate([COMB_CENTER[0] - COMB_RIM_W / 2 - TUBE_WALL, COMB_CENTER[1] - COMB_RIM_L / 2 - TUBE_WALL, 0])
        cube([COMB_RIM_W + 2 * TUBE_WALL, COMB_RIM_L + 2 * TUBE_WALL, HEIGHT]);
    // Ribs across the zone (divider to end wall) through each tube row
    for (sp = row_rib_spans())
        translate([BAYS_END, sp[0], 0]) cube([TOTAL_LENGTH - BAYS_END, sp[1] - sp[0], HEIGHT]);
    // Ribs front-to-back through each tube column: full depth (tying the tubes to the front and
    // back walls), or only between the tubes when the front/back walls have windows
    for (c = [0 : TB_COLUMNS - 1]) if (TB_COLUMNS > 0) {
        n = column_count(c);
        short = ACCESSORY_WINDOWS && n > 1;
        y0 = short ? tb_center(c * TB_PER_COLUMN)[1] : 0;
        y1 = short ? tb_center(c * TB_PER_COLUMN + n - 1)[1] : DEPTH;
        translate([ZONE_START + TB_RIM_X / 2 + c * TB_COLUMN_W - RIB_THICKNESS / 2, y0, 0])
            cube([RIB_THICKNESS, y1 - y0, HEIGHT]);
    }
}

function column_count(c) = min(TB_PER_COLUMN, NUM_TOOTHBRUSHES - c * TB_PER_COLUMN);
// Y extents of the across-zone ribs (one per tube row of the first column)
function row_rib_spans() = NUM_TOOTHBRUSHES > 0
    ? [for (k = [0 : column_count(0) - 1]) [tb_center(k)[1] - RIB_THICKNESS / 2, tb_center(k)[1] + RIB_THICKNESS / 2]]
    : [];
function comb_sleeve_span() = [COMB_CENTER[1] - COMB_RIM_L / 2 - TUBE_WALL, COMB_CENTER[1] + COMB_RIM_L / 2 + TUBE_WALL];

// Vertical slots through a tube wall, at 45 degrees to the ribs
module tube_slots() {
    r0 = TB_BOTTOM_D / 2 - 1;
    r1 = max(TB_RIM_X, TB_RIM_Y) / 2 + TUBE_WALL + 0.5;
    z0 = FLOOR_THICKNESS + WINDOW_BOTTOM_MARGIN;
    h = HEIGHT - WINDOW_TOP_MARGIN - z0;
    for (a = [45 : 360 / max(1, TUBE_SLOTS) : 359])
        rotate([0, 0, a]) translate([r0, 0, 0]) rotate([90, 0, 90])
        linear_extrude(r1 - r0) translate([-TUBE_SLOT_WIDTH / 2, z0])
        rounded_rect([TUBE_SLOT_WIDTH, h], TUBE_SLOT_WIDTH / 2);
}

module all_tube_slots() {
    if (NUM_TOOTHBRUSHES > 0 && TUBE_SLOTS > 0)
        for (k = [0 : NUM_TOOTHBRUSHES - 1])
            translate(concat(tb_center(k), 0)) tube_slots();
}

// ---------------------------------------------------------------- test envelopes
// Bore shape grown by TEST_WALL, used to cut thin-walled tubes out of the full model
module toothbrush_envelope() { toothbrush_shape(TEST_WALL); }

// ---------------------------------------------------------------- assembly
module holder() {
    difference() {
        union() {
            difference() {
                body();
                bottle_pockets();
                accessory_cavity();
                wall_windows();
                floor_windows();
            }
            if (HAS_ACCESSORIES) intersection() { body(); accessory_solids(); }
        }
        toothbrush_bores();
        all_tube_slots();
        comb_slits();
        drain_channels();
        screw_holes();
    }
}

module comb_envelope() {
    w = COMB_RIM_W + 2 * TEST_WALL;
    l = COMB_RIM_L + 2 * TEST_WALL;
    translate([-w / 2, -l / 2, 0]) cube([w, l, HEIGHT]);
}

module part() {
if (PART == "fit_test") {
    assert(NUM_TOOTHBRUSHES > 0 || COMB_SLIT, "fit_test needs toothbrushes or a comb slit");
    intersection() {
        holder();
        union() {
            if (NUM_TOOTHBRUSHES > 0)
                for (k = [0 : NUM_TOOTHBRUSHES - 1])
                    translate(concat(tb_center(k), 0)) toothbrush_envelope();
            if (COMB_SLIT) translate(concat(COMB_CENTER, 0)) comb_envelope();
        }
    }
} else if (PART == "bottle_test") {
    intersection() {
        holder();
        translate([-1, -1, 0]) cube([BOTTLES_LENGTH + 1, DEPTH + 2, BOTTLE_TEST_HEIGHT]);
    }
} else {
    holder();
}
}

// ---------------------------------------------------------------- toothpaste module
// Cap down: the cap drops into a round cup, the shoulder sits on a tapered seat that centres the
// tube, and the body is held by a snug oval bore up to the rim. The part inside the module (cap,
// shoulder, lower body) stays round as the tube is squeezed and rolled from the crimp end.
TP_CUP_D = TP_CAP_D + 2 * TP_CLEARANCE;
TP_CUP_TOP = FLOOR_THICKNESS + TP_CAP_H;
TP_BODY_Z = TP_CUP_TOP + TP_SHOULDER_H;          // where the body bore starts
// Tube body size at height z above the shoulder (linear taper, extrapolated)
function tp_body_at(z) = TP_BODY + (TP_BODY_UPPER - TP_BODY) * z / TP_BODY_UPPER_H;
TP_BODY_RIM = tp_body_at(HEIGHT - TP_BODY_Z);
// The tube goes in from the top, so every bore section must pass the tube sections below it:
// per axis, the bore never narrows upwards (X stays at the full width, Y widens to the rim)
TP_BORE = [for (i = [0, 1]) TP_BODY[i] + 2 * TP_CLEARANCE];                        // at the shoulder
TP_BORE_RIM = [for (i = [0, 1]) max(TP_BODY[i], TP_BODY_RIM[i]) + 2 * TP_CLEARANCE]; // at the rim
TP_SHELL_X = TP_BORE_RIM[0] + 2 * TUBE_WALL;
TP_IN_X = TP_SHELL_X - 0.5;                       // shell overlaps the side walls slightly
TP_W = TP_IN_X + 2 * OUTER_WALL;                  // module width (X)
TP_CX = TP_W / 2;
TP_CY = DEPTH / 2;
// Screwdriver path: round-ended slot through the front wall and the front and back of the
// shell, above the shoulder; back screws at the ends of that slot
TP_SLOT_Z = [TP_BODY_Z + 3, HEIGHT - WINDOW_TOP_MARGIN];
TP_SCREW_Z = [TP_SLOT_Z[0] + SCREW_ACCESS_WIDTH / 2, TP_SLOT_Z[1] - SCREW_ACCESS_WIDTH / 2];

assert(TP_BORE_RIM[1] + 2 * TUBE_WALL <= BAY_D, "toothpaste bore does not fit in the depth");
assert(TP_SLOT_Z[1] - TP_SLOT_Z[0] >= 2 * SCREW_ACCESS_WIDTH, "no room for the toothpaste screws");

module tp_oval(size, h) { scale([size[0] / size[1], 1, 1]) cylinder(d = size[1], h = h); }

// Cap cup + shoulder seat + body bore, grown by `g` (g = 0 is the cavity itself)
module tp_shape(g) {
    cup = TP_CUP_D + 2 * g;
    bore = [TP_BORE[0] + 2 * g, TP_BORE[1] + 2 * g];
    rim = [TP_BORE_RIM[0] + 2 * g, TP_BORE_RIM[1] + 2 * g];
    z0 = g > 0 ? 0 : FLOOR_THICKNESS;
    translate([0, 0, z0]) cylinder(d = cup, h = TP_CUP_TOP - z0 + EPS);
    hull() {
        translate([0, 0, TP_CUP_TOP]) cylinder(d = cup, h = EPS);
        translate([0, 0, TP_BODY_Z]) tp_oval(bore, EPS);
    }
    hull() {
        translate([0, 0, TP_BODY_Z]) tp_oval(bore, EPS);
        translate([0, 0, HEIGHT - EPS]) tp_oval(rim, EPS);
    }
    if (g == 0) hull() {
        translate([0, 0, HEIGHT - TP_CHAMFER]) tp_oval(rim, EPS);
        translate([0, 0, HEIGHT]) tp_oval([rim[0] + 2 * TP_CHAMFER, rim[1] + 2 * TP_CHAMFER], 1);
    }
}

// Vertical round-ended slot centred on x = 0, between z[0] and z[1]
module tp_slot_2d(z) {
    translate([-SCREW_ACCESS_WIDTH / 2, z[0]])
        rounded_rect([SCREW_ACCESS_WIDTH, z[1] - z[0]], SCREW_ACCESS_WIDTH / 2);
}

module toothpaste_module() {
    shell_y = [TP_CY - TP_BORE_RIM[1] / 2 - TUBE_WALL, TP_CY + TP_BORE_RIM[1] / 2 + TUBE_WALL];
    difference() {
        union() {
            difference() {
                rounded_box([TP_W, DEPTH, HEIGHT]);
                translate([OUTER_WALL, OUTER_WALL, FLOOR_THICKNESS])
                    linear_extrude(HEIGHT) rounded_rect([TP_IN_X, BAY_D], INNER_RADIUS);
                // End walls stay solid (cleaner visible end, easier to wipe; cutouts would save ~3 g)
            }
            intersection() {
                rounded_box([TP_W, DEPTH, HEIGHT]);
                translate([TP_CX, TP_CY, 0]) tp_shape(TUBE_WALL);
            }
        }
        translate([TP_CX, TP_CY, 0]) tp_shape(0);
        // Drain under the cap, and in the floor in front of / behind the shell
        translate([TP_CX, TP_CY, -1]) cylinder(d = TP_DRAIN_DIAMETER, h = FLOOR_THICKNESS + 2);
        for (y = [(OUTER_WALL + shell_y[0]) / 2, (shell_y[1] + DEPTH - OUTER_WALL) / 2])
            translate([TP_CX, y, -1]) cylinder(d = 6, h = FLOOR_THICKNESS + 2);
        // Front wall slot, on the same bands as the triangle windows
        translate([TP_CX, 0, 0]) xz_cut(OUTER_WALL) tp_slot_2d([WIN_Z0, HEIGHT - WINDOW_TOP_MARGIN]);
        // Screwdriver path through both sides of the shell, above the shoulder seat
        // (cut from the front wall's inner face, stopping short of the back wall)
        translate([TP_CX, OUTER_WALL, 0]) xz_cut(shell_y[1] + 0.5 - OUTER_WALL) tp_slot_2d(TP_SLOT_Z);
        // Back screws, head on the inside
        for (z = TP_SCREW_Z)
            translate([TP_CX, DEPTH, z]) rotate([90, 0, 0]) screw_hole(OUTER_WALL);
        if (DRAIN_CHANNELS)
            translate([TP_CX - TUBE_CHANNEL_WIDTH / 2, -1, -1]) cube([TUBE_CHANNEL_WIDTH, DEPTH + 2, CHANNEL_HEIGHT + 1]);
    }
}

// Approximate tube for visualisation, cap down: cap, shoulder, then a body flattening linearly
// through the two measured sections to the crimp at the top
module toothpaste_tube() {
    upper = TP_BODY_Z + TP_BODY_UPPER_H;
    top = TP_BODY_Z + TP_TUBE_LENGTH;
    translate([TP_CX, TP_CY, 0]) {
        translate([0, 0, FLOOR_THICKNESS]) scale([15 / TP_CAP_D, 1, 1]) cylinder(d = TP_CAP_D, h = TP_CAP_H);
        hull() {
            translate([0, 0, TP_CUP_TOP]) cylinder(d = 15, h = EPS);
            translate([0, 0, TP_BODY_Z]) tp_oval(TP_BODY, EPS);
        }
        // Body flattening (thinner and wider) up to the crimp seal
        hull() {
            translate([0, 0, TP_BODY_Z]) tp_oval(TP_BODY, EPS);
            translate([0, 0, upper]) tp_oval(TP_BODY_UPPER, EPS);
        }
        hull() {
            translate([0, 0, upper]) tp_oval(TP_BODY_UPPER, EPS);
            translate([-TP_CRIMP[1] / 2, -TP_CRIMP[0] / 2, top - 8]) cube([TP_CRIMP[1], TP_CRIMP[0], 8]);
        }
    }
}

if (PART == "toothpaste" || PART == "toothpaste_preview" || (TOOTHPASTE && PART == "full"))
    echo(str("Toothpaste bore: ", TP_BORE, " mm at the shoulder, ", TP_BORE_RIM, " mm at the rim; module (X x Y x Z): ", TP_W, " x ", DEPTH, " x ", HEIGHT,
             " mm; back screws at ", TP_SCREW_Z, " mm from the bottom"));

// ---------------------------------------------------------------- output
if (PART == "toothpaste") {
    toothpaste_module();
} else if (PART == "toothpaste_tube") {
    translate([-TP_CX, -TP_CY, -FLOOR_THICKNESS]) toothpaste_tube();
} else if (PART == "toothpaste_preview") {
    toothpaste_module();
    color([0.2, 0.4, 0.9]) toothpaste_tube();
} else {
    // The model is built with the accessories on the right (+X); mirror it to put them on the left
    if (ACCESSORIES_ON_LEFT)
        translate([TOTAL_LENGTH, 0, 0]) mirror([1, 0, 0]) part();
    else
        part();
    // Toothpaste module always sits to the left of the holder
    if (TOOTHPASTE && PART == "full")
        translate([-TP_W, 0, 0]) toothpaste_module();
}
