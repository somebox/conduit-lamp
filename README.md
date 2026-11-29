# Conduit lamp

A long lamp made from white PVC cable trunking, with three 12 V dual-white
LED strips on an aluminium bar, a 3D-printed diffuser and an ESPHome
controller.

Status: design. The stand and the diffuser test pieces are modelled but not
yet printed, and some trunking dimensions are still estimates (see
[Measure first](#measure-first)).

![Cross-section: trunking, stand, bar with three strips, domed diffuser](docs/cross-section.png)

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
| Diffuser | Printed in clear PLA; pattern to be chosen with the test pieces ([cad/diffuser-tests.scad](cad/diffuser-tests.scad)). |

Wire the three strips in parallel from the controller end (V+, CW and WW
to each strip), not as one 5 m chain. The feed wires run on the stands
beside the bar.

## Build

Needs an OpenSCAD release with the Manifold backend (tested with
2026.10.11).

```bash
make          # all parts into build/, and docs/cross-section.png
make parts    # only the STL files
```

| File | What it is |
|------|------------|
| `build/stand.stl` | Stand, 10 mm long. |
| `build/stand-joint.stl` | Stand, 24 mm long, for where two bars meet. |
| `build/diffuser-*.stl` | Diffuser test pieces, one per pattern. |

All dimensions shared between parts are in [cad/params.scad](cad/params.scad).
Settings for one part are at the top of its file, and can be changed on
the command line:

```bash
openscad -o build/bumps-3.stl -D 'test="bumps"' -D bump_p=3 cad/diffuser-tests.scad
```

## Measure first

These values in `cad/params.scad` are marked ESTIMATE. Measure them on a cut
piece of trunking before printing anything that has to fit:

- `wall_t`, `floor_t`: wall and floor thickness.
- `lip_in`, `lip_depth`: how far the lid lips reach in, and how far below
  the top edge their underside is. The diffuser clips depend on these.
- `floor_rib_w`, `floor_rib_h`: the rib down the middle of the floor (0 if
  there is none).
- `strip_t`: strip thickness including its tape.
- `strip_edge_free`: the edge of each outer strip with no LEDs or
  resistors on it. The stand's hooks rest there.

A flatbed scan of the cut end at 600 dpi, next to a ruler, gives the shape
of the lips; check the numbers with calipers.

## Stand

The stand presses between the side walls, with a crush rib on each side to
take up the tolerance, and has a notch for the floor rib. The bar slides
through it, held by two hooks over the outer edges of the outer strips. The
bar sits 3.5 mm above the floor, which leaves about 31 mm from the LEDs to
the top edge of the trunking.

Intended assembly, not yet tried: slide the stands onto the bar every 25 to
30 cm, then put the bar and stands into the trunking from the open side,
tilted, with one edge under a lip first, and press the other side down.
Print one stand first and check that it passes the lips this way and holds.

## Diffuser test pieces

Each test piece is as wide as the trunking and rests on its top edges. The
clip test is 20 mm long, the others 50 mm. Lay it on a short cut piece of trunking over a lit offcut of
strip on a scrap of bar, so the distance matches the lamp. The code engraved
under the left edge says which piece it is.

| Code | `test=` | What it tests | Printed |
|------|---------|---------------|---------|
| FL | `flat` | Plain plate; try it on a smooth and a textured bed | flat |
| RX | `ribs_across` | Ridges across the lamp: blend each strip's LEDs into a line | flat |
| RL | `ribs_along` | Ridges along the lamp: blend the three strips into one band | upright |
| BU | `bumps` | Bumps on a hexagonal grid: blend in both directions | flat |
| DO | `dome` | Shell rising 10 mm above the trunking (`dome_solid=true` for a solid lens) | upright |
| CL | `clip` | Legs that snap under the lid lips; needs the lip measured | upright |

"Upright" pieces stand on their end, so their cross-section is printed in
one layer and comes out smooth. The dome test piece has no clips; it only
rests on the trunking.

## Still open

- Heat: measure the lamp's power at full brightness, at the warm end, the
  cold end and in the middle of the colour range (an Athom power-monitoring
  plug works), and check temperatures after an hour at full power before
  closing it up. The trunking is rated to 60 °C, and PLA softens at about
  55 to 60 °C.
- Whether the lamp stands on the floor or mounts on a wall or ceiling.
- The spacing of the holes in the trunking floor, if the stands should peg
  into them.
