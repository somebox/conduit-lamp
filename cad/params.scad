// Shared dimensions for the conduit lamp, in millimetres.
//
// Values marked MEASURED were checked on the real parts. Values marked PHOTO
// were traced from a photo of the cut end, straightened to the measured
// 60 x 40 outline; expect them to be off by up to about 0.3 mm. Values marked
// ESTIMATE are guesses. The fit test (cad/fit-test.scad) checks them.
//
// Coordinates used by every part: x runs across the trunking (0 in the
// middle), y runs along it, z points from the floor up to the opening.

// --- Trunking: OBO WDK 40060 RW (article 6191134) ---------------------------

duct_w  = 60;    // MEASURED outside width
duct_h  = 40;    // MEASURED outside depth, floor to the top of the lips
wall_t  = 1.3;   // PHOTO side wall thickness
floor_t = 1.5;   // ESTIMATE floor thickness (hidden in the photo)

inner_w = duct_w - 2 * wall_t;   // width between the side walls
inner_h = duct_h - floor_t;      // floor to the top edge

// The lip along the top of each side wall, where the lid snaps on: a groove
// that opens upwards between an inner and an outer prong, on a web that
// reaches in from the wall. The groove is narrowest near the top, between a
// bulge on the inner prong and the outer prong leaning in, and widens below
// it; the diffuser's legs snap in under the inner prong's bulge. PHOTO,
// traced from the right-hand lip averaged with the mirrored left one, with
// the groove's sides moved in to the measured 3.3 mm opening.
//
// Points (u, v) of the right-hand lip: u is measured from the outer face
// (negative is inwards), v down from the top edge (negative).
lip_pts = [
    [-8.70, -2.70], [-9.10, -3.05], [-9.80, -4.10], [-10.30, -5.30],  // inner prong, inside
    [-10.25, -5.90], [-9.65, -6.60], [-9.20, -6.80], [-8.50, -6.95],
    [-7.60, -6.95], [-5.90, -6.65], [-4.70, -6.65], [-3.05, -6.80],   // underside of the web
    [-2.15, -7.15], [-1.75, -7.45], [-wall_t, -8.45], [-wall_t, -12],
    [0, -12], [0, -8.05], [-0.60, -7.50], [-1.00, -6.70],             // outside, stepped in
    [-2.15, -5.30], [-2.45, -4.65], [-2.30, -4.10], [-2.35, -3.00],
    [-2.05, -2.35], [-1.55, -2.05], [-1.25, -1.70], [-1.30, -1.45],   // outer barb
    [-1.95, -0.25], [-2.15, 0], [-2.50, -0.15], [-2.85, -0.45],       // top of the outer prong
    [-4.18, -2.05], [-4.18, -2.75], [-3.93, -3.60], [-3.93, -4.10],   // groove, outer side
    [-3.58, -5.10], [-3.83, -5.45], [-5.10, -5.50], [-7.00, -5.45],   // groove floor
    [-7.53, -5.30], [-7.73, -5.15], [-7.83, -4.75], [-7.78, -4.05],   // groove, inner side
    [-7.63, -3.55], [-7.48, -3.00], [-7.63, -2.45]                    // bulge, top of the inner prong
];
// Landmarks of that shape, for the parts that fit it.
lip_reach    = 10.3;  // outer face to the inside of the inner prong
groove_in    = 7.48;  // outer face to the inner prong's bulge, at the neck
groove_neck  = 4.18;  // outer face to the outer prong, at the neck
                      // (so the neck is 3.3 mm wide: MEASURED)
neck_depth   = 3.0;   // top edge down to the inner prong's bulge
groove_floor = 5.45;  // top edge down to the groove floor
bulge_hollow = 4.75;  // top edge down to the deepest point of the hollow
                      // under the bulge (7.83 from the outer face)

// The side walls lean in a little towards the top, so the lips sit closer
// together than the outside width at the floor. The diffuser is made to fit
// the lips where they sit, plus spread (diffuser.scad) on each side so the
// walls press back on it. ESTIMATE: measure across the lips' outer faces at
// the top, without a diffuser, to set it.
lip_lean = 0.2;                       // each lip, further in than duct_w / 2
lip_x    = duct_w / 2 - lip_lean;     // middle to the outer face of each lip

opening_w = 2 * (lip_x - lip_reach);  // lit opening between the inner prongs

// The T-shaped rib down the middle of the floor, made for a divider to clip
// onto. Points (x, y) with y up from the floor. The floor seems to rise a
// little around the rib's foot (or that was dirt); the hump keeps clear of
// it. PHOTO.
rib_pts = [
    [-3.6, 0], [-3.4, 0.6], [-1.0, 0.6], [-0.75, 1.0], [-0.7, 2.6],   // foot and stem
    [-1.25, 2.9], [-2.0, 2.95], [-2.35, 3.15],                        // underside of the head
    [-2.15, 3.75], [-1.6, 4.45], [-1.05, 5.0], [-0.3, 5.2],           // top of the head
    [0.3, 5.2], [1.05, 5.0], [1.6, 4.45], [2.15, 3.75],
    [2.35, 3.15], [2.0, 2.95], [1.25, 2.9],
    [0.7, 2.6], [0.75, 1.0], [1.0, 0.6], [3.4, 0.6], [3.6, 0]
];
rib_foot_w  = 7.2;   // width of the hump at the foot
rib_foot_h  = 0.6;
rib_stem_w  = 1.5;   // stem, widest point between the foot and the head
rib_head_w  = 4.7;
rib_head_y  = 2.9;   // floor to the underside of the head
rib_h       = 5.2;   // floor to the top of the head

// Slots through the floor ("Bodenlochung"), for screwing the trunking to a
// wall or ceiling: two rows, one each side of the rib, with their long side
// along the trunking and round ends. Each group has a small and a big slot
// in each row; the ceiling mounts use the big ones. MEASURED twice: the
// big slot 13.6 x 6.5 and 14 x 7 mm, the small one 7.8 x 4.4 and 8 x 4.6
// mm, with 14 mm of floor between them, and groups 163 to 164 mm apart.
// The sizes take the smaller reading, so the mounts' hooks and latch still
// go in if that one is right.
slot_w = 6.5;  // MEASURED big slot, across
slot_l = 13.6; // MEASURED big slot, along
slot_span = 13;  // MEASURED floor between the two rows' big slots, across
// Middle of the trunking to the middle of each row. Taken from the slots'
// inner edges, so if the slots are the larger reading (7 mm wide) only
// their outer edges move, and the hooks still fit.
slot_x = slot_span / 2 + slot_w / 2;
small_w = 4.4; // MEASURED small slot, across
small_l = 7.8; // MEASURED small slot, along
slot_gap = 14; // MEASURED floor between the small and the big slot

// --- Aluminium bar and LED strips -------------------------------------------

bar_w = 30;  // MEASURED flat bar, three strips side by side
bar_t = 2;   // MEASURED

strip_t = 0.6;  // ESTIMATE strip PCB plus adhesive tape
led_h   = 0.8;  // ESTIMATE height of an LED above the strip (2835 package)

// Distance from the top of the LEDs to the top edge of the trunking, where
// the diffuser's inner face sits. Smaller puts the bar higher, closer to the
// diffuser: brighter and more even across the width, but the single LEDs
// show more. The stand is built from this.
led_gap = 15;
// Width along the outer edge of each outer strip with no LEDs or resistors.
// The stand's hooks rest on this edge, so they never reach further in.
strip_edge_free = 1.0;  // ESTIMATE

// --- Printing ---------------------------------------------------------------

fit = 0.3;  // clearance for parts that slide on each other
$fn = 48;
