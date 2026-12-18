# Build the printable parts into build/, check that the parts fit, and draw
# the cross-section picture in docs/.
OPENSCAD ?= openscad
STL := $(OPENSCAD) --backend=Manifold --export-format binstl
TYPES := textured prisms curved
SEG_LEN ?= 200

all: parts check docs/cross-section.png

# Stands, 50 mm diffuser test segments, end caps, ceiling mounts and the fit
# test slices.
parts: build/stand.stl build/stand-joint.stl $(TYPES:%=build/test-%.stl) build/cap-plain.stl build/cap-controller.stl build/mount-hanger.stl build/mount-hook.stl build/mount-latch.stl build/fit-test.stl

# Full-length diffuser segments: make segments SEG_LEN=200
segments: $(TYPES:%=build/segment-%-$(SEG_LEN).stl)

check:
	OPENSCAD=$(OPENSCAD) scripts/check-fit.sh

build/stand.stl: cad/stand.scad cad/params.scad | build
	$(STL) -o $@ $<

build/stand-joint.stl: cad/stand.scad cad/params.scad | build
	$(STL) -o $@ -D stand_len=24 $<

build/test-%.stl: cad/diffuser.scad cad/trunking.scad cad/params.scad | build
	$(STL) -o $@ -D 'type="$*"' $<

build/cap-%.stl: cad/end_cap.scad cad/stand.scad cad/diffuser.scad cad/trunking.scad cad/params.scad | build
	$(STL) -o $@ -D 'part="$*"' $<

build/mount-%.stl: cad/ceiling_mount.scad cad/trunking.scad cad/params.scad | build
	$(STL) -o $@ -D 'part="$*"' $<

build/fit-test.stl: cad/fit-test.scad cad/stand.scad cad/diffuser.scad cad/trunking.scad cad/params.scad | build
	$(STL) -o $@ $<

build/segment-%-$(SEG_LEN).stl: cad/diffuser.scad cad/trunking.scad cad/params.scad | build
	$(STL) -o $@ -D 'type="$*"' -D seg_len=$(SEG_LEN) $<

docs/cross-section.png: cad/assembly.scad cad/stand.scad cad/diffuser.scad cad/trunking.scad cad/params.scad
	$(OPENSCAD) -o $@ -D 'diffuser="curved"' --camera=0,20,0,0,0,0,140 \
		--projection=o --viewall --autocenter --imgsize=800,640 \
		--colorscheme=Tomorrow $<

build:
	mkdir -p build

clean:
	rm -rf build

.PHONY: all parts segments check clean
