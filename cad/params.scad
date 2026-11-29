// Shared dimensions for the conduit lamp, in millimetres.
//
// Values marked MEASURED were checked on the real parts. Values marked
// ESTIMATE are guesses from the OBO datasheet and photos: measure them with
// calipers on a cut piece of trunking and update them here before printing
// parts that have to fit.
//
// Coordinates used by every part: x runs across the trunking (0 in the
// middle), y runs along it, z points from the floor up to the opening.

// --- Trunking: OBO WDK 40060 RW (article 6191134) ---------------------------

duct_w  = 60;    // MEASURED outside width
duct_h  = 40;    // MEASURED outside depth
wall_t  = 1.8;   // ESTIMATE side wall thickness
floor_t = 1.8;   // ESTIMATE floor thickness

inner_w = duct_w - 2 * wall_t;   // width between the side walls
inner_h = duct_h - floor_t;      // floor to the top edge

// The lips at the top of each side wall that the lid snaps onto.
lip_in    = 3.2;  // ESTIMATE how far each lip reaches in from the inner wall
lip_depth = 3.5;  // ESTIMATE top edge to the underside of the lip
opening_w = inner_w - 2 * lip_in;  // clear opening between the lips

// A rib or slot down the middle of the floor. Set floor_rib_w to 0 if the
// floor is flat; the stand then has no notch.
floor_rib_w = 4;    // ESTIMATE
floor_rib_h = 1.5;  // ESTIMATE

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
