# Build the printable parts into build/ and the cross-section picture in docs/.
OPENSCAD ?= openscad
STL := $(OPENSCAD) --backend=Manifold --export-format binstl
TESTS := flat ribs_across ribs_along bumps dome clip

all: parts docs/cross-section.png

parts: build/stand.stl build/stand-joint.stl $(TESTS:%=build/diffuser-%.stl)

build/stand.stl: cad/stand.scad cad/params.scad | build
	$(STL) -o $@ $<

build/stand-joint.stl: cad/stand.scad cad/params.scad | build
	$(STL) -o $@ -D stand_len=24 $<

build/diffuser-%.stl: cad/diffuser-tests.scad cad/params.scad | build
	$(STL) -o $@ -D 'test="$*"' $<

docs/cross-section.png: cad/assembly.scad cad/stand.scad cad/diffuser-tests.scad cad/params.scad
	$(OPENSCAD) -o $@ -D 'diffuser="dome"' --camera=0,20,0,0,0,0,140 \
		--projection=o --viewall --autocenter --imgsize=800,640 \
		--colorscheme=Tomorrow $<

build:
	mkdir -p build

clean:
	rm -rf build

.PHONY: all parts clean
