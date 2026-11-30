// Diffuser segments that snap onto the trunking like its lid, or slide in
// from one end. A leg along each edge goes into the groove in the lip, up
// against its outer side, and a ridge on the inner edge of the leg's tip
// snaps in under the inner prong's bulge; the trunking's outer prong springs
// out to let it past, helped by a taper on the leg's outer face. Each segment
// overlaps the next so no light escapes at the joins. Three types:
//
//   textured  Flat plate, printed with its outer face on a textured bed.
//             Joins with a 45° scarf.
//   bumps     Flat plate with lens bumps on its inner face (towards the
//             LEDs), on a hexagonal grid. Joins with a 45° scarf.
//   curved    Shell that rises dome_h above the trunking, printed standing
//             on its end. Joins with a stepped lap: a tongue of the inner
//             half of the shell slides under the next segment.
//
// seg_len is the length each segment adds to the lamp; segments line up
// end to end at that pitch. Short segments (the default 50 mm) are the test
// pieces: print two of a type and slide them in together to check the join.
//
// A code is engraved on the inner face over the left inner prong, mirrored
// so it reads from inside: TX textured, BU bumps (with the pitch), CV curved (with
// the height).
//
// openscad -o test-bumps.stl -D 'type="bumps"' cad/diffuser.scad
// openscad -o segment-curved.stl -D 'type="curved"' -D seg_len=200 cad/diffuser.scad

include <params.scad>
use <trunking.scad>

type    = "textured";  // textured, bumps or curved
seg_len = 50;          // length each segment adds to the lamp
t       = 2;           // plate or shell thickness
print   = true;        // false: lamp coordinates (for assembly.scad)

// Legs in the lip grooves (shape in params.scad).
leg_t   = 2.4;   // leg thickness at the neck; the groove's neck is 3.3 mm
taper   = 0.4;   // the outer face slopes in by this much from the neck to the tip
catch   = 0.15;  // how far the ridge reaches past the neck, before leg_fit
leg_fit = 0.1;   // clearance between the ridge and the groove, and under the leg

// Bumps: half-ellipsoids on the inner face. The row spacing is adjusted a
// little so the pattern repeats exactly at seg_len and runs on across joins.
bump_p = 4;    // pitch across, also the bump diameter
bump_h = 1.5;  // height

// Curved shell and its lap joint.
dome_h  = 10;    // rise of the outer face above the trunking's top edge
lap     = 5;     // length of the tongue
lap_fit = 0.15;  // clearance around the tongue

slope = 1;  // scarf: y moves this much per mm of z (1 = 45°)
joint_gap = 0.1;  // gap between the end faces of neighbouring segments

// --- Lamp coordinates: x across, y along, z = 0 at the trunking's top edge.

a = duct_w / 2 - groove_in;          // the curved shell's base, over the inner prong
leg_depth = groove_floor - 0.3;     // how far the legs reach down

module along_y(y0, y1) {
    translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children();
}

// Both legs, 2D (x, z). The outer face rests against the outer prong at the
// neck, and below the neck slopes in by taper towards the tip: while the
// ridge passes the bulge, the part of the leg level with the outer prong is
// that much narrower, so the prong bends less. The ridge runs from below the
// bulge out to its tip, then slopes back to the bottom of the leg as a
// lead-in; it is trimmed to stay leg_fit clear of the groove, so it follows
// the lip shape in params.scad. leg_t only sets how stiff the leg is: the
// snap depends on catch and taper.
module legs_profile() {
    u_out  = -groove_neck;           // outer face
    u_in   = u_out - leg_t;          // inner face
    u_tip  = -groove_in - catch;     // tip of the ridge
    v_tip  = -(groove_floor - 1);    // height of the tip, in the widening under the bulge
    for (s = [0, 1]) mirror([s, 0]) translate([duct_w / 2, 0]) {
        polygon([[u_out, t / 2], [u_out, -neck_depth], [u_out - taper, -leg_depth],
                 [u_in, -leg_depth], [u_in, t / 2]]);
        difference() {
            polygon([[u_in + 0.01, -(neck_depth + leg_fit)], [u_tip, v_tip],
                     [u_in + 0.01, -leg_depth]]);
            offset(delta = leg_fit) translate([-duct_w / 2, -inner_h]) trunking_profile();
        }
    }
}

module plate_profile() {
    translate([-duct_w / 2, 0]) square([duct_w, t]);
}

// --- Flat types, joined by a scarf.

