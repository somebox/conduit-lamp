// The lamp's profile as it hangs, ceiling side up, with labels: one
// cross-section through a stand and one through a hanger. Not a printable
// part; make docs draws docs/profile.png from it, and the drawing is also a
// quick check that the parts fit together.
//
// openscad -o profile.png --camera=-15.5,-61.3,0,0,0,0,480 --projection=o \
//   --imgsize=1000,1240 --colorscheme=Tomorrow cad/assembly.scad
//
// The camera frames the drawing; move it if labels or panels move.

include <params.scad>
use <trunking.scad>
use <stand.scad>
use <diffuser.scad>
use <ceiling_mount.scad>

diffuser = "curved";  // textured, prisms or curved

// Drawing coordinates: x across, y up towards the ceiling, with y = 0 at the
// inside of the trunking's floor. The parts' own sections have y towards the
// room, so as_hung() mirrors them.

c_ceiling = "#d8d3ca";
c_hatch   = "#aca598";
c_trunk   = "#cfcfcf";
c_stand   = "#e0664f";
c_bar     = "#9ea4ab";
c_strip   = "#f4f4f4";
c_led     = "#f2b632";
c_diff    = "#7fbfe8";
c_plate   = "#5a5e65";
c_hook    = "#2e3136";
c_text    = "#222222";
c_note    = "#555555";
c_line    = "#666666";

y_ceil = -mount_ceiling_z();   // the ceiling, from the inside of the floor
panel_dy = -92;                // the hanger's section, below the stand's

module as_hung() mirror([0, 1]) children();

// A flat slab at height z, so that later layers draw over earlier ones.
module layer(z, c, a = 1) color(c, a) translate([0, 0, z]) linear_extrude(0.1) children();

module line(p0, p1, w = 0.25) hull() { translate(p0) circle(d = w, $fn = 12); translate(p1) circle(d = w, $fn = 12); }

module ceiling(x0 = -36, x1 = 36, h = 4) {
    layer(0, c_ceiling) translate([x0, y_ceil]) square([x1 - x0, h]);
    layer(0.2, c_hatch) intersection() {
        translate([x0, y_ceil]) square([x1 - x0, h]);
        for (x = [x0 - h : 2.5 : x1]) line([x, y_ceil], [x + h, y_ceil + h], 0.3);
    }
    layer(0.2, c_hatch) line([x0, y_ceil], [x1, y_ceil], 0.4);
}

module bar_and_strips() {
    z = stand_bar_z();
    layer(1, c_bar) as_hung() translate([-bar_w / 2, z]) square([bar_w, bar_t]);
    for (i = [0 : 2]) {
        x = -bar_w / 2 + i * bar_w / 3;
        layer(1, c_strip) as_hung() translate([x + 0.1, z + bar_t]) square([bar_w / 3 - 0.2, strip_t]);
        // An LED in the middle of each strip.
        layer(1, c_led) as_hung() translate([x + bar_w / 6 - 1.4, z + bar_t + strip_t]) square([2.8, led_h]);
    }
}

module diffuser_shell() {
    layer(1.5, c_diff, 0.9) as_hung() translate([0, inner_h]) diffuser_section(diffuser);
}

// Text in the drawing. at is where the leader starts, beside the text, and
// to is the point it shows.
module label(at, to, title, note = "") {
    layer(3, c_text) translate(at + [-1.2, 0])
        text(title, size = 2.6, font = "Liberation Sans:style=Bold", halign = "right", valign = "center");
    if (note != "") layer(3, c_note) translate(at + [-1.2, -3.6])
        text(note, size = 2.1, font = "Liberation Sans", halign = "right", valign = "center");
    layer(3, c_line) line(at, to);
    layer(3, c_line) translate(to) circle(d = 1, $fn = 16);
}

module title(at, s) {
    layer(3, c_text) translate(at) text(s, size = 3.4, font = "Liberation Sans:style=Bold", halign = "left", valign = "baseline");
}

module note(at, s) {
    layer(3, c_note) translate(at) text(s, size = 2.1, font = "Liberation Sans", halign = "left", valign = "baseline");
}

