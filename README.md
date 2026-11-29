# Conduit lamp

A long lamp made from white PVC cable trunking, with three 12 V dual-white
LED strips on an aluminium bar, a 3D-printed diffuser and an ESPHome
controller.

Status: design. The stand and the diffuser segments are modelled but not
yet printed, and some trunking dimensions are still estimates (see
[Measure first](#measure-first)).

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
make parts                   # stands and 60 mm diffuser test segments
make check                   # fit checks only
make segments SEG_LEN=200    # full-length diffuser segments
```

| File | What it is |
|------|------------|
| `build/stand.stl` | Stand, 10 mm long. |
| `build/stand-joint.stl` | Stand, 24 mm long, for where two bars meet. |
| `build/test-<type>.stl` | 60 mm diffuser segment of each type, for tests. |
| `build/segment-<type>-<len>.stl` | Full-length diffuser segment. |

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
checks that two neighbouring segments don't overlap, that the rails clear
the trunking's lips, and that the stand and bar clear the diffuser and the
floor. It checks the model, so it is only as right as the measurements.

## Measure first

These values are estimates. Measure them on a cut piece of trunking before
printing anything that has to fit:

- In `cad/params.scad`: `wall_t` and `floor_t` (wall and floor thickness);
  `floor_rib_w` and `floor_rib_h` (the rib down the middle of the floor, 0
  if there is none); `strip_t` (strip thickness including its tape); `led_h`;
  `strip_edge_free` (the edge of each outer strip with no LEDs or resistors
  on it, where the stand's hooks rest).
- In `cad/trunking.scad`: the shape of the lid lips. `lip_profile()` draws
  each lip as a block `lip_in` wide and `lip_depth` deep; replace it with
  the measured shape. The diffuser rails are cut from this shape, so they
  follow it.

A flatbed scan of the cut end at 600 dpi, next to a ruler, gives the shape
of the lips; check the numbers with calipers.

## Stand

The base presses between the side walls, with a crush rib on each side to
take up the tolerance, and has a notch for the floor rib. Two columns carry
a bridge that the bar rests on, and hooks over the outer edges of the outer
strips hold it down. The bar slides through. Wires can run through the
window under the bridge or beside the columns.

The bar height comes from `led_gap` in `cad/params.scad`: the distance from
the top of the LEDs to the diffuser's inner face. It is 15 mm by default.
A smaller gap is brighter and blends the three strips more, but shows the
single LEDs more. Printing stands for 10, 15 and 20 mm and trying each with
the diffuser test segments is the quickest way to choose.

Intended assembly, not yet tried: slide the stands onto the bar every 25 to
30 cm, then put the bar and stands into the trunking from the open side,
tilted, with one edge under a lip first, and press the other side down.
Print one stand first and check that it passes the lips this way and holds.

## Diffuser

The diffuser is made of segments that slide into the trunking from one
end. A rail under each edge reaches down inside the lid lip and hooks under
it. Each segment overlaps the next so no light escapes at the joins:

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

A code is engraved on the inner face over the left lip, mirrored so it
reads from inside: TX textured, BU bumps (with the pitch), CV curved (with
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
