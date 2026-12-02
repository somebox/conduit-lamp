// Short slices of the stand and the diffuser, for checking the fit in a cut
// piece of trunking before printing full parts. They are cut from the same
// profiles as the real parts and print the same way up, so a slice that
// fits means the part fits.
//
//   stand   A thin stand, lying on its side. Checks the slot snapping onto
//           the floor rib, the base between the walls, and the bar with a
//           strip offcut in its slot.
//   curved  A slice of the curved diffuser, standing on its end. Checks the
//           legs snapping into the lip grooves, as the curved type prints them.
//   flat    A slice of the textured diffuser, face down. Checks the legs
//           the way that type prints them. The prisms type prints on its
//           end, like the curved one.
//
// The dimensions that decide the fit come from params.scad (the trunking's
// shape, led_gap) and from the settings at the top of stand.scad (bar_fit,
// rib_fit, rib_bump, side_gap, crush) and diffuser.scad (catch, taper_flat,
// taper_curved, spread). -D on this file doesn't reach the parts it draws;
// to try another stand height, run stand.scad itself:
//   openscad -o fit-stand-10.stl -D stand_len=5 -D led_gap=10 cad/stand.scad
//
// openscad -o fit-test.stl cad/fit-test.scad
// openscad -o fit-flat.stl -D 'part="flat"' cad/fit-test.scad

include <params.scad>
use <stand.scad>
use <diffuser.scad>

part        = "all";  // all, stand, curved or flat
stand_slice = 5;      // length of the stand slice
slice       = 10;     // length of each diffuser slice
spacing     = 5;      // between the pieces on the bed

z_curved = diffuser_z_range("curved");    // [bottom, top] in lamp z
z_flat   = diffuser_z_range("textured");

module stand_piece() {
    linear_extrude(stand_slice) stand_profile();
}

module curved_piece() {
    translate([0, -z_curved[0], 0])
        linear_extrude(slice) diffuser_section("curved");
}

module flat_piece() {
    translate([0, 0, z_flat[1]]) rotate([-90, 0, 0])
        linear_extrude(slice) diffuser_section("textured");
}

all = part == "all";
assert(all || part == "stand" || part == "curved" || part == "flat",
       str("unknown part: ", part));

// Laid out one behind the other along y.
if (all || part == "stand")
    stand_piece();
if (all || part == "curved")
    translate([0, all ? stand_height() + spacing : 0, 0]) curved_piece();
if (all || part == "flat")
    translate([0, all ? stand_height() + (z_curved[1] - z_curved[0]) + 2 * spacing : 0, 0])
        flat_piece();
