// Cross-section of the trunking, shared by the parts that fit it: the
// diffuser rails are cut from it, and assembly.scad draws it.
//
// The lips are drawn as plain blocks from the estimates in params.scad.
// Once the real shape is measured, replace the polygon in lip_profile() with
// it; the diffuser rails follow.

include <params.scad>

// Right-hand lip, in the coordinates of trunking_profile().
module lip_profile() {
    translate([inner_w / 2 - lip_in, inner_h - lip_depth])
        square([lip_in, lip_depth]);
}

// 2D, x across, y up from the inner floor (z of the 3D parts).
module trunking_profile() {
    difference() {
        translate([-duct_w / 2, -floor_t]) square([duct_w, duct_h]);
        translate([-inner_w / 2, 0]) square([inner_w, inner_h + 1]);
    }
    lip_profile();
    mirror([1, 0]) lip_profile();
    if (floor_rib_w > 0)
        translate([-floor_rib_w / 2, 0]) square([floor_rib_w, floor_rib_h]);
}
