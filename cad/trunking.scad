// Cross-section of the trunking, shared by the parts that fit it: the
// diffuser's legs are cut from it, the fit checks test against it, and
// assembly.scad draws it. The lip and rib shapes are the traced points in
// params.scad.

include <params.scad>

// Right-hand lip, in the coordinates of trunking_profile(), moved out by
// spread from where it sits on its own.
module lip_profile(spread = 0) {
    translate([lip_x + spread, inner_h]) polygon(lip_pts);
}

// Right-hand side wall, from the floor up to where the lip takes over
// (lip_pts reach 12 mm down from the top edge), leaning in by lip_lean, less
// spread.
module wall_profile(spread = 0) {
    y1 = inner_h - 11.9;
    x1 = lip_x + spread;
    polygon([[duct_w / 2, -floor_t], [x1, y1], [x1 - wall_t, y1],
             [inner_w / 2, 0], [inner_w / 2, -floor_t]]);
}

// 2D, x across, y up from the inner floor (z of the 3D parts). spread moves
// each lip out by that much, bending the walls: the trunking as it sits with
// a diffuser in that is wider than the lips.
module trunking_profile(spread = 0) {
    translate([-duct_w / 2, -floor_t]) square([duct_w, floor_t]);
    for (s = [0, 1]) mirror([s, 0]) { wall_profile(spread); lip_profile(spread); }
    polygon(rib_pts);
}
