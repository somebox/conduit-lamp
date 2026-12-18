# Build the printable parts into build/, check that the parts fit, copy the
# finished lamp's parts into stl/ and draw the pictures in docs/.
OPENSCAD ?= openscad
STL := $(OPENSCAD) --backend=Manifold --export-format binstl
PNG := $(OPENSCAD) --colorscheme=Tomorrow
TYPES := textured prisms curved
SEG_LEN ?= 200

# The finished lamp's parts, committed in stl/ for people who don't build
# them, and the ones pictured in docs/parts/.
LAMP := stand stand-joint diffuser-curved-200 diffuser-curved-75 diffuser-curved-50 \
	cap-plain cap-controller mount-hanger mount-hook mount-latch fit-test
PICTURED := stand diffuser-curved-200 cap-plain cap-controller \
	mount-hanger mount-hook mount-latch fit-test

all: parts check stl docs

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

# Commit stl/ and docs/ when the design changes.
stl: $(LAMP:%=stl/%.stl)

# Before stl/%.stl: make 3.81 takes the first pattern that matches.
stl/diffuser-curved-%.stl: cad/diffuser.scad cad/trunking.scad cad/params.scad
	@mkdir -p stl
	$(STL) -o $@ -D 'type="curved"' -D seg_len=$* $<

stl/%.stl: build/%.stl
	@mkdir -p stl
	cp $< $@

docs: docs/profile.png $(PICTURED:%=docs/parts/%.png)

docs/profile.png: cad/assembly.scad cad/ceiling_mount.scad cad/stand.scad cad/diffuser.scad cad/trunking.scad cad/params.scad
	$(PNG) -o $@ --camera=-15.5,-61.3,0,0,0,0,480 --projection=o --imgsize=1000,1240 $<

# Each part as it lies on the print bed.
docs/parts/%.png: stl/%.stl cad/preview.scad
	@mkdir -p docs/parts
	$(PNG) -o $@ -D 'part="$*"' --camera=0,0,0,55,0,25,0 --viewall --autocenter \
		--imgsize=480,360 cad/preview.scad

build:
	mkdir -p build

clean:
	rm -rf build

.PHONY: all parts segments check stl docs clean
