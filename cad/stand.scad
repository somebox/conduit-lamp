// Stand that holds the aluminium bar (with the three strips on it) at the
// height set by led_gap in params.scad. A slot under the base snaps (or
// slides) onto the T-shaped rib down the middle of the trunking's floor: its
// walls are fingers, split from the rest by slits, that spring apart over
// the rib's head until two small bumps click in under it. The base reaches
// across to the side walls, with small crush ribs, so it cannot rock. Two columns rise to a bridge that carries the bar, and hooks
// on the columns rest on the LED-free outer edges of the outer strips. The
// bar slides through. Wires can run through the window under the bridge or
// beside the columns.
//
// The base is wider than the opening between the lips, so in the long
// trunking the stands go in from one end: slide them onto the bar, then
// slide the bar and stands in along the rib.
//
// Print it lying on its side (as exported), in PETG or ASA: the stand
// touches the bar, which gets warm. Use a longer stand where two bars meet.
//
// openscad -o stand.stl cad/stand.scad
// openscad -o stand-joint.stl -D stand_len=24 cad/stand.scad
// openscad -o stand-gap10.stl -D led_gap=10 cad/stand.scad

include <params.scad>

stand_len = 10;     // along the trunking
base_t    = 3.5;    // thickness of the base on the floor
col_w     = 2.4;    // width of the columns that carry the bridge and hooks
bridge_t  = 2;      // thickness of the bridge under the bar
hook_t    = 1.2;    // hook thickness
hook_over = strip_edge_free;  // how far each hook reaches over the bar
side_gap  = 0.1;    // gap between the base and each side wall
crush     = 0.3;    // crush rib height; interference = crush - side_gap
chamfer   = 1;      // top outer corners of the base
bar_fit   = 0.1;    // clearance around the bar and strips
rib_fit   = 0.3;    // clearance beside the rib's head
rib_headroom = 0.4; // extra room over the head's rounded top
rib_bump  = 0.2;    // how far each bump reaches in under the head's edge
finger_t  = 1.2;    // slot walls that spring apart over the head
slit_w    = 0.8;    // slits that free the fingers from the boss
boss_wall = 1.6;    // material around the slot

bar_z       = inner_h - led_gap - led_h - strip_t - bar_t;  // floor to bar
base_w      = inner_w - 2 * side_gap;
hook_bottom = bar_z + bar_t + strip_t + bar_fit;
hook_top    = hook_bottom + hook_t;
col_in      = bar_w / 2 + bar_fit;  // inner face of each column
slot_hw     = rib_head_w / 2 + rib_fit;        // half-width of the slot
head_mid    = rib_head_y + 0.25;               // height of the head's widest point
roof_h      = rib_h - head_mid + rib_fit + rib_headroom;  // slot roof above that
slit_top    = head_mid + roof_h + 0.5;         // the fingers hang from above the roof
boss_w      = 2 * (slot_hw + finger_t + slit_w + boss_wall);
boss_h      = slit_top + boss_wall;

assert(bar_z - bridge_t >= boss_h, str("led_gap ", led_gap, " leaves no room for the rib boss"));
assert(hook_top <= inner_h - 1, str("led_gap ", led_gap, " puts the hooks into the diffuser"));

// The slot over the rib: straight walls, a roof that follows the head's
// rounded top with some headroom, a relief over the hump at the rib's foot,
// and a small round bump on each wall under the head's edges.
module t_slot() {
    difference() {
        union() {
            translate([-slot_hw, -1]) square([2 * slot_hw, head_mid + 1]);
            translate([0, head_mid]) intersection() {
                scale([slot_hw, roof_h]) circle(r = 1, $fn = 96);
                translate([-slot_hw, 0]) square([2 * slot_hw, roof_h]);
            }
            translate([-(rib_foot_w / 2 + rib_fit), -1])
                square([rib_foot_w + 2 * rib_fit, rib_foot_h + rib_fit + 1]);
        }
        // Bumps, just below the underside of the head.
        r = rib_fit + rib_bump;
        for (s = [-1, 1])
            translate([s * slot_hw, rib_head_y - 0.1 - r]) circle(r = r, $fn = 32);
    }
    // Slits beside the fingers, from the floor to above the roof.
    for (s = [0, 1]) mirror([s, 0])
        translate([slot_hw + finger_t, -1]) square([slit_w, slit_top + 1]);
}

// Boss over the slot, chamfered at the top (right half).
module boss_half() {
    polygon([
        [0, 0], [boss_w / 2, 0], [boss_w / 2, boss_h - 1], [boss_w / 2 - 1, boss_h], [0, boss_h]
    ]);
}

// The boss and its slot on their own, for other parts that clip onto the
// rib (end_cap.scad).
module rib_clip_profile() {
    difference() {
        union() { boss_half(); mirror([1, 0]) boss_half(); }
        t_slot();
    }
}

module half_profile() {
    // Base, chamfered on the top outer corner, and a little on the bottom
    // one in case the wall meets the floor in a fillet.
    polygon([
        [0, 0], [base_w / 2 - 0.5, 0], [base_w / 2, 0.5],
        [base_w / 2, base_t - chamfer], [base_w / 2 - chamfer, base_t],
        [0, base_t]
    ]);
    // Crush rib along the side face.
    polygon([
        [base_w / 2, base_t * 0.2],
        [base_w / 2 + crush, base_t * 0.45],
        [base_w / 2, base_t * 0.7]
    ]);
    boss_half();
    // Column, bridge and hook.
    translate([col_in, 0]) square([col_w, hook_top]);
    translate([0, bar_z - bridge_t]) square([col_in, bridge_t]);
    translate([bar_w / 2 - hook_over, hook_bottom])
        square([col_in - (bar_w / 2 - hook_over), hook_t]);
}

module stand_profile() {
    difference() {
        union() {
            half_profile();
            mirror([1, 0]) half_profile();
        }
        t_slot();
    }
}

module stand() {
    linear_extrude(stand_len) stand_profile();
}

// Height of the underside of the bar above the floor, for assembly.scad.
function stand_bar_z() = bar_z;
// Height of the whole stand, for fit-test.scad.
function stand_height() = hook_top;
// Height of the rib clip's boss above the floor, for end_cap.scad.
function rib_clip_height() = boss_h;

stand();
