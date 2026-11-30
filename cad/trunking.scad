// Cross-section of the trunking, shared by the parts that fit it: the
// diffuser's legs are cut from it, the fit checks test against it, and
// assembly.scad draws it. The lip and rib shapes are the traced points in
// params.scad.

include <params.scad>

// Right-hand lip, in the coordinates of trunking_profile().
module lip_profile() {
    translate([duct_w / 2, inner_h]) polygon(lip_pts);
}

// 2D, x across, y up from the inner floor (z of the 3D parts).
module trunking_profile() {
    // Floor and walls up to where the lips take over (lip_pts reach 12 mm
    // down from the top edge).
    difference() {
        translate([-duct_w / 2, -floor_t]) square([duct_w, inner_h + floor_t - 10]);
        translate([-inner_w / 2, 0]) square([inner_w, inner_h]);
    }
    lip_profile();
    mirror([1, 0]) lip_profile();
    polygon(rib_pts);
}
