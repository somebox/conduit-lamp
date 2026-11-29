// Stand that holds the aluminium bar (with the three strips on it) in the
// trunking. The bar slides through the stand; two hooks rest on the LED-free
// outer edges of the outer strips. The stand presses between the side walls,
// with crush ribs that take up the tolerance.
//
// Print it lying on its side (as exported), in PETG or ASA: the stand
// touches the bar, which gets warm. Use a longer stand where two bars meet.
//
// openscad -o stand.stl cad/stand.scad
// openscad -o stand-joint.stl -D stand_len=24 cad/stand.scad

include <params.scad>

stand_len = 10;     // along the trunking
base_t    = 3.5;    // floor to the underside of the bar
post_w    = 2.4;    // width of the posts that carry the hooks
hook_t    = 1.2;    // hook thickness
hook_over = strip_edge_free;  // how far each hook reaches over the bar
side_gap  = 0.2;    // gap between the base and each side wall
crush     = 0.5;    // crush rib height; interference = crush - side_gap
chamfer   = 1;      // top outer corners, so the stand can be tilted in

base_w      = inner_w - 2 * side_gap;
hook_bottom = base_t + bar_t + strip_t + fit;
hook_top    = hook_bottom + hook_t;
post_in     = bar_w / 2 + fit;  // inner face of each post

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
    // Post and hook.
    translate([post_in, 0]) square([post_w, hook_top]);
    translate([bar_w / 2 - hook_over, hook_bottom])
        square([post_in - (bar_w / 2 - hook_over), hook_t]);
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
function stand_bar_z() = base_t;

stand();
