// Diffuser segments that snap onto the trunking like its lid, or slide in
// from one end. A leg along each edge goes into the groove in the lip, up
// against its outer side, and a ridge on the inner edge of the leg's tip
// snaps in under the inner prong's bulge; the trunking's outer prong springs
// out to let it past, helped by a taper on the leg's outer face. The legs
// sit a little wider apart than the lips, so the trunking's walls spring
// back in against them. Each segment overlaps the next so no light escapes
// at the joins. Three types:
//
//   textured  Flat plate, printed with its outer face on a textured bed.
//             Spreads the light. Joins with a 45° scarf.
//   prisms    Flat plate with ridges along the lamp, on its inner face
//             (towards the LEDs) with the front flat, or on its outer face;
//             printed standing on its end. Joins with a stepped lap.
//   curved    Shell that rises dome_h above the trunking, printed standing
//             on its end. Joins with a stepped lap.
//
// In a stepped lap, a tongue made of the inner part of the plate or shell
// (with the ridges, if they are inside) runs past the end and slides under
// the start of the next segment.
//
// seg_len is the length each segment adds to the lamp; segments line up
// end to end at that pitch. Short segments (the default 50 mm) are the test
// pieces: print two of a type and slide them in together to check the join.
//
// A code is engraved on the inner face over the left inner prong, mirrored
// so it reads from inside: TX textured, PR prisms (with the pitch), CV
// curved (with the height).
//
// openscad -o test-prisms.stl -D 'type="prisms"' cad/diffuser.scad
// openscad -o segment-curved.stl -D 'type="curved"' -D seg_len=200 cad/diffuser.scad

include <params.scad>
use <trunking.scad>

type    = "textured";  // textured, prisms or curved
seg_len = 50;          // length each segment adds to the lamp
t       = 1.2;         // plate or shell thickness: three 0.4 mm lines
print   = true;        // false: lamp coordinates (for assembly.scad)

// Legs in the lip grooves (shape in params.scad). The outer face slopes in
// by the taper from the neck to the tip; less taper holds tighter. The flat
// plates and the curved shell have their own: at the same taper (0.2) the
// flat test segments were too tight and the curved one too loose, as the
// curved shell gives more.
leg_t   = 2.5;   // leg thickness at the neck; the groove's neck is 3.3 mm
taper_flat   = 0.3;  // textured and prisms
taper_curved = 0.1;
catch   = 0.33;  // how far the ridge's tip reaches in past the bulge
leg_fit = 0.02;  // clearance between the ridge and the groove
// Each leg sits this much further out than its lip (lip_lean in params.scad
// is where the lips sit on their own), so the walls bend out and spring
// back against it. 0.1 fitted both the curved and the prisms type; 0.6
// (1 mm more between the legs) is the next try.
spread  = 0.6;

// Prisms: ridges along the lamp. On the outer face they cover the whole
// width and reflect light that reaches them steeply back into the trunking,
// to come round again, as the prism film in an LCD backlight does. On the
// inner face they cover the lit opening and bend the light on its way in,
// and the front stays flat.
prism_face = "inner";  // inner or outer
prism_p    = 2;        // pitch (3 in the first, outer, test)
prism_apex = 90;       // angle at the tip of each ridge

// Curved shell.
dome_h  = 10;    // rise of the outer face above the trunking's top edge

// Joints.
lap     = 5;     // length of the tongue in a stepped lap
lap_fit = 0.15;  // clearance around the tongue
slope = 1;       // scarf: y moves this much per mm of z (1 = 45°)
joint_gap = 0.1; // gap between the end faces of neighbouring segments

// --- Lamp coordinates: x across, y along, z = 0 at the trunking's top edge.

edge_x    = lip_x + spread;         // middle to the outer face of each leg
a         = edge_x - groove_in;     // over the inner prong: the curved shell's
                                    // base and the edge of the tongue
leg_depth = groove_floor - 0.3;     // how far the legs reach down
prism_h   = prism_p / 2 / tan(prism_apex / 2);
tongue_t  = (t - lap_fit) / 2;      // the tongue, and what is left above its slot

assert(prism_face == "inner" || prism_face == "outer",
       str("unknown prism_face: ", prism_face));

module along_y(y0, y1) {
    translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children();
}

