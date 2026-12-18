// Ceiling mounts. The lamp hangs from hanger plates glued (construction
// adhesive) or screwed to the ceiling. Each plate holds two C-shaped hooks
// that go up through a pair of big slots in the trunking's back (slot_x,
// slot_w, slot_l in params.scad), and fill them as they go in. Lift the lamp
// onto the hooks, then slide it `slide` mm along, towards -y (the arrow on
// the plates), until the slots' ends stop against the hooks' stems; the
// hooks' feet are then under the floor beyond the slots. On one hanger the
// latch's nub then drops into the small slot next to the big one, and the
// lamp can no longer slide back. To take it down, push the latch's tab
// beside the lamp up towards the ceiling, slide the lamp back and lower it.
//
//   hanger  The plate: pockets in its ceiling side for the hooks' flanges
//           and the latch's foot, grooves for the adhesive, and two
//           countersunk holes for 4 mm screws, if you screw it up instead
//           or as well. Print three, flat, ceiling side down.
//   hook    A flange that lies in the plate's pocket, a stem through the
//           plate and the slot, and a foot inside the trunking. Print six,
//           lying on their side as exported, so that every layer runs
//           through the whole C. Drop them straight into the plates from
//           the ceiling side, foot first, through holes the shape of the
//           slots; the ceiling (or the screws) then holds them in.
//   latch   A spring arm against the plate's -y edge, with a nub that drops
//           into the small slot and fills it, and a thick tab beside the
//           trunking's side. Its root sits on the ceiling, and a foot from it
//           goes into the plate's pocket, where the plate holds it against
//           the ceiling. Print one, standing on its end as exported.
//
// The trunking's back hangs plate_t + hang_gap below the ceiling, which
// leaves room for the end caps' walls. The hooks' feet reach foot_t into the
// trunking, so keep the stands clear of the mounts.
//
// openscad -o mount-hanger.stl -D 'part="hanger"' cad/ceiling_mount.scad
// openscad -o mount-hook.stl -D 'part="hook"' cad/ceiling_mount.scad
// openscad -o mount-latch.stl -D 'part="latch"' cad/ceiling_mount.scad

include <params.scad>
use <trunking.scad>

part  = "hanger";  // hanger, hook or latch
print = true;      // false: lamp coordinates (for check.scad)
hand  = 1;         // 1: the latch's tab on the +x side; -1: on the -x side

plate_t  = 10;     // thickness of the plates and the latch; the room the
                   // latch's arm has to rise into is plate_t - arm_t
hang_gap = 0.4;    // between the plate and the trunking's back as it hangs
plate_hw = 29;     // half the plate's width (the trunking is 60 mm wide)
plate_y1 = 34;     // the plate's +y edge, from the big slots' -y ends

// Grooves across the plate's ceiling side, for the adhesive to key into and
// for the excess to squeeze out at the sides.
groove_w = 1.6;
groove_d = 0.8;
groove_p = 6;      // pitch

// Hooks, one per big slot. Each foot is the whole slot, shrunk by hook_c all
// round, where the slot is as the lamp is lifted on. Once the lamp has slid
// home, the stem fills the slot's +y end and the foot reaches slide - hook_c
// under the floor beyond it.
slide    = 6;      // how far the lamp slides, from lifted on to locked
hook_c   = 0.3;    // clearance round the hooks in the slots
foot_t   = 4;      // how far the feet reach into the trunking
foot_gap = 0.1;    // between the feet and the inside of the floor
lead     = 1.5;    // chamfer round the feet's tips, which find the slots
flange_t = 2.5;
flange_b = 3;      // how far the flange reaches back (-y) past the stem
flange_f = 4;      // and on (+y) past the foot's end
fit_c    = 0.2;    // round the hooks in the plate

screw_x = 21;      // screw holes, each side of the middle
screw_y = 12;
screw_d = 4.5;     // for 4 mm screws
head_d  = 8.5;     // countersunk heads

// Latch.
lat_w     = 10;    // the latch's width, along the lamp
arm_t     = 2.5;   // the arm, level with the plate's lamp side
// The nub fills the small slot, with its round ends, in the middle of it.
nub_c     = 0.3;   // round the nub in the small slot, across
nub_play  = 0.6;   // and at each end: how far the lamp can slide back
nub_h     = 2.2;   // from the plate's lamp side: through the gap and the floor
nub_lead  = 0.4;   // chamfer round the nub's top
root_w    = 10;    // the root, from the plate's edge, on the ceiling
root_ft   = 3.5;   // the foot under the plate
root_fl   = 10;    // how far the foot reaches under the plate
root_r    = 2;     // fillet where the arm leaves the root
tab_gap   = 0.8;   // between the trunking's side and the tab
tab_reach = 9;     // how far the tab reaches past the trunking's side
tab_t     = 4;     // the tab, from the plate's lamp side towards the room
tab_spare = 2;     // room left above the arm and the tab once the nub is out
clear     = 0.2;   // round the latch's foot in the pocket, and its edge

