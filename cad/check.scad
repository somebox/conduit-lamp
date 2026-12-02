// Fit checks. Each check draws the overlap between two parts, so a passing
// check draws nothing and OpenSCAD reports an empty top-level object.
// scripts/check-fit.sh (make check) runs them all.
//
// openscad -o /tmp/x.stl -D 'check="joint"' -D 'kind="prisms"' cad/check.scad

include <params.scad>
use <trunking.scad>
use <stand.scad>
use <diffuser.scad>

check = "joint";     // joint, legs or stand
kind  = "textured";  // diffuser type: textured, prisms or curved

if (check == "joint") {
    // A segment against the next one along the lamp.
    intersection() {
        segment(kind);
        translate([0, diffuser_seg_len(), 0]) segment(kind);
    }
} else if (check == "legs") {
    // The diffuser and its legs against the trunking and its lips, as the
    // lips sit with the diffuser in: spread out a little by its legs.
    intersection() {
        trunking_profile(diffuser_spread());
        translate([0, inner_h]) diffuser_section(kind);
    }
} else if (check == "stand") {
    // The stand and bar against the diffuser, and the stand against the
    // trunking inside its side walls (the crush ribs press into the walls
    // on purpose).
    union() {
        intersection() {
            union() {
                stand_profile();
                translate([-bar_w / 2, stand_bar_z()])
                    square([bar_w, bar_t + strip_t + led_h]);
            }
            translate([0, inner_h]) diffuser_section(kind);
        }
        intersection() {
            stand_profile();
            trunking_profile();
            translate([-(inner_w / 2 - 0.1), -floor_t])
                square([inner_w - 0.2, duct_h]);
        }
    }
} else {
    assert(false, str("unknown check: ", check));
}
