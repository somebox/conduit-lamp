# Conduit lamp

A long lamp made from white PVC cable trunking, with three 12 V dual-white
LED strips on an aluminium bar, a 3D-printed diffuser and an ESPHome
controller.

Status: design. The second fit test, with the trunking's lip and floor-rib
shapes traced from a photo (see [Fit](#fit)), fits well, except that the
diffuser legs were too tight to snap in and had to slide in from the end.
The legs were then made thinner, with a smaller ridge and a taper on the
outer face; that change is not yet printed.

![Cross-section: trunking, stand with the bar raised, curved diffuser](docs/cross-section.png)

## Parts

| Part | Notes |
|------|-------|
| Trunking | OBO WDK 40060 RW (article 6191134): 60 × 40 mm, PVC, RAL 9010, rated −5 to +60 °C. Length not decided: the strips plus about 1 cm per end cap, plus about 10 cm if the controller goes inside. |
| End cap | OBO WDK/HE 40060 RW (article 6193226), or printed. The OBO cap only fits the 60 × 40 rectangle, so a diffuser that rises above the trunking needs printed caps. |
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
| `build/test-<type>.stl` | 50 mm diffuser segment of each type, for tests. |
| `build/segment-<type>-<len>.stl` | Full-length diffuser segment. |
| `build/fit-test.stl` | Short slices of the stand and of both diffuser shapes, for checking the fit (see [Fit](#fit)). |

All dimensions shared between parts are in [cad/params.scad](cad/params.scad),
and the trunking's cross-section is in [cad/trunking.scad](cad/trunking.scad).
Settings for one part are at the top of its file and can be changed on the
command line:

```bash
openscad -o build/stand-gap10.stl -D led_gap=10 cad/stand.scad
openscad -o build/test-bumps-3.stl -D 'type="bumps"' -D bump_p=3 cad/diffuser.scad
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
0.3 mm. `floor_t`, `strip_t`, `led_h` and `strip_edge_free` are still
estimates.

- Each lip is a groove that opens upwards between an inner and an outer
  prong. It is narrowest near the top, 3.3 mm (measured), between a bulge
  on the inner prong and the outer prong leaning in, and widens below. The
  opening between the inner prongs is about 39 mm.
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
| Diffuser too stiff to snap in | `catch` in `diffuser.scad` (0.15) down, or `taper` (0.4) up |
| Diffuser not holding | `catch` up: how far the ridge reaches past the neck |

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
it past, helped by a taper on the leg's outer face. Each segment overlaps the next so no
light escapes at the joins:

| Type | `type=` | Printed | Join |
|------|---------|---------|------|
| Flat, textured | `textured` | Flat, outer face on a textured bed | 45° scarf |
| Flat, lens bumps | `bumps` | Flat; bumps on the inner face, towards the LEDs | 45° scarf |
| Curved | `curved` | Standing on its end, so the curve comes out smooth | Stepped lap |

- The scarf cuts the end of a flat segment at 45° through its thickness,
  so there is no straight path for light through the join. Both ends print
  without support.
- On the curved segment, a tongue made of the inner half of the shell runs
  5 mm past the end and slides under the start of the next segment.
- The bump pattern repeats exactly at the segment length, so it runs on
  across the joins. The bumps' row spacing is adjusted slightly for this.
- Neighbouring segments leave a 0.1 mm gap at their end faces
  (`joint_gap`) and 0.15 mm around the tongue (`lap_fit`).

`seg_len` is the length each segment adds to the lamp. The tests are 60
mm; for the lamp, pick the longest that fits the printer, for example 200
mm (a curved segment is then 205 mm tall with its tongue). The ends of the
first and last segments sit under the end caps. A flat diffuser sits 2 mm
above the trunking's top edge; check that the OBO cap still fits over it.

A code is engraved on the inner face over the left inner prong, which
shades it, mirrored so it reads from inside: TX textured, BU bumps (with the pitch), CV curved (with
the height).

To test: print two test segments of a type, slide them into a short cut
piece of trunking, and light them from a strip offcut on a scrap of bar at
the stand height.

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
