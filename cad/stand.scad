// Stand that holds the aluminium bar (with the three strips on it) at the
// height set by led_gap in params.scad. The base presses between the side
// walls, with crush ribs that take up the tolerance. Two columns rise to a
// bridge that carries the bar, and hooks on the columns rest on the LED-free
// outer edges of the outer strips. The bar slides through. Wires can run
// through the window under the bridge or beside the columns.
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
side_gap  = 0.2;    // gap between the base and each side wall
crush     = 0.5;    // crush rib height; interference = crush - side_gap
chamfer   = 1;      // top outer corners, so the stand can be tilted in

bar_z       = inner_h - led_gap - led_h - strip_t - bar_t;  // floor to bar
base_w      = inner_w - 2 * side_gap;
hook_bottom = bar_z + bar_t + strip_t + fit;
hook_top    = hook_bottom + hook_t;
col_in      = bar_w / 2 + fit;  // inner face of each column

assert(bar_z >= base_t, str("led_gap ", led_gap, " leaves no room for the base"));
assert(hook_top <= inner_h - lip_depth - 1,
       str("led_gap ", led_gap, " puts the hooks into the lips"));

module half_profile() {
    // Base, with a chamfer on the top outer corner.
    polygon([
        [0, 0], [base_w / 2, 0],
        [base_w / 2, base_t - chamfer], [base_w / 2 - chamfer, base_t],
        [0, base_t]
    ]);
    // Crush rib along the side face.
    polygon([
        [base_w / 2, base_t * 0.2],
        [base_w / 2 + crush, base_t * 0.45],
        [base_w / 2, base_t * 0.7]
    ]);
    // Column, bridge and hook.
    translate([col_in, 0]) square([col_w, hook_top]);
    translate([0, max(0, bar_z - bridge_t)])
        square([col_in, min(bar_z, bridge_t)]);
    translate([bar_w / 2 - hook_over, hook_bottom])
        square([col_in - (bar_w / 2 - hook_over), hook_t]);
}

module stand_profile() {
    difference() {
        union() {
            half_profile();
            mirror([1, 0]) half_profile();
        }
        // Notch for the rib down the middle of the floor.
        if (floor_rib_w > 0)
            translate([-(floor_rib_w / 2 + fit), -1])
                square([floor_rib_w + 2 * fit, floor_rib_h + fit + 1]);
    }
}

module stand() {
    linear_extrude(stand_len) stand_profile();
}

// Height of the underside of the bar above the floor, for assembly.scad.
function stand_bar_z() = bar_z;

stand();
