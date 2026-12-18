// End caps for the curved diffuser. Each is a cup that slides over the end
// of the trunking and the diffuser on it, like OBO's own cap, and is held
// by a clip that slides along the floor rib, with the same slot as the
// stand. Lay the diffuser segments with their socket ends towards the
// plain cap and their tongues towards the controller cap.
//
//   plain       The diffuser runs to the trunking's end, with a segment's
//               socket end in the cap.
//   controller  Closes the end over the last 15 cm, which have no LEDs.
//               The diffuser stops cover_len short of the trunking's end;
//               the cap reaches cap_depth over it, and from past the last
//               tongue its top slopes down to a flat end over the
//               trunking. A cradle on the rib holds the BTF-LIGHTING C02W
//               lying flat, with its input end (the DC jack and the V+/V-
//               terminal) in a window in the cap, level with the outside.
//
// The controller snaps into the cradle from above: tilt it nose down so
// the mounting ear on its input end goes into the notch at the bottom of
// the window, then press the back down between the rails. The bumps along
// the rails' top edges hold it down, the frame around the window holds it
// when the plug is pulled, and the stops at the back of the rails when it
// is pushed in. Then slide the cradle into the trunking along the rib until
// the cap sits over the end.
//
// Print with the end face down, without supports: on the controller cap a
// 45° ramp leads up to the far clip, and the stops behind the controller
// are 1.5 mm ledges.
//
// openscad -o cap-plain.stl -D 'part="plain"' cad/end_cap.scad
// openscad -o cap-controller.stl -D 'part="controller"' cad/end_cap.scad

include <params.scad>
use <trunking.scad>
use <stand.scad>
use <diffuser.scad>

part  = "controller";  // plain or controller
print = true;          // false: lamp coordinates (for check.scad)

cap_wall  = 2;     // walls of the cup
cap_end   = 2.5;   // end wall of the plain cap
cap_depth = 10;    // how far the cup reaches over the diffuser
cap_fit   = 0.3;   // clearance between the cup and the trunking and diffuser
clip_len  = 10;    // each clip on the floor rib
cover_len = 25;    // controller cap: the trunking it covers past the
                   // diffuser's end
tongue_room = 3;   // controller cap: room past the last tongue, in case the
                   // segments add up a little longer than the trunking

// BTF-LIGHTING C02W. DATASHEET: 35.6 x 16.5 mm across the body. MEASURED:
// 67 mm long without the mounting ears, 74 mm with them. ESTIMATE: the
// 7 mm split evenly between the two ends, and the input end's ear width,
// thickness and offset, scaled from the datasheet drawing.
ctl_w   = 35.6;
ctl_h   = 16.5;
ctl_len = 67;     // the body, without the ears
ear_len = 3.5;    // how far the input end's ear reaches past the body
ear_w   = 13.6;
ear_t   = 2;      // at the bottom of the body
ear_x   = -3.7;   // its middle from the body's middle, + to the right
                  // looking at the input end

ctl_fit = 0.3;    // around the controller in the cradle
lip     = 1;      // frame around the window, which the input end rests against
tray_t  = 1.6;
rail_t  = 2;
snap    = 0.4;    // how far the bumps along the rails reach over the controller
stop    = 1.5;    // how far the stops behind the controller reach in

// --- Lamp coordinates: x across, y along the lamp from the trunking's end
// (+ inwards), z up from the inside of the floor.

// Thickness of the end wall. On the controller cap the ear reaches through
// it, so its tip ends level with the outside.
function end_t(kind) = kind == "plain" ? cap_end : max(cap_end, ear_len);

z_c    = rib_clip_height() + tray_t;   // underside of the controller
touch  = 0.02;                         // the input end rests on the frame
y_rear = touch + ctl_len + ctl_fit;    // the stops behind the controller
y_end  = y_rear + 2;                   // end of the cradle
x_in   = ctl_w / 2 + ctl_fit;          // inner face of each rail
z_top  = z_c + ctl_h + 0.1;            // underside of the bumps
// On the controller cap, where the top reaches the dome: clear of the
// last segment's tongue, which reaches back from cover_len.
ramp_end = cover_len - diffuser_tongue_len() - tongue_room;

module along_y(y0, y1) {
    translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children();
}

// The trunking and the diffuser on it.
module end_section() {
    trunking_profile(diffuser_spread());
    translate([0, inner_h]) diffuser_section("curved");
}

// The inside of the cup, with cap_fit to spare: around the trunking and
// diffuser, or (flat_pocket) the trunking alone.
module pocket() { offset(delta = cap_fit) hull() end_section(); }
module flat_pocket() { offset(delta = cap_fit) hull() trunking_profile(diffuser_spread()); }

