// Short diffuser test pieces, to compare surface patterns before printing
// the full-length diffuser. Each piece is as wide as the trunking and rests
// on its top edges, so it can be laid on a short cut piece of trunking over
// a lit strip. The pattern covers the opening between the lid lips; the
// sides are flat.
//
// A short code is engraved under the left edge (mirrored, so it reads from
// below): FL flat, RX ribs across the lamp, RL ribs along the lamp, BU bumps,
// DO dome, CL clip test. The number after it is the main size setting.
//
// openscad -o bumps.stl -D 'test="bumps"' cad/diffuser-tests.scad
// openscad -o bumps-3.stl -D 'test="bumps"' -D bump_p=3 cad/diffuser-tests.scad

include <params.scad>

test   = "flat";  // flat, ribs_across, ribs_along, bumps, dome or clip
orient = "";      // "flat" (base on the bed) or "upright" (profile on the
                  // bed, length along z); empty picks the usual one per test

len = 50;  // along the lamp
t   = 1.2; // base plate or shell thickness

// Ribs: half-round ridges. "Across" ridges run across the lamp and blend
// the LEDs of a strip into a line; "along" ridges run with the strips and
// blend the three strips into one band.
rib_p = 4;    // pitch, also the ridge width
rib_h = 1.2;  // ridge height

// Bumps: half-ellipsoids on a hexagonal grid; they blend in both directions.
bump_p = 4;    // pitch, also the bump diameter
bump_h = 1.5;  // bump height

// Dome: a curved shell over the opening, rising above the trunking.
dome_h     = 10;
dome_solid = false;  // true makes a solid lens instead of a shell

// Clip test: legs that reach down inside the lid lips, with a barb that
// catches under them. Needs lip_in and lip_depth measured first.
clip_leg_t = 1.2;
clip_catch = 0.8;  // how far the barb reaches under the lip
clip_lead  = 2;    // length of the barb's sloped lead-in

// --- Pieces (z = 0 is the top edge of the trunking) -------------------------

module plate(w = duct_w) {
    translate([-w / 2, 0, 0]) cube([w, len, t]);
}

module flat() { plate(); }

module ribs_across() {
    plate();
    n = floor(len / rib_p);
    y0 = (len - n * rib_p) / 2 + rib_p / 2;
    for (i = [0 : n - 1])
        translate([0, y0 + i * rib_p, t])
            intersection() {
                rotate([0, 90, 0]) scale([rib_h, rib_p / 2, 1])
                    cylinder(r = 1, h = opening_w, center = true);
                translate([-opening_w / 2, -rib_p, 0])
                    cube([opening_w, 2 * rib_p, rib_h]);
            }
}

module ribs_along() {
    plate();
    n = floor(opening_w / rib_p);
    x0 = -n * rib_p / 2 + rib_p / 2;
    for (i = [0 : n - 1])
        translate([x0 + i * rib_p, 0, t])
            intersection() {
                rotate([-90, 0, 0]) scale([rib_p / 2, rib_h, 1])
                    cylinder(r = 1, h = len);
                translate([-rib_p, 0, 0]) cube([2 * rib_p, len, rib_h]);
            }
}

module bumps() {
    plate();
    row = bump_p * sqrt(3) / 2;  // row spacing of a hexagonal grid
    rows = floor((len - bump_p) / row) + 1;
    cols = floor((opening_w - bump_p) / bump_p) + 1;
    for (j = [0 : rows - 1], i = [0 : cols - 1]) {
        shift = (j % 2) * bump_p / 2;
        x = -opening_w / 2 + bump_p / 2 + i * bump_p + shift;
        if (x + bump_p / 2 <= opening_w / 2 + 0.01)
            translate([x, bump_p / 2 + j * row, t])
                intersection() {
                    scale([bump_p / 2, bump_p / 2, bump_h]) sphere(r = 1, $fn = 24);
                    translate([-bump_p, -bump_p, 0]) cube([2 * bump_p, 2 * bump_p, bump_h]);
                }
    }
}

module dome_profile() {
    a = opening_w / 2;
    intersection() {
        difference() {
            scale([a, dome_h]) circle(r = 1, $fn = 96);
            if (!dome_solid)
                scale([a - t, dome_h - t]) circle(r = 1, $fn = 96);
        }
        translate([-a, 0]) square([2 * a, dome_h]);
    }
    // Flat sides that rest on the trunking's top edges.
    for (s = [-1, 1])
        translate([s > 0 ? a - t : -duct_w / 2, 0])
            square([duct_w / 2 - a + t, t]);
}

module dome() {
    rotate([-90, 0, 0]) mirror([0, 1, 0]) linear_extrude(len) dome_profile();
}

module clip_profile() {
    x_out = opening_w / 2 - fit;     // outer face of each leg
    z_barb = -(lip_depth + fit);     // underside of the lip, plus clearance
    translate([-duct_w / 2, 0]) square([duct_w, t]);
    for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0]) {
        translate([x_out - clip_leg_t, z_barb - clip_lead])
            square([clip_leg_t, -z_barb + clip_lead + t]);
        // Barb: flat top that catches under the lip, sloped below.
        polygon([
            [x_out, z_barb],
            [x_out + clip_catch, z_barb],
            [x_out, z_barb - clip_lead]
        ]);
    }
}

module clip() {
    rotate([-90, 0, 0]) mirror([0, 1, 0]) linear_extrude(20) clip_profile();
}

// --- Label and output -------------------------------------------------------

function label() =
    test == "flat"        ? str("FL", t) :
    test == "ribs_across" ? str("RX", rib_p) :
    test == "ribs_along"  ? str("RL", rib_p) :
    test == "bumps"       ? str("BU", bump_p) :
    test == "dome"        ? str("DO", dome_h) :
    test == "clip"        ? "CL" : "?";

module piece() {
    if (test == "flat") flat();
    else if (test == "ribs_across") ribs_across();
    else if (test == "ribs_along") ribs_along();
    else if (test == "bumps") bumps();
    else if (test == "dome") dome();
    else if (test == "clip") clip();
    else assert(false, str("unknown test: ", test));
}

module labelled() {
    difference() {
        piece();
        // Under the left side, outside the lit opening.
        translate([-(duct_w + opening_w) / 4, 3, -0.01])
            linear_extrude(0.4) mirror([1, 0]) rotate(90)
                text(label(), size = 3, halign = "left", valign = "center",
                     font = "Liberation Sans:style=Bold");
    }
}

// Ribs along the lamp and the dome have their shape in the cross-section, so
// they print best standing up; the clip's legs would need support lying flat.
usual = (test == "ribs_along" || test == "dome" || test == "clip") ? "upright" : "flat";
o = orient == "" ? usual : orient;

if (o == "upright")
    // Length along z, with the end face on the bed.
    rotate([90, 0, 0]) labelled();
else
    labelled();
