# Conduit lamp: notes for agents

A lamp built from OBO WDK 40060 cable trunking. The models are OpenSCAD;
see README.md for the parts and the design.

## Layout

- `cad/params.scad`: dimensions shared by all parts. Each value is marked
  MEASURED, PHOTO or ESTIMATE; keep those marks current when a value
  changes.
- `cad/trunking.scad`: the trunking's cross-section, drawn from the lip and
  rib points in `params.scad` (traced from a photo). The diffuser legs and
  the stand's T-slot are cut from these shapes.
- `cad/stand.scad`, `cad/diffuser.scad`, `cad/end_cap.scad`,
  `cad/ceiling_mount.scad`: printable parts. Settings for one part sit at
  the top of its file.
- `cad/fit-test.scad`: short slices of both parts, for checking the fit.
- `cad/assembly.scad`: the lamp's profile as it hangs, through a stand and
  through a hanger, with labels; `make docs` draws it into
  `docs/profile.png`. Not printable.
- `cad/preview.scad`: a picture of one part from `stl/`, for the README.
- `cad/check.scad` and `scripts/check-fit.sh`: fit checks, run by
  `make check`.
- `build/`: generated STL files, git-ignored.
- `stl/`: the finished lamp's parts, from `make stl`. `docs/profile.png`
  and `docs/parts/`: from `make docs`. Both are committed: run `make` and
  commit them again when the design changes.
- `docs/photos/`: photos of the built lamp, with their metadata removed.

## Conventions

- Millimetres. x across the trunking (0 in the middle), y along it, z up.
- Edit the `.scad` files, never the STL files.
- Run `make` and read its output before calling a change done: every part
  must render without warnings and every fit check must pass.
- Modules that other files call take the diffuser type as a parameter;
  `-D` settings only reach the file OpenSCAD was started with.
- `esphome/c02w-dual-white.yaml` is a copy of the controller's config in
  the Home Assistant ESPHome builder, with the API key moved to
  `!secret api_encryption_key` and without the `area:` line. When the
  builder's copy changes, copy it here again the same way. `secrets.yaml`
  and `.esphome/` are git-ignored; `secrets.example.yaml` names the
  secrets.
