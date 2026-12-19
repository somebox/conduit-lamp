# Conduit lamp

A 1.75 m ceiling lamp made from white PVC cable trunking. Three 12 V
dual-white LED strips on an aluminium bar shine through a 3D-printed clear
diffuser, a controller running ESPHome sits in one of the printed end caps,
and the lamp hangs from three printed plates glued to the ceiling. Every
printed part is modelled in OpenSCAD, and the STL files are in
[stl/](stl).

Status: done. The lamp is built and finished (December 2026).

![The lamp on the ceiling](docs/photos/lamp-on-ceiling.jpg)

| ![The controller end cap](docs/photos/controller-end-cap.jpg) | ![The LED strips, through a gap in the diffuser](docs/photos/led-strips.jpg) |
|---|---|
| The controller end: the 12 V plug goes into the controller through a window in the end cap. | The three strips on the bar, seen through a gap in the diffuser. |

## How it goes together

![The lamp's profile as it hangs, through a stand and through a hanger](docs/profile.png)

- **Trunking**: OBO WDK 40060, 60 × 40 mm white PVC, 1750 mm long, hung
  with its back to the ceiling and its open side down.
- **Stands** clip onto the T-shaped rib down the trunking's floor, one
  every 25 to 30 cm, and carry an aluminium bar with the three LED strips
  side by side, 15 mm from the diffuser.
- **Diffuser**: segments of clear PLA, up to 200 mm long, that snap into
  the trunking's lips. Each one overlaps the next, so no light gets out at
  the joins.
- **End caps** slide over the ends. The one at the controller end holds a
  BTF-LIGHTING C02W controller, with its power input in a window in the end
  face.
- **Ceiling mounts**: three hanger plates glued to the ceiling, each
  holding two hooks that go up through the slots in the trunking's back.
  The lamp is lifted onto the hooks and slid 6 mm to lock, and a spring
  latch drops into a small slot so it can't slide back. To take it down,
  push the latch's tab up and slide the lamp back.

## Printed parts

The files in [stl/](stl) are the parts of the finished lamp, as they lie on
the print bed; GitHub shows each one in 3D. The counts are for 1750 mm of
trunking. They are made to print without supports.

| <img src="docs/parts/stand.png" width="400" alt="Stand"><br>Stand | <img src="docs/parts/diffuser-curved-200.png" width="400" alt="Diffuser segment"><br>Diffuser segment |
|:-:|:-:|
| <img src="docs/parts/cap-plain.png" width="400" alt="Plain end cap"><br>Plain end cap | <img src="docs/parts/cap-controller.png" width="400" alt="Controller end cap"><br>Controller end cap |
| <img src="docs/parts/mount-hanger.png" width="400" alt="Hanger plate"><br>Hanger plate | <img src="docs/parts/mount-hook.png" width="400" alt="Hook"><br>Hook |
| <img src="docs/parts/mount-latch.png" width="400" alt="Latch"><br>Latch | <img src="docs/parts/fit-test.png" width="400" alt="Fit test"><br>Fit test |

| Part | Files | Print |
|------|-------|-------|
| Stand | [stand.stl](stl/stand.stl), [stand-joint.stl](stl/stand-joint.stl) | Stands, 10 mm long: one every 25 to 30 cm. Joint stand, 24 mm long: one where the two bars meet. PETG or ASA. |
| Diffuser segment | [diffuser-curved-200.stl](stl/diffuser-curved-200.stl), [diffuser-curved-75.stl](stl/diffuser-curved-75.stl), [diffuser-curved-50.stl](stl/diffuser-curved-50.stl) | 8 × 200 mm, 1 × 75 mm and 1 × 50 mm. Clear PLA, standing on end (see [Printing the diffuser](#printing-the-diffuser)). |
| Plain end cap | [cap-plain.stl](stl/cap-plain.stl) | One, end face down. |
| Controller end cap | [cap-controller.stl](stl/cap-controller.stl) | One, end face down. |
| Hanger plate | [mount-hanger.stl](stl/mount-hanger.stl) | Three, flat, ceiling side down. PETG or ASA. |
| Hook | [mount-hook.stl](stl/mount-hook.stl) | Six, lying on their side. PETG or ASA. |
| Latch | [mount-latch.stl](stl/mount-latch.stl) | One, standing on its end. PETG or ASA. |
| Fit test | [fit-test.stl](stl/fit-test.stl) | Short slices of the stand and of two diffuser shapes, to try in a piece of trunking before printing the rest (see [Fit](#fit)). |

## Other parts

| Part | Notes |
|------|-------|
| Trunking | OBO WDK 40060 RW (article 6191134): 60 × 40 mm, PVC, RAL 9010, rated −5 to +60 °C. 1750 mm in this lamp. OBO's own end cap (WDK/HE 40060 RW, article 6193226) only fits the bare 60 × 40 rectangle, not over a diffuser. |
| Bar | Aluminium flat bar, 30 × 2 mm. Bars come in 1 m, so one run is 1 m + 60 cm, with the joint stand across the join. |
| LED strips | Three pieces of 12 V dual-white strip, about 160 cm each, cut from one 5 m reel. |
| Controller | BTF-LIGHTING C02W (7.5 A per channel, 180 W at 12 V), flashed with ESPHome (see [Controller](#controller)). |
| Power | 12 V supply outside the lamp, plugged into the controller. |
| Adhesive | Construction adhesive whose label lists both plastics and concrete, for the hanger plates (see [Ceiling mounts](#ceiling-mounts)). |

## Putting it together

1. Print `fit-test.stl` and try it in a cut piece of trunking (see
   [Fit](#fit)).
2. Stick the strips to the bar. Wire them in parallel from the controller
   end (V+, CW and WW to each strip), not as one 5 m chain. The feed wires
   run through the stands, under the bar or beside it.
3. Slide the stands onto the bar, one every 25 to 30 cm and the joint stand
   across the join, keeping clear of where the hangers will go. Slide the
   bar and stands into the trunking from one end, along the rib: their base
   is wider than the opening, so they can't go in from the front.
4. Snap the diffuser segments onto the lips, or slide them in from one end,
   with their socket ends towards the plain end (see [End caps](#end-caps)),
   and put the plain cap on.
5. Snap the controller into the controller cap's cradle from above, nose
   first, connect the strips, and slide the cradle into the trunking along
   the rib until the cap sits over the end.
6. Drop the hooks into the hanger plates, hook all three plates (one with
   the latch) onto the lamp and slide it to lock. Then glue the plates to
   the ceiling, using the lamp as the jig (see
   [Ceiling mounts](#ceiling-mounts)).

## Controller

The controller is a BTF-LIGHTING C02W (board `LM-C02-PCB074 V1.0`) running
ESPHome. Its config is
[esphome/c02w-dual-white.yaml](esphome/c02w-dual-white.yaml), and it shows
in Home Assistant as one colour temperature light. Copy
[esphome/secrets.example.yaml](esphome/secrets.example.yaml) to
`esphome/secrets.yaml` and fill it in before building.

- **Two chips.** The Wi-Fi module is a Tuya T1-U-HL (Beken BK7238), so
  ESPHome runs on its `bk72xx` platform with `board: t1-u`. A second chip on
  the board, `U3`, drives the MOSFETs and reads the button and the remote.
  The module only sends it commands, over the Tuya serial protocol
  (TuyaMCU) on UART1 at 115200 baud: datapoint 20 is on/off, 22 the
  brightness (10 to 1000) and 23 the colour temperature (0 warm, 1000
  cold).
- **Brightness curve.** `U3` sets the LED power in proportion to datapoint
  22, so the upper half of the slider would look nearly the same. The config
  sends 10 + 990 × brightness^2.8 instead, and converts values that come
  back from `U3` the other way.
- **Fades.** `U3` fades by itself, so a transition is sent once, as its end
  values, not as a command for every step.
- **Colour temperature.** 2700 K to 6500 K is an assumption about the
  strip. If the slider works the wrong way round, swap `ct_warm` and
  `ct_cold` at the top of the config.
- **After a power cut the light comes back off.**
- **Not checked yet:** the button and the remote, the brightness curve by
  eye, and the strip's real colour temperatures.

To flash it the first time (later updates go over Wi-Fi with
`esphome run esphome/c02w-dual-white.yaml --device <address>`):

1. Open the case and keep the 12 V supply disconnected. The four `J1` pads
   are next to the module, pad 1 is the square one: 1 RX1, 2 TX1, 3 3V3,
   4 GND.
2. Wire a USB-UART adapter: its TX to pad 1, RX to pad 2, GND to pad 4.
   Feed pad 3 from something stronger than the adapter's own 3.3 V pin,
   such as the 3V3 pin of a spare ESP32 board with the grounds joined. On
   an adapter's 3.3 V pin, a read of the same module stopped after 4 KiB.
3. Install `ltchiptool` (`uv tool install ltchiptool`). The chip enters
   download mode when it restarts while the tool is calling it. Its reset
   pin is not on `J1`, so pull the 3.3 V wire off and put it back while the
   tool waits. It then stays in download mode until the next power cycle.
4. Back up the stock firmware (2 MiB, about 200 s), then build and write
   ESPHome:

   ```bash
   ltchiptool flash read bk7238 c02w-stock.bin -d /dev/cu.usbserial-XXXX -t 240
   esphome compile esphome/c02w-dual-white.yaml
   ltchiptool flash write esphome/.esphome/build/c02w-dual-white/.pioenvs/c02w-dual-white/firmware.uf2 -d /dev/cu.usbserial-XXXX -t 240
   ```

   Only the app area is written; Tuya's bootloader stays. Keep the backup to
   yourself: it holds the device's keys and calibration. Writing it back has
   not been tried.
5. Take the adapter's TX wire off pad 1 afterwards. While it is on, `U3`
   can't reach the module, and ESPHome's log repeats
   `Initialization failed at init_state 0`.

If the module doesn't answer at all, check the wiring first: with the stock
firmware it sends `U3` a heartbeat about every 1.2 s, which shows on the
adapter's RX. On this controller the cause was a wrong ground wire.

## Making the files

Needs an OpenSCAD release with the Manifold backend (tested with
2026.10.11).

```bash
make                         # parts, fit checks, stl/ and the pictures in docs/
make parts                   # stands, test segments, end caps, mounts, fit test, into build/
make check                   # fit checks only
make stl                     # the finished lamp's parts, into stl/
make docs                    # docs/profile.png and the part pictures in docs/parts/
make segments SEG_LEN=200    # full-length diffuser segments of each type, into build/
```

`stl/` and `docs/` are committed; run `make` and commit them again when the
design changes. `build/` is not committed:

| File | What it is |
|------|------------|
| `build/stand.stl` | Stand, 10 mm long. |
| `build/stand-joint.stl` | Stand, 24 mm long, for where two bars meet. |
| `build/cap-plain.stl`, `build/cap-controller.stl` | End caps (see [End caps](#end-caps)). |
| `build/mount-hanger.stl`, `build/mount-hook.stl`, `build/mount-latch.stl` | Ceiling mounts: print three hanger plates, six hooks and one latch (see [Ceiling mounts](#ceiling-mounts)). |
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

The rest of this README is the design notes: how each part fits the
trunking, and the settings to change if it doesn't.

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
trunking the stands go in from one end: slide them onto the bar every 25
to 30 cm, then slide the bar and stands into the trunking from one end,
along the rib.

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
  expect less than film does. The finished lamp uses the curved type.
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
curved diffuser on it, 10 mm deep with 0.3 mm to spare (`cap_fit`), like
OBO's own cap. A clip on the inside slides along the floor rib, with the
same slot as the stand, and holds it on. Print them with the end face
down, without supports: on the controller cap, the clip at the far end
of the cradle grows out of the tray on a 45° ramp that keeps the slot
open, and the stops behind the controller are 1.5 mm ledges.

- `plain`: the diffuser runs to the trunking's end and the cup follows
  its dome.
- `controller`: for the other end, where the last 15 cm have no LEDs. The
  diffuser stops 25 mm short of the trunking's end (`cover_len`) and the
  cap covers those 25 mm: it reaches 10 mm over the diffuser, and from
  just past the last segment's tongue its top slopes down to a flat end
  face. A cradle on two rib clips holds the BTF-LIGHTING C02W lying flat,
  with its input end (the DC jack and the V+/V- terminal) in a window in
  the end face, level with the outside. A 1 mm frame around the window
  stops it when the plug is pulled, and stops at the back of the rails
  when it is pushed in; the mounting ear on the input end goes through a
  notch at the bottom of the window. Snap the controller in from above,
  nose first, then slide the cradle into the trunking along the rib until
  the cap sits over the end.

Lay the diffuser segments with their socket ends towards the plain cap,
so the tongues point at the controller cap: the plain cap has no room for
a tongue, and the controller cap has 3 mm to spare past one
(`tongue_room`). The diffuser is 25 mm shorter than the trunking: in the
first lamp, 1750 mm of trunking takes 8 × 200 + 75 + 50 mm of segments
(`make build/segment-curved-75.stl SEG_LEN=75` for the 75).

The C02W is 35.6 × 16.5 mm across (datasheet) and 67 mm long, 74 mm
over its mounting ears (measured). The model splits those 7 mm evenly
between the two ends, and the input end's ear width, thickness and offset
are scaled from the datasheet drawing (`ear_len`, `ear_w`, `ear_t`,
`ear_x` at the top of `end_cap.scad`); check them against the controller
if the ear doesn't line up with its notch. `make check` checks both caps
against the trunking and a diffuser segment's end, joint included, and
the controller against all three.

## Ceiling mounts

The lamp hangs from the ceiling on three hanger plates, by the slots in
the trunking's back. The slots come in groups along the trunking: in each
group, a small and a big slot in each of two rows, one each side of the
rib, with 14 mm of floor between them. The groups are 163 to 164 mm apart.

Each plate holds two C-shaped hooks, one for each big slot of a group. A
hook's foot is the whole slot, 0.3 mm smaller all round, with its tip
chamfered to find the slot. Lift the lamp onto the hooks, then slide it
6 mm the way the arrow on the plates points, until the ends of the slots
stop against the hooks' stems. The feet, 4 mm thick, are then 5.7 mm under
the floor beyond the slots. The plates are 10 mm thick, so the trunking's
back hangs 10.4 mm below the ceiling (`plate_t` plus `hang_gap`), which
leaves room for the end caps' walls and for the latch to move.

The hooks are separate parts so that they can print lying on their side:
every layer then runs through the whole C, and the foot can't split off
along a layer line, the way the first, one-piece hook snapped. The
plate's holes are the shape of the slots too, so a hook drops straight in
from the ceiling side, foot first. Its flange then lies in a pocket in the
plate's ceiling side, flush with it, and rests on the plate at both ends
of the hole; the pocket holds it in place. The ceiling (the adhesive, or
the screws) holds the flanges in. A hook only drops in the right way
round.

One plate also takes the latch: a spring arm along the plate's -y edge,
over the small slots. Its root sits on the ceiling, and a foot from it lies
in a pocket under the plate, which holds it against the ceiling. While the
lamp slides, the floor holds the arm's nub up; at the end, the nub drops
into the small slot, and the lamp can slide back no more than 0.6 mm. The
nub fills the slot: 3.8 x 6.6 mm with round ends like the slot's, 0.3 mm
clear of its sides and 0.6 mm of its ends, and it reaches 2.2 mm up from
the plate, through the gap and the whole floor. The lamp pushes on its
round end over the full depth of the floor. (The first latch's nub, a
3.4 x 4 x 1.2 mm block, was too small and fragile.)

The arm is 10 mm wide and 2.5 mm thick, level with the plate's lamp side,
so it has 7.5 mm of room under the ceiling. It bends between the root and
the trunking's side. Beyond that is the tab: a 4 mm thick block beside the
trunking, reaching 9 mm past its side, with its top level with the plate's
lamp side, so it has the full 10 mm under the ceiling. To take the lamp
down, push the tab up towards the ceiling, slide the lamp back and lower
it. To lift the nub clear of the trunking's back, the tab's end rises
about 6.5 mm and the arm's end, at the trunking's side, about 5.1 mm. That
leaves about 2.4 mm to spare over the arm and 3.5 mm over the tab, for an
uneven ceiling or a bead of adhesive; the model won't build with less than
2 mm (`tab_spare`). Lifting the lamp on, its back pushes the nub up and
the arm's end rises about 4.6 mm. The arm bends to about 1 % strain, either
way and when the tab is pushed all the way up, which PETG takes; the model
won't build past 1.5 %. It is stiffer than the first latch's, so if the
nub is hard to push up, push the tab up while lifting the lamp on.
The lamp slides as one piece, so one latch holds it. All three plates
have the pocket, so the latch can go on any of them; `hand = -1` puts its
tab on the other side.

The plates are 58 x 47 mm, 1 mm inside the trunking's sides, so the lamp
hides them. They are made to be glued to the ceiling with construction
adhesive; the two countersunk holes for 4 mm screws stay as an option.

- Print them in PETG or ASA, not PLA. On the ceiling the lamp's back is its
  top, where the heat from the LEDs collects, and PLA creeps under a steady
  load once it is warm. Print the plates flat, ceiling side down: the
  pockets' roofs and the grooves are short bridges. Print the hooks lying
  on their side, as exported: only the round ends of the stem and foot lean
  out over the first millimetre, like a rod printed lying down. The latch
  prints standing on its end, 20 mm tall; in that way up every layer runs
  through the arm and the nub, and only the nub's round lower end leans
  out, the same way.
- Gluing: use a construction adhesive whose label lists both plastics and
  concrete (MS polymer and polyurethane types usually do). The ceiling side
  has grooves across it, 0.8 mm deep, for the adhesive to key into and for
  the excess to squeeze out at the sides. Sand that side lightly and wipe
  it clean first; a print's bed side is too smooth to bond well. Adhesive
  over the hooks' flanges is fine: it glues them to the ceiling too. Keep
  it about 5 mm away from the screw holes and the -y edge, so none comes
  through to the lamp's side or reaches the latch's arm. Glue the latch's
  root to the ceiling too, keeping the adhesive off the arm: the plate
  traps its foot, but the stiffer arm pulls harder on the root each time
  it bends.
- Lining up: the hooks fill the slots, with 0.3 mm to spare all round, so
  the plates have to match the lamp's slots closely. Use the lamp itself as
  the jig: drop the hooks into the plates, hook all three hangers (one with
  the latch) onto the lamp and slide it to lock, put adhesive on the
  plates, press the lamp up into place and prop it until the adhesive has
  set. Otherwise mark the lamp's centre line on the ceiling: the notch in
  each plate's +y edge goes on it, and the notches in its sides are where
  the big slots' -y ends will be once the lamp is locked.
- The big slots measured 13.6 x 6.5 mm once and 14 x 7 mm another time,
  the small ones 7.8 x 4.4 and 8 x 4.6 mm. The hooks and the nub are sized
  for the smaller readings (`cad/params.scad`). If the larger ones are
  right, the hooks have 0.5 mm more play on their outer side, and the nub
  0.1 mm more each side and at each end. The test print found the nub in
  the middle of the small slot.
- Across the trunking, the floor between the two rows' big slots measured
  13 mm (`slot_span`), so the rows' middles are 19.5 mm apart. The model
  places the hooks from the slots' inner edges, which that measurement
  fixes whichever slot width is right. The floor's thickness (`floor_t`)
  is still an estimate: measure it before printing all the parts. A hook's
  foot sits 2 mm above the plate's face (`floor_t` plus `hang_gap` plus
  0.1 mm), so a floor thicker than that doesn't fit.
- Keep the stands off the mounts: the hooks' feet reach 4 mm into the
  trunking. A hanger covers the lamp from the small slots to 20 mm past the
  big ones, and must stay clear of the end caps (the last 13 mm at the
  plain end, 35 mm at the controller end).
- `make check` checks a hanger (plate and hooks) and the latch against the
  trunking with its slots and against each other, as the lamp hangs
  locked. It also checks the hanger against the trunking's back as the
  lamp is lifted onto the hooks, 6 mm short of locked, and the hooks
  against the plate as they drop into it.

## Not recorded

The lamp was finished without these results in the repo:

- Heat: measure the lamp's power at full brightness, at the warm end, the
  cold end and in the middle of the colour range (an Athom power-monitoring
  plug works), and check temperatures after an hour at full power before
  closing it up. With the bar raised, the warm bar is closer to the PLA
  diffuser. The trunking is rated to 60 °C, and PLA softens at about 55 to
  60 °C. Hung on the ceiling, the trunking's back is the top of the lamp.
- For the ceiling mounts: the thickness of the trunking's back (`floor_t`).

## Licence

MIT: see [LICENSE](LICENSE).