// Dimensions, with the value written beside the line.
module dim_v(x, y0, y1, s) {
    layer(3, c_line) {
        line([x, y0], [x, y1], 0.2);
        for (y = [y0, y1]) line([x - 1.2, y], [x + 1.2, y], 0.2);
    }
    layer(3, c_text) translate([x + 1.8, (y0 + y1) / 2])
        text(s, size = 2.3, font = "Liberation Sans", halign = "left", valign = "center");
}

module dim_h(y, x0, x1, s) {
    layer(3, c_line) {
        line([x0, y], [x1, y], 0.2);
        for (x = [x0, x1]) line([x, y - 1.2], [x, y + 1.2], 0.2);
    }
    layer(3, c_text) translate([(x0 + x1) / 2, y - 2])
        text(s, size = 2.3, font = "Liberation Sans", halign = "center", valign = "top");
}

module extension(p0, p1) layer(0.5, "#bbbbbb") line(p0, p1, 0.15);

// --- Through a stand.

module stand_panel() {
    y_lip = -inner_h;                       // the trunking's open edge
    y_back = floor_t;                       // the outside of its back
    y_low = -inner_h - diffuser_z_range(diffuser)[1];   // the diffuser's lowest point

    title([-86, y_ceil + 9], "Through a stand");
    ceiling();
    layer(1, c_trunk) as_hung() trunking_profile(diffuser_spread());
    layer(1, c_stand) as_hung() stand_profile();
    bar_and_strips();
    diffuser_shell();

    label([-40, y_ceil + 2], [-33, y_ceil + 2], "Ceiling");
    label([-40, -3], [-16.3, -9], "Stand", "printed, clips onto the rib");
    label([-40, -14], [-13.5, -stand_bar_z() - bar_t / 2], "Aluminium bar", "30 × 2 mm");
    label([-40, -24], [-10, -stand_bar_z() - bar_t - strip_t - led_h / 2], "LED strips", "3 × 12 V dual white");
    label([-40, -33], [-29.4, -30], "Cable trunking", "OBO WDK 40060, PVC");
    label([-40, -44], [-25, y_lip - 0.6], "Diffuser", "printed in clear PLA");

    // Depth of the trunking, its gap to the ceiling, and its width.
    extension([duct_w / 2 + 1, y_back], [42, y_back]);
    extension([duct_w / 2 + 1, y_lip], [42, y_lip]);
    dim_v(41, y_back, y_lip, "40 mm");
    dim_v(41, y_ceil, y_back, str(y_ceil - y_back, " mm"));
    extension([-duct_w / 2, y_back - 2], [-duct_w / 2, y_low - 5]);
    extension([duct_w / 2, y_back - 2], [duct_w / 2, y_low - 5]);
    dim_h(y_low - 4, -duct_w / 2, duct_w / 2, "60 mm");
}

// --- Through a hanger, across the hooks.

module hanger_panel() {
    module cut(y) projection(cut = true) rotate([90, 0, 0]) translate([0, -y, 0]) children();
    yh = mount_hook_y();

    title([-86, y_ceil + 9], "Through a hanger");
    ceiling();
    // The trunking, with the two big slots the hooks go through.
    layer(1, c_trunk) as_hung() difference() {
        trunking_profile(diffuser_spread());
        for (s = [-1, 1]) translate([s * slot_x - slot_w / 2, -floor_t - 1]) square([slot_w, floor_t + 1.01]);
    }
    layer(1, c_plate) cut(yh) mount_plate();
    layer(1.2, c_hook) cut(yh) mount_hooks();
    bar_and_strips();
    diffuser_shell();

    label([-40, y_ceil + 2], [-33, y_ceil + 2], "Ceiling");
    label([-40, 6], [-22, 6.5], "Hanger plate", "printed, glued to the ceiling");
    label([-40, -6], [-slot_x - 1, -2.5], "Hook", "through a slot in the back");
    note([-86, -inner_h - diffuser_z_range(diffuser)[1] - 6],
         "The bar and strips run the whole length; the stands sit between the hangers.");
}

stand_panel();
translate([0, panel_dy]) hanger_panel();