// Both legs of a type, 2D (x, z). The outer face rests against the outer
// prong at the neck, and below the neck slopes in by the taper towards the
// tip: while the ridge passes the bulge, the part of the leg level with the
// outer prong is that much narrower, so the prong bends less. The ridge runs
// from below the bulge out to its tip, at the deepest point of the hollow
// under the bulge, then slopes back to the bottom of the leg as a lead-in;
// it is trimmed to stay leg_fit clear of the groove, so it follows the lip
// shape in params.scad. leg_t only sets how stiff the leg is: the snap
// depends on catch and the taper.
module legs_profile(kind) {
    taper  = kind == "curved" ? taper_curved : taper_flat;
    u_out  = -groove_neck;           // outer face
    u_in   = u_out - leg_t;          // inner face
    u_tip  = -groove_in - catch;     // tip of the ridge
    v_tip  = -bulge_hollow;          // height of the tip
    for (s = [0, 1]) mirror([s, 0]) translate([edge_x, 0]) {
        polygon([[u_out, t / 2], [u_out, -neck_depth], [u_out - taper, -leg_depth],
                 [u_in, -leg_depth], [u_in, t / 2]]);
        // The trunking as it sits with the diffuser in, with its lip at u = 0.
        difference() {
            polygon([[u_in + 0.01, -(neck_depth + leg_fit)], [u_tip, v_tip],
                     [u_in + 0.01, -leg_depth]]);
            offset(delta = leg_fit) translate([-edge_x, -inner_h])
                trunking_profile(spread);
        }
    }
}

module plate_profile() {
    translate([-edge_x, 0]) square([2 * edge_x, t]);
}

// As many whole ridges as fit across the opening (inner) or the plate
// (outer), centred.
module prism_ridges() {
    inner = prism_face == "inner";
    w = inner ? edge_x - lip_reach : edge_x;  // half the width they cover
    n = floor(2 * w / prism_p);
    for (i = [0 : n - 1])
        translate([(i - n / 2) * prism_p, inner ? 0 : t])
            scale([1, inner ? -1 : 1])
                polygon([[0, -0.01], [prism_p, -0.01], [prism_p, 0],
                         [prism_p / 2, prism_h], [0, 0]]);
}

// --- Curved shell.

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

module curved_profile() {
    shell(0, t);
    // Flat sides that rest on the trunking's top edges and carry the legs.
    for (s = [0, 1]) mirror([s, 0]) translate([a - t, 0]) square([edge_x - a + t, t]);
    legs_profile("curved");
}

// 2D cross-section through a segment, for the segments, the fit checks and
// assembly.scad.
module diffuser_section(kind = type) {
    if (kind == "curved") curved_profile();
    else {
        plate_profile();
        if (kind == "prisms") prism_ridges();
        legs_profile(kind);
    }
}

// --- Textured type, joined by a scarf.

// The space between two parallel 45° planes, seg_len apart along y.
module scarf_slab(z0, z1) {
    multmatrix([[1, 0, 0, 0], [0, 1, slope, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
        translate([-duct_w, 0, z0]) cube([2 * duct_w, seg_len - joint_gap, z1 - z0]);
}

module scarf_segment(kind) {
    z0 = -leg_depth - 1;
    z1 = t + 1;
    e = slope * (z1 - z0) + 1;  // run past both ends; the slab trims them
    intersection() {
        along_y(-e, seg_len + e) diffuser_section(kind);
        scarf_slab(z0, z1);
    }
}

// --- Prisms and curved types, joined by a stepped lap.

// The inner part of the shell or plate, which makes the tongue, with the
// ridges if they are on the inner face.
module tongue_profile(kind) {
    if (kind == "curved") shell(t - tongue_t, t);
    else {
        translate([-a, 0]) square([2 * a, tongue_t]);
        if (prism_face == "inner") prism_ridges();
    }
}

module lap_segment(kind) {
    along_y(0, lap) difference() {
        diffuser_section(kind);
        offset(delta = lap_fit) tongue_profile(kind);
    }
    along_y(lap, seg_len - joint_gap) diffuser_section(kind);
    // Tongue, under the next segment's start.
    along_y(seg_len - joint_gap, seg_len + lap - joint_gap) tongue_profile(kind);
}

// --- Label, orientation and output.

function label(kind) =
    kind == "textured" ? "TX" :
    kind == "prisms"   ? str("PR", prism_p) :
    kind == "curved"   ? str("CV", dome_h) : "?";

// For check.scad, fit-test.scad and assembly.scad.
function diffuser_seg_len() = seg_len;
function diffuser_spread() = spread;
function diffuser_joint_gap() = joint_gap;
// How far a segment's tongue reaches past its end (end_cap.scad).
function diffuser_tongue_len() = lap - joint_gap;
// Lowest and highest z of a segment's cross-section.
function diffuser_z_range(kind) =
    [-leg_depth, kind == "curved" ? dome_h
                 : kind == "prisms" && prism_face == "outer" ? t + prism_h : t];

// One segment in lamp coordinates.
module segment(kind = type) {
    difference() {
        if (kind == "textured") scarf_segment(kind);
        else if (kind == "prisms" || kind == "curved") lap_segment(kind);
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
else if (type == "textured")
    translate([0, 0, t]) rotate([180, 0, 0]) segment();  // outer face down
else
    rotate([90, 0, 0]) segment();          // standing on its end
