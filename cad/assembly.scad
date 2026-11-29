// Cross-section of the whole lamp, to check that the parts fit together.
// Not a printable part. The trunking's lips are drawn as plain blocks from
// the estimates in params.scad; their real shape is still to be measured.
//
// openscad -o docs/cross-section.png -D 'diffuser="dome"' cad/assembly.scad

include <params.scad>
use <stand.scad>
use <diffuser-tests.scad>

diffuser = "dome";  // dome, clip or flat

module duct_profile() {
    difference() {
        translate([-duct_w / 2, -floor_t]) square([duct_w, duct_h]);
        translate([-inner_w / 2, 0]) square([inner_w, inner_h + 1]);
    }
    for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0])
        translate([inner_w / 2 - lip_in, inner_h - lip_depth])
            square([lip_in, lip_depth]);
    if (floor_rib_w > 0)
        translate([-floor_rib_w / 2, 0]) square([floor_rib_w, floor_rib_h]);
}

module strips() {
    z = stand_bar_z() + bar_t;
    for (i = [0 : 2]) {
        x = -bar_w / 2 + i * bar_w / 3;
        color("gainsboro") translate([x + 0.1, z]) square([bar_w / 3 - 0.2, strip_t]);
        // A 2835 LED in the middle of each strip.
        color("gold") translate([x + bar_w / 6 - 1.4, z + strip_t]) square([2.8, 0.8]);
    }
}

color("whitesmoke") duct_profile();
color("tomato", 0.8) stand_profile();
color("silver") translate([-bar_w / 2, stand_bar_z()]) square([bar_w, bar_t]);
strips();
color("lightskyblue", 0.8) translate([0, inner_h]) {
    if (diffuser == "dome") dome_profile();
    else if (diffuser == "clip") clip_profile();
    else translate([-duct_w / 2, 0]) square([duct_w, 1.2]);
}
