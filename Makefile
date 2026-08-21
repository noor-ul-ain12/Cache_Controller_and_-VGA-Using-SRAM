ifndef F4PGA_SHARE
$(error F4PGA_SHARE not set.)
endif

TOP := cache_top

XDC := arty.xdc

.PHONY: all build clean

all: build

build:
	f4pga -vv build \
		--flow ./flow.json \
		--target bitstream

clean:
	rm -rf build
	rm -f synth.log
	rm -f pack.log
	rm -f *.fasm
	rm -f *.bit
	rm -f .f4cache