// --- Lamp coordinates: x across, y along the lamp with y = 0 at the -y ends
// of the big slots when locked, z up from the inside of the floor (towards
// the room), so the ceiling is at z_ceil.

z_back = -floor_t;               // the trunking's back
z_face = z_back - hang_gap;      // the plates' lamp side
z_ceil = z_face - plate_t;       // the ceiling

hook_hw   = slot_w / 2 - hook_c;      // half a hook's width
stem_y0   = slide + hook_c;           // the stems, along
stem_y1   = slot_l - hook_c;          // (+y: against the slot's end)
foot_y1   = slot_l + slide - hook_c;  // the feet's +y ends
foot_z0   = foot_gap;
foot_z1   = foot_gap + foot_t;
flange_y0 = stem_y0 - flange_b;
flange_y1 = foot_y1 + flange_f;

small_y1 = -slot_gap;                 // the small slot, along
small_y0 = small_y1 - small_l;
small_c  = (small_y0 + small_y1) / 2;
lat_y0   = small_c - lat_w / 2;       // the latch, along
lat_y1   = small_c + lat_w / 2;
nub_w    = small_w - 2 * nub_c;
nub_l    = small_l - 2 * nub_play;
nub_y0   = small_c - nub_l / 2;
nub_y1   = small_c + nub_l / 2;
plate_y0 = lat_y1 + clear;            // the latch lies against this edge

// The latch's arm, as a cantilever from its root (hand = 1). It bends from
// the root to the trunking's side; the tab beyond is so much thicker that it
// counts as rigid. Its ceiling side is level with the arm's lamp side, so
// it has arm_t more room under the ceiling than the arm.
arm_root = -plate_hw + root_w;
arm_x1   = duct_w / 2 + tab_gap;      // the arm's end, where the tab starts
tab_x    = duct_w / 2 + tab_reach;    // the tab's end
arm_len  = arm_x1 - arm_root;         // the part that bends
tab_len  = tab_x - arm_x1;
nub_a    = slot_x - arm_root;
// Lifting the lamp in, its back pushes the nub up by nub_h; past the nub
// the arm stays straight. Rise of the arm's end and of the tab's end:
lift_in_arm = nub_h * (1 + 3 * (arm_len - nub_a) / (2 * nub_a));
lift_in_tab = nub_h * (1 + 3 * (arm_len + tab_len - nub_a) / (2 * nub_a));
// Taking it down, a push on the tab's end lifts the nub clear of the
// trunking's back as the lamp hangs.
nub_out      = nub_h - hang_gap + 0.2;
lift_out_arm = nub_out * arm_len * arm_len * (2 * arm_len + 3 * tab_len)
               / (nub_a * nub_a * (3 * arm_len - nub_a + 3 * tab_len));
lift_out_tab = lift_out_arm * (1 + tab_len * (arm_len / 2 + tab_len)
                                   / (arm_len * (arm_len / 3 + tab_len / 2)));
// Bending strain at the root: as the lamp lifts the nub in, and with the tab
// pushed on until the arm or the tab meets the ceiling.
push_max    = min(plate_t - arm_t, plate_t * lift_out_arm / lift_out_tab);
strain_in   = 3 * nub_h / (nub_a * nub_a) * arm_t / 2;
strain_push = push_max * (arm_len + tab_len)
              / (arm_len * arm_len * (arm_len / 3 + tab_len / 2)) * arm_t / 2;

assert(stem_y1 - stem_y0 >= 2 * hook_hw, "the stems are shorter than they are wide; slide less");
assert(foot_y1 - slot_l - nub_play >= 3, "the feet keep less than 3 mm under the floor");
assert(nub_l <= lat_w - 2, "the nub needs 1 mm of arm each side of it");
assert(nub_y0 < small_y0 + slide, "the nub would drop in before the lamp has slid home");
assert(flange_y0 - fit_c >= plate_y0 + 2, "the hooks' pockets run into the plate's -y edge");
assert(lat_y1 + root_fl + clear <= flange_y0 - fit_c - 2, "the latch's foot runs into the hooks' pockets");
assert(flange_y1 + fit_c <= plate_y1 - 2, "the hooks' pockets run into the plate's +y edge");
assert(min(flange_b, flange_f) - fit_c >= 2, "the flanges need 2 mm of plate to rest on at each end of the holes");
assert(plate_t - arm_t >= max(lift_in_arm, lift_out_arm) + tab_spare,
       str("the arm's end rises ", max(lift_in_arm, lift_out_arm), " + ", tab_spare,
           " mm spare; plate_t leaves ", plate_t - arm_t));