// The cup's shape from y0 to y1, grown by r. On the controller cap it is
// flat up to the trunking's end (y = 0) and slopes up to the dome at
// ramp_end.
module cup_shape(kind, y0, y1, r) {
    if (kind == "plain")
        along_y(y0, y1) offset(r = r) pocket();
    else hull() {
        along_y(y0, max(0, y0 + 0.01)) offset(r = r) flat_pocket();
        along_y(ramp_end, y1) offset(r = r) pocket();
    }
}

module cup(kind) {
    reach = kind == "plain" ? cap_depth : cover_len + cap_depth;
    difference() {
        cup_shape(kind, -end_t(kind), reach, cap_wall);
        cup_shape(kind, 0, reach + 1, 0);
    }
}

// Kept 0.02 mm off the floor, so the 3D fit checks don't count its resting
// on the floor as an overlap.
module clip(y0) {
    along_y(y0, y0 + clip_len) translate([0, 0.02]) rib_clip_profile();
}

// A 45° ramp under a clip that starts at y0, for one that hangs from the
// cradle's tray: printed end face down, the clip's start would otherwise be
// a flat overhang. It is the clip's profile with the slot kept open, cut
// back from the floor by as much as it lies before y0, so it grows from the
// tray down to the clip and slides along the rib with it.
module clip_ramp(y0) {
    h = rib_clip_height() + 0.02;   // the clip's top, against the tray
    intersection() {
        along_y(y0 - h, y0 + 0.01) translate([0, 0.02]) rib_clip_profile();
        // z >= y0 - y
        translate([-duct_w, 0, 0]) rotate([90, 0, 90]) linear_extrude(2 * duct_w)
            polygon([[y0 - h, h], [y0 + 0.01, -0.01], [y0 + 0.01, h]]);
    }
}

// --- The controller cap's cradle.

// Right-hand rail, with a bump along its top edge that the controller
// snaps under; the bump's top slopes so the rail springs out.
module rail_profile() {
    translate([x_in, z_c - tray_t]) square([rail_t, z_top - z_c + tray_t + 2 * snap + 0.8]);
    polygon([[x_in + 0.01, z_top], [x_in - snap, z_top], [x_in + 0.01, z_top + 2 * snap + 0.8]]);
}

module cradle() {
    along_y(0, y_end) translate([-x_in - rail_t, z_c - tray_t])
        square([2 * (x_in + rail_t), tray_t]);
    clip(0);   // on the end wall
    clip(y_end - clip_len);
    clip_ramp(y_end - clip_len);
    for (s = [0, 1]) mirror([s, 0, 0]) {
        along_y(0, y_end) rail_profile();
        // Stop behind the controller, clear of the ears at its bottom.
        along_y(y_rear, y_end) translate([x_in - stop, z_c + 3]) square([stop + 0.01, ctl_h - 3]);
    }
}

// The window for the input end, inside a frame of width lip, with a notch
// at the bottom for the ear.
module window() {
    along_y(-end_t("controller") - 1, 0.01) {
        translate([-ctl_w / 2 + lip, z_c + lip]) square([ctl_w - 2 * lip, ctl_h - 2 * lip]);
        translate([ear_x - ear_w / 2 - 0.5, z_c - 0.3]) square([ear_w + 1, ear_t + 0.6]);
    }
}

// The C02W where the cradle holds it, for the checks and pictures.
module cap_controller() {
    translate([-ctl_w / 2, touch, z_c + 0.01]) cube([ctl_w, ctl_len, ctl_h]);
    translate([ear_x - ear_w / 2, touch - ear_len, z_c + 0.01])
        cube([ear_w, ear_len + 0.01, ear_t]);
}

// --- Parts.

// One cap in lamp coordinates.
module end_cap(kind = part) {
    assert(kind == "plain" || kind == "controller", str("unknown part: ", kind));
    if (kind == "plain") {
        cup(kind);
        clip(0);
    } else {
        difference() {
            union() { cup(kind); cradle(); }
            window();
        }
    }
}

// The trunking over the first len mm and a diffuser segment, for
// check.scad: at the plain end with its socket end at the trunking's end,
// at the controller end stopping at cover_len with its tongue towards the
// cap. Each starts 0.02 mm in from where it rests, so the check doesn't
// count resting as an overlap.
module lamp_end(kind, len = 120) {
    along_y(0.02, len) trunking_profile(diffuser_spread());
    body = diffuser_seg_len() - diffuser_joint_gap();
    if (kind == "plain")
        translate([0, 0.02, inner_h]) segment("curved");
    else
        translate([0, cover_len + 0.02 + body, inner_h]) mirror([0, 1, 0]) segment("curved");
}

if (!print)
    end_cap();
else
    translate([0, 0, end_t(part)]) rotate([90, 0, 0]) end_cap();  // end face down
