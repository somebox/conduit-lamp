# Conduit lamp

A long lamp made from white PVC cable trunking, with three 12 V dual-white
LED strips on an aluminium bar, a 3D-printed diffuser and an ESPHome
controller.

Status: design. The stand fits, with the trunking's lip and floor-rib
shapes traced from a photo (see [Fit](#fit)). The diffuser legs have been
too tight to snap in (second fit test), then too loose to hold (50 mm test
segments). Set halfway between, with a slightly bigger ridge and the
diffuser 0.4 mm narrower because the trunking's walls lean in a little at
the top, the flat segments came out too tight and the curved one too loose.
With its own taper on the legs and the legs 0.1 mm wider than the lips on
each side, so the walls press back on them, the curved and the new prisms
type both fit. Since then, not yet printed: the legs 1 mm further apart
(`spread` 0.6 mm each side), the plate and shell 1.2 mm thick instead of 2
for more light, the ridge on each leg reaching 0.1 mm further under the
bulge, and the prisms type with smaller ridges on its inner face and a flat
front.

![Cross-section: trunking, stand with the bar raised, curved diffuser](docs/cross-section.png)

## Parts

| Part | Notes |
|------|-------|
| Trunking | OBO WDK 40060 RW (article 6191134): 60 × 40 mm, PVC, RAL 9010, rated −5 to +60 °C. Length not decided: the strips plus about 1 cm per end cap, plus about 10 cm if the controller goes inside. |
| End caps | Printed ([cad/end_cap.scad](cad/end_cap.scad)): a plain one for the end with the curved diffuser, and one that holds the controller at the other end (see [End caps](#end-caps)). OBO's own cap (WDK/HE 40060 RW, article 6193226) only fits the bare 60 × 40 rectangle. |
| Bar | Aluminium flat bar, 30 × 2 mm. Bars come in 1 m, so one run is 1 m + 60 cm, with a long stand across the joint. |
| LED strips | Three pieces of 12 V dual-white strip, about 160 cm each, cut from one 5 m reel. |
| Controller | BTF-LIGHTING C02W (7.5 A per channel, 180 W at 12 V), flashed with ESPHome. Its config is `c02w-dual-white.yaml` in the Home Assistant ESPHome builder. |
| Power | 12 V supply outside the lamp, sized from the measured power. |
| Stands | Printed, PETG or ASA ([cad/stand.scad](cad/stand.scad)). |
| Diffuser | Printed segments in clear PLA that slide in from one end ([cad/diffuser.scad](cad/diffuser.scad)). |

Wire the three strips in parallel from the controller end (V+, CW and WW
to each strip), not as one 5 m chain. The feed wires run through the stands,
under the bar or beside it.

## Build

Needs an OpenSCAD release with the Manifold backend (tested with
2026.10.11).

```bash
make                         # parts, fit checks and docs/cross-section.png
make parts                   # stands, diffuser test segments, fit test
make check                   # fit checks only
make segments SEG_LEN=200    # full-length diffuser segments
```

| File | What it is |
|------|------------|
| `build/stand.stl` | Stand, 10 mm long. |
| `build/stand-joint.stl` | Stand, 24 mm long, for where two bars meet. |
| `build/cap-plain.stl`, `build/cap-controller.stl` | End caps (see [End caps](#end-caps)). |
| `build/test-<type>.stl` | 50 mm diffuser segment of each type, for tests. |
| `build/segment-<type>-<len>.stl` | Full-length diffuser segment. |
| `build/fit-test.stl` | Short slices of the stand and of both diffuser shapes, for checking the fit (see [Fit](#fit)). |

All dimensions shared between parts are in [cad/params.scad](cad/params.scad),
and the trunking's cross-section is in [cad/trunking.scad](cad/trunking.scad).
Settings for one part are at the top of its file and can be changed on the
command line:

```bash
openscad -o build/stand-gap10.stl -D led_gap=10 cad/stand.scad
openscad -o build/test-prisms-2.stl -D 'type="prisms"' -D prism_p=2 cad/diffuser.scad
```

`make check` runs [cad/check.scad](cad/check.scad) through
[scripts/check-fit.sh](scripts/check-fit.sh). For each diffuser type it
checks that two neighbouring segments don't overlap, that the legs clear
the trunking's lips, and that the stand and bar clear the diffuser and the
floor. It checks the model, so it is only as right as the measurements.

## Fit

The trunking's shape is in [cad/params.scad](cad/params.scad). The outside
(60 × 40 mm) is measured. The wall thickness, the lips and the T-shaped rib
on the floor were traced from a photo of the cut end, straightened to that
outline, and are marked PHOTO: expect them to be off by up to about
0.3 mm. `floor_t`, `strip_t`, `led_h`, `strip_edge_free` and `lip_lean`
are still estimates.

- Each lip is a groove that opens upwards between an inner and an outer
  prong. It is narrowest near the top, 3.3 mm (measured), between a bulge
  on the inner prong and the outer prong leaning in, and widens below. The
  opening between the inner prongs is about 39 mm.
- The side walls lean in a little towards the top, so the lips sit closer
  together than the 60 mm at the floor: `lip_lean` (0.2 mm each side). The
  diffuser's legs sit `spread` (0.6 mm) further out than the lips on each
  side, so the walls bend out a little and press back on them. At 0.1 mm
  both the curved and the prisms type fit.
- The rib down the middle of the floor is a T: a stem about 1.5 mm wide and
  a head about 4.7 mm wide, 5.2 mm tall in all.

Print `build/fit-test.stl` ([cad/fit-test.scad](cad/fit-test.scad)) before
anything long: 5 mm of the stand and 10 mm of the curved and the flat
diffuser, on one plate, each printed the same way up as the real part. In a
cut piece of trunking:

- Press the stand slice down onto the rib. The slot's walls should spring
  apart and two small bumps click in under the rib's head. It should then
  sit flat, not lift or rock, and slide along the rib.
- Slide the bar through the stand with a strip offcut on it. It should be
  snug, with the hooks on the strip's edge, clear of the LEDs.
- Press each diffuser slice down onto the lips. The legs go into the
  grooves and the ridges on their tips snap in under the inner prongs'
  bulges. It should then not pull out, and should slide along.

After that, print the full stand (`build/stand.stl`) and 50 mm test
segments (`build/test-<type>.stl`); two segments of a type check the join.

The settings to adjust, at the top of each file:

| Too loose or too tight | Setting |
|------------------------|---------|
| Stand on the rib | `rib_fit` in `stand.scad` (0.3), and `rib_bump` (0.2): how far the bumps reach under the head |
| Stand between the walls | `side_gap` and `crush` in `stand.scad` |
| Bar in the stand | `bar_fit` in `stand.scad` (0.1) |
| Diffuser too stiff to snap in | `taper_flat` (0.3) or `taper_curved` (0.1) in `diffuser.scad` up, or `catch` (0.33, both types) down |
| Diffuser not holding | `taper_flat` or `taper_curved` down. `catch`, how far the ridge reaches in past the bulge, already fills the hollow under it in the traced shape, to within `leg_fit` (0.02) |
| Diffuser too wide or narrow for the lips | `spread` in `diffuser.scad` (0.6; 0.1 fitted): how far each leg sits outside its lip |
| Lips measured in a different place | `lip_lean` in `params.scad` (0.2): how far each lip sits in, without a diffuser |

If a whole shape is off, measure it and correct its points in
`cad/params.scad`. Print the slice again; `-D 'part="stand"'`, `"curved"`
or `"flat"` prints one.

## Stand

A slot under the base snaps onto the T-shaped rib on the floor and holds
the stand down: its walls are fingers, freed by slits, that spring apart
over the rib's head until two small bumps click in under it. The base reaches across to the side walls, with a small crush
rib on each side, so it cannot rock. Two columns carry a bridge that the bar
rests on, and hooks over the outer edges of the outer strips hold it down.
The bar slides through. Wires can run through the window under the bridge
or beside the columns.

The bar height comes from `led_gap` in `cad/params.scad`: the distance from
the top of the LEDs to the diffuser's inner face. It is 15 mm by default.
A smaller gap is brighter and blends the three strips more, but shows the
single LEDs more. Printing stands for 10, 15 and 20 mm and trying each with
the diffuser test segments is the quickest way to choose.

The base is wider than the opening between the lips, so in the long
trunking the stands go in from one end. Intended assembly, not yet tried: slide the stands
onto the bar every 25 to 30 cm, then slide the bar and stands into the
trunking from one end, along the rib.

## Diffuser

The diffuser is made of segments that snap onto the lips like the lid, or
slide in from one end. A leg along each edge goes into the groove in the
lip, against its outer side, and a ridge on the inner edge of the leg's tip
snaps in under the inner prong's bulge; the outer prong springs out to let
it past, helped by a taper on the leg's outer face. The curved type has
less taper than the flat ones, as its shell gives more than a flat plate.
The legs sit a little wider apart than the lips, so the walls press back on
them. Each segment overlaps the next so no light escapes at the joins:

| Type | `type=` | Printed | Join |
|------|---------|---------|------|
| Flat, textured | `textured` | Flat, outer face on a textured bed | 45° scarf |
| Flat, prisms | `prisms` | Standing on its end, so the ridges come out sharp | Stepped lap |
| Curved | `curved` | Standing on its end, so the curve comes out smooth | Stepped lap |

- The scarf cuts the end of a flat segment at 45° through its thickness,
  so there is no straight path for light through the join. Both ends print
  without support.
- On the prisms and curved segments, a tongue made of the inner part of
  the plate or shell (with the ridges, if they are inside) runs 5 mm past
  the end and slides under the start of the next segment. The tongue and
  the plate left over its slot are the same thickness.
- The textured type spreads the light. The prisms type has 90° ridges along
  the lamp, on its inner face by default (`prism_face`, 2 mm apart with
  `prism_p`, over the lit opening) so the front is flat. There they bend
  the light on its way in: light coming straight up leaves at about ±24°
  across the lamp, which blurs the LED rows. On the outer face (the first
  prisms test, 3 mm apart) they reflect light that arrives steeply back
  into the trunking, where the white walls send it round again, as the
  prism film in an LCD backlight does. Printed ridges have rounded tips, so
  expect less than film does. Which gives the better light is not yet
  tested.
- Neighbouring segments leave a 0.1 mm gap at their end faces
  (`joint_gap`) and 0.15 mm around the tongue (`lap_fit`).

`seg_len` is the length each segment adds to the lamp. The tests are 50
mm; for the lamp, pick the longest that fits the printer, for example 200
mm (a prisms or curved segment is then 205 mm tall with its tongue). The
ends of the first and last segments sit under the end caps. A flat
diffuser rises 1.2 mm above the trunking's top edge (2.7 mm with prisms on
the outer face); check that the OBO cap still fits over it.

A code is engraved on the inner face over the left inner prong, which
shades it, mirrored so it reads from inside: TX textured, PR prisms (with
the pitch), CV curved (with the height).

To test: print two test segments of a type, slide them into a short cut
piece of trunking, and light them from a strip offcut on a scrap of bar at
the stand height.

### Printing the diffuser

Printed in PrusaSlicer on a Prusa CORE One with a 0.4 mm high-flow nozzle,
in Purefil Transparent PLA. The presets are "0.25mm transparent pla -
classic walls" and "foz Purefil Transparent PLA @COREONE HF0.4".

- Walls: classic perimeter generator, with external and inner perimeters
  0.6 mm wide, so the 1.2 mm plate or shell is two lines, one per face.
  Arachne prints about the same lines but changes their width slightly
  every few points, which splits them into many short moves and stops arc
  fitting: a 200 mm curved segment came to 2.5 MB of binary G-code with
  Arachne and 0.29 MB with classic walls, at the same print time.
- 0.25 mm layers, arc fitting on, no infill.
- First layers: Purefil Transparent PLA needs the first layer at 220 °C and
  20% speed, then back up to full speed over the next three layers. The
  filament preset sets the temperature and starts at 20% (`M220 S20`); its
  notes carry the word SLOW_FIRST_LAYERS, and the printer preset's After
  layer change G-code then sets 50, 75 and 100% on layers 2, 3 and 4. The
  first-layer speeds in the print settings don't do this: they leave
  first-layer infill at its own speed (100 mm/s).

## End caps

Each end cap is a cup that slides over the end of the trunking and the
cover on it, 10 mm deep with 0.3 mm to spare (`cap_fit`), like OBO's own
cap. A clip on the inside slides along the floor rib, with the same slot
as the stand, and holds it on. Print them with the end face down.

- `plain`: for the end with the curved diffuser; the cup follows its dome.
- `controller`: for the other end, where the last 15 cm have no LEDs and
  a flat cover. A cradle on two rib clips holds the BTF-LIGHTING C02W
  lying flat, with its input end (the DC jack and the V+/V- terminal) in a
  window in the cap, level with the outside. A 1 mm frame around the
  window stops it when the plug is pulled, and stops at the back of the
  rails when it is pushed in; the mounting ear on the input end goes
  through a notch at the bottom of the window. Snap the controller in
  from above, nose first, then slide the cradle into the trunking along
  the rib until the cap sits over the end.

The C02W is 35.6 × 16.5 mm across (datasheet) and 67 mm long, 74 mm
over its mounting ears (measured). The model splits those 7 mm evenly
between the two ends, and the input end's ear width, thickness and offset
are scaled from the datasheet drawing (`ear_len`, `ear_w`, `ear_t`,
`ear_x` at the top of `end_cap.scad`); check them against the controller
if the ear doesn't line up with its notch. `make check` checks both caps
against the trunking and cover, and the controller against the cap.

## Still open

- Heat: measure the lamp's power at full brightness, at the warm end, the
  cold end and in the middle of the colour range (an Athom power-monitoring
  plug works), and check temperatures after an hour at full power before
  closing it up. With the bar raised, the warm bar is closer to the PLA
  diffuser. The trunking is rated to 60 °C, and PLA softens at about 55 to
  60 °C.
- Whether the lamp stands on the floor or mounts on a wall or ceiling.
- The spacing of the holes in the trunking floor, if the stands should peg
  into them.