assert(plate_t >= max(lift_in_tab, lift_out_tab) + tab_spare,
       str("the tab's end rises ", max(lift_in_tab, lift_out_tab), " + ", tab_spare,
           " mm spare; plate_t leaves ", plate_t));
assert(max(strain_in, strain_push) <= 0.015,
       str("the arm bends to ", 100 * max(strain_in, strain_push), " % strain; make it thinner"));

module box(x0, x1, y0, y1, z0, z1) {
    translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]);
}

module along_y(y0, y1) {
    translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children();
}

// A slot's outline: hw wide each side of x = 0, from y0 to y1, round ends.
module obround(y0, y1, hw) {
    hull() for (y = [y0 + hw, y1 - hw]) translate([0, y]) circle(r = hw, $fn = 64);
}

module big_slot()   obround(0, slot_l, slot_w / 2);
module small_slot() obround(small_y0, small_y1, small_w / 2);

// --- Hooks.

// One hook, at x = 0, in three convex pieces.
module hook_flange() box(-hook_hw, hook_hw, flange_y0, flange_y1, z_ceil, z_ceil + flange_t);
module hook_stem() {
    translate([0, 0, z_ceil + 0.01]) linear_extrude(foot_z0 - z_ceil) obround(stem_y0, stem_y1, hook_hw);
}
module hook_foot() {
    hull() {   // chamfered round its tip
        translate([0, 0, foot_z0]) linear_extrude(foot_t - lead) obround(stem_y0, foot_y1, hook_hw);
        translate([0, 0, foot_z1 - 0.01]) linear_extrude(0.01)
            offset(delta = -lead) obround(stem_y0, foot_y1, hook_hw);
    }
}
module hook_body() { hook_flange(); hook_stem(); hook_foot(); }

// --- Plate.

module screw_hole(x) {
    translate([x, screw_y, z_ceil - 1]) cylinder(d = screw_d, h = plate_t + 2);
    sink = (head_d - screw_d) / 2;
    translate([x, screw_y, z_face - sink]) cylinder(d1 = screw_d, d2 = head_d, h = sink + 0.01);
    translate([x, screw_y, z_face]) cylinder(d = head_d, h = 1);
}

// Hole and flange pocket for the hook at x = 0. The hole is the foot's
// outline, so the hook drops straight in, foot first; the flange then rests
// on the plate at both ends of the hole, and the pocket holds it in place.
module hook_pocket() {
    translate([0, 0, z_ceil - 1]) linear_extrude(plate_t + 2)
        obround(stem_y0 - fit_c, foot_y1 + fit_c, hook_hw + fit_c);
    box(-hook_hw - fit_c, hook_hw + fit_c, flange_y0 - fit_c, flange_y1 + fit_c,
        z_ceil - 1, z_ceil + flange_t + 0.02);
}

// Pocket for the latch's foot, open at the -y edge (hand = 1).
module foot_pocket() {
    box(-plate_hw + 1 - clear, arm_root - 1 + clear, plate_y0 - 1, lat_y1 + root_fl + clear,
        z_ceil - 1, z_ceil + root_ft + 0.02);
}

module hanger_plate() {
    difference() {
        box(-plate_hw, plate_hw, plate_y0, plate_y1, z_ceil, z_face);
        for (s = [-1, 1]) translate([s * slot_x, 0, 0]) hook_pocket();
        for (s = [-1, 1]) screw_hole(s * screw_x);
        foot_pocket();
        for (y = [plate_y0 + 3 : groove_p : plate_y1 - 2])
            box(-plate_hw - 1, plate_hw + 1, y - groove_w / 2, y + groove_w / 2, z_ceil - 1, z_ceil + groove_d);
        for (x = [-16, 0, 16])
            box(x - groove_w / 2, x + groove_w / 2, plate_y0 - 1, plate_y1 + 1, z_ceil - 1, z_ceil + groove_d);
        // Marks for lining the plates up: the middle, on the +y edge, and
        // the big slots' -y ends, on the sides.
        translate([0, plate_y1, z_ceil - 1]) linear_extrude(plate_t + 2)
            polygon([[-1.5, 0.01], [1.5, 0.01], [0, -1.5]]);
        for (s = [-1, 1]) translate([s * plate_hw, 0, z_ceil - 1]) linear_extrude(plate_t + 2)
            polygon([[s * 0.01, -1.5], [s * 0.01, 1.5], [-s * 1.5, 0]]);
        // Arrow on the lamp side: the way the lamp slides to lock.
        translate([0, 8, z_face - 0.4]) linear_extrude(0.41)
            polygon([[-0.75, 6], [0.75, 6], [0.75, 1.5], [2.5, 1.5], [0, -2], [-2.5, 1.5], [-0.75, 1.5]]);
    }
}