// Bump centres across the lit opening, for a row with or without the
// half-pitch shift.
function bump_xs(shifted) =
    let (x_lim = opening_w / 2,
         cols = floor((2 * x_lim - bump_p / 2) / bump_p))
    [for (i = [0 : cols - 1])
        let (x = -x_lim + bump_p / 2 + i * bump_p + (shifted ? bump_p / 2 : 0))
        if (x + bump_p / 2 <= x_lim) x];

module bump_field(y0, y1) {
    n = max(1, round(seg_len / (bump_p * sqrt(3))));
    row = seg_len / (2 * n);  // two rows per repeat, n repeats per segment
    for (j = [floor(y0 / row) : ceil(y1 / row)], x = bump_xs(abs(j) % 2 == 1))
        translate([x, j * row, 0])
            intersection() {
                scale([bump_p / 2, bump_p / 2, bump_h]) sphere(r = 1, $fn = 24);
                translate([-bump_p, -bump_p, -bump_h])
                    cube([2 * bump_p, 2 * bump_p, bump_h]);
            }
}

// The space between two parallel 45° planes, seg_len apart along y.
module scarf_slab(z0, z1) {
    multmatrix([[1, 0, 0, 0], [0, 1, slope, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
        translate([-duct_w, 0, z0]) cube([2 * duct_w, seg_len - joint_gap, z1 - z0]);
}

module flat_segment(kind) {
    z0 = -leg_depth - bump_h - 1;
    z1 = t + 1;
    e = slope * (z1 - z0) + 1;  // run past both ends; the slab trims them
    intersection() {
        union() {
            along_y(-e, seg_len + e) { plate_profile(); legs_profile(); }
            if (kind == "bumps") bump_field(-e, seg_len + e);
        }
        scarf_slab(z0, z1);
    }
}

// --- Curved type, joined by a stepped lap.

module ellipse(rx, rz) { scale([rx, rz]) circle(r = 1, $fn = 120); }

module above_edge() { translate([-duct_w, 0]) square([2 * duct_w, dome_h + 1]); }

module shell(r_out, r_in) {
    // Band between two ellipses r_out and r_in mm in from the outer face.
    intersection() {
        difference() {
            ellipse(a - r_out, dome_h - r_out);
            ellipse(a - r_in, dome_h - r_in);
        }
        above_edge();
    }
}

module inner_half() { shell(t / 2, t); }

module curved_profile() {
    shell(0, t);
    // Flat sides that rest on the trunking's top edges and carry the legs.
    for (s = [0, 1]) mirror([s, 0]) translate([a - t, 0]) square([duct_w / 2 - a + t, t]);
    legs_profile();
}

module curved_segment() {
    along_y(0, lap) difference() {
        curved_profile();
        offset(delta = lap_fit) inner_half();
    }
    along_y(lap, seg_len - joint_gap) curved_profile();
    // Tongue, under the next segment's start.
    along_y(seg_len - joint_gap, seg_len + lap - joint_gap) inner_half();
}

// 2D cross-section through a segment (through a row of bumps), for
// assembly.scad.
module diffuser_section(kind = type) {
    if (kind == "curved") curved_profile();
    else {
        plate_profile();
        legs_profile();
        if (kind == "bumps")
            for (x = bump_xs(false)) translate([x, 0]) intersection() {
                scale([bump_p / 2, bump_h]) circle(r = 1, $fn = 24);
                translate([-bump_p, -bump_h]) square([2 * bump_p, bump_h]);
            }
    }
}

// --- Label, orientation and output.

function label(kind) =
    kind == "textured" ? "TX" :
    kind == "bumps"    ? str("BU", bump_p) :
    kind == "curved"   ? str("CV", dome_h) : "?";

// For check.scad and fit-test.scad.
function diffuser_seg_len() = seg_len;
// Lowest and highest z of a segment's cross-section.
function diffuser_z_range(kind) = [-leg_depth, kind == "curved" ? dome_h : t];

// One segment in lamp coordinates.
module segment(kind = type) {
    difference() {
        if (kind == "curved") curved_segment();
        else if (kind == "textured" || kind == "bumps") flat_segment(kind);
        else assert(false, str("unknown type: ", kind));
        // On the inner face over the left inner prong, which shades it.
        translate([-(a - t / 2), lap + 3, -0.01])
            linear_extrude(0.3) mirror([1, 0]) rotate(90)
                text(label(kind), size = 2, halign = "left", valign = "center",
                     font = "Liberation Sans:style=Bold");
    }
}

if (!print)
    segment();
else if (type == "curved")
    rotate([90, 0, 0]) segment();          // standing on its end
else
    translate([0, 0, t]) rotate([180, 0, 0]) segment();  // outer face down
