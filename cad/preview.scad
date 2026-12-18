// Picture of one printed part, as it lies on the print bed, for the README.
// Not a printable part. make docs draws one for each part in PICTURED (in
// the Makefile) from its file in stl/.
//
// openscad -o stand.png -D 'part="stand"' --camera=0,0,0,55,0,25,0 \
//   --viewall --autocenter --imgsize=480,360 --colorscheme=Tomorrow cad/preview.scad

part = "stand";  // a file in stl/, without .stl

function starts(s, p) = len(s) >= len(p) && [for (i = [0 : len(p) - 1]) s[i]] == [for (c = p) c];

// Coloured by kind, as in docs/profile.png.
col = starts(part, "diffuser") ? "#a9d3f0"
    : starts(part, "cap")      ? "#5c6066"
    : starts(part, "mount")    ? "#45484d"
    :                            "#e0664f";

color(col) import(str("../stl/", part, ".stl"));