// --- Latch.

module latch_body() {
    union() {
        // Root, on the ceiling.
        box(-plate_hw, arm_root, lat_y0, lat_y1, z_ceil, z_face);
        // Arm, level with the plate's lamp side, and the tab beside the
        // trunking, stepped down towards the room.
        along_y(lat_y0, lat_y1) polygon([
            [arm_root - 0.01, z_face - arm_t], [arm_x1, z_face - arm_t],
            [arm_x1 + arm_t, z_face], [tab_x, z_face], [tab_x, z_face + tab_t],
            [arm_x1, z_face + tab_t], [arm_x1, z_face], [arm_root - 0.01, z_face]]);
        // Nub, which drops into the small slot. Its round -y end holds the
        // lamp against the slot's round end.
        translate([slot_x, 0, 0]) hull() {
            translate([0, 0, z_face - 0.01]) linear_extrude(nub_h - nub_lead + 0.01)
                obround(nub_y0, nub_y1, nub_w / 2);
            translate([0, 0, z_face + nub_h - 0.01]) linear_extrude(0.01)
                offset(delta = -nub_lead) obround(nub_y0, nub_y1, nub_w / 2);
        }
        // Foot, in the plate's pocket.
        box(-plate_hw + 1, arm_root - 1, lat_y1 - 0.01, lat_y1 + root_fl, z_ceil, z_ceil + root_ft);
        // Fillet between the root and the arm's ceiling side.
        difference() {
            box(arm_root - 0.01, arm_root + root_r, lat_y0, lat_y1, z_face - arm_t - root_r, z_face - arm_t + 0.01);
            translate([arm_root + root_r, lat_y1 + 1, z_face - arm_t - root_r]) rotate([90, 0, 0])
                cylinder(r = root_r, h = lat_w + 2, $fn = 32);
        }
    }
}

// --- Parts in lamp coordinates.

module mount_plate() mirror([hand < 0 ? 1 : 0, 0, 0]) hanger_plate();
module mount_hooks() for (s = [-1, 1]) translate([s * slot_x, 0, 0]) hook_body();
module mount_hanger() { mount_plate(); mount_hooks(); }
module mount_latch() mirror([hand < 0 ? 1 : 0, 0, 0]) latch_body();

// --- For assembly.scad.

function mount_ceiling_z() = z_ceil;
// Along the lamp, through the middle of the hooks' stems, once locked.
function mount_hook_y() = (stem_y0 + stem_y1) / 2;

// --- For check.scad.

// The trunking with its slots, slid by dy along the lamp.
module mount_trunking(dy = 0) {
    translate([0, dy, 0]) difference() {
        along_y(-30, 45) trunking_profile();
        for (s = [-1, 1]) translate([s * slot_x, 0, -floor_t - 1]) linear_extrude(floor_t + 2) {
            big_slot();
            small_slot();
        }
    }
}

// Everything the hooks pass through as they drop into the plate from the
// ceiling side, foot first, from 20 mm above it to seated.
module mount_hooks_inserting(drop = 20) {
    for (s = [-1, 1]) translate([s * slot_x, 0, 0]) {
        hull() { hook_flange(); translate([0, 0, -drop]) hook_flange(); }
        hull() { hook_stem(); translate([0, 0, -drop]) hook_stem(); }
        hull() { hook_foot(); translate([0, 0, -drop]) hook_foot(); }
    }
}

// The space the trunking's back sweeps through as the lamp is lifted onto
// the hooks, slide short of locked, up to the plates.
module mount_back_lifting() {
    translate([0, slide, 0]) difference() {
        box(-duct_w / 2, duct_w / 2, -30, 45, z_face + 0.01, 40);
        for (s = [-1, 1]) translate([s * slot_x, 0, z_face - 1]) linear_extrude(45) big_slot();
    }
}

if (!print) {
    if (part == "hanger") mount_hanger();
    else if (part == "hook") mount_hooks();
    else if (part == "latch") mount_latch();
} else if (part == "hanger") {
    translate([0, 0, -z_ceil]) mount_plate();                        // ceiling side down
} else if (part == "hook") {
    translate([0, 0, hook_hw]) rotate([0, -90, 0]) hook_body();      // on its side
} else if (part == "latch") {
    translate([0, 0, -lat_y0]) rotate([90, 0, 0]) mount_latch();    // on its -y end
} else {
    assert(false, str("unknown part: ", part));
}
