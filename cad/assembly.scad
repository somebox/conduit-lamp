// Cross-section of the whole lamp, to check that the parts fit together.
// Not a printable part. The trunking's lips are plain blocks from the
// estimates in params.scad; their real shape is still to be measured.
//
// openscad -o docs/cross-section.png -D 'diffuser="curved"' cad/assembly.scad

include <params.scad>
use <trunking.scad>
use <stand.scad>
use <diffuser.scad>

diffuser = "curved";  // textured, bumps or curved

module strips() {
    z = stand_bar_z() + bar_t;
    for (i = [0 : 2]) {
        x = -bar_w / 2 + i * bar_w / 3;
        color("gainsboro") translate([x + 0.1, z]) square([bar_w / 3 - 0.2, strip_t]);
        // An LED in the middle of each strip.
        color("gold") translate([x + bar_w / 6 - 1.4, z + strip_t]) square([2.8, led_h]);
    }
}

color("whitesmoke") trunking_profile();
color("tomato", 0.8) stand_profile();
color("silver") translate([-bar_w / 2, stand_bar_z()]) square([bar_w, bar_t]);
strips();
color("lightskyblue", 0.8) translate([0, inner_h]) diffuser_section(diffuser);
