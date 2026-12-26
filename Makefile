roms := \
	pokered.gbc \
	pokeblue.gbc \
	pokeblue_debug.gbc
patches := \
	pokered.patch \
	pokeblue.patch

rom_obj := \
	audio.o \
	home.o \
	main.o \
	maps.o \
	ram.o \
	text.o \
	gfx/pics.o \
	gfx/sprites.o \
	gfx/tilesets.o

pokered_obj        := $(rom_obj:.o=_red.o)
pokeblue_obj       := $(rom_obj:.o=_blue.o)
pokeblue_debug_obj := $(rom_obj:.o=_blue_debug.o)
pokered_vc_obj     := $(rom_obj:.o=_red_vc.o)
pokeblue_vc_obj    := $(rom_obj:.o=_blue_vc.o)
pokeblue_mbc5_test_obj := $(filter-out home_blue.o main_blue.o,$(pokeblue_obj)) home_blue_mbc5_test.o main_blue_mbc5_test.o


### Build tools

ifeq (,$(shell command -v sha1sum 2>/dev/null))
SHA1 := shasum
else
SHA1 := sha1sum
endif

RGBDS ?=
RGBASM  ?= $(RGBDS)rgbasm
RGBFIX  ?= $(RGBDS)rgbfix
RGBGFX  ?= $(RGBDS)rgbgfx
RGBLINK ?= $(RGBDS)rgblink

RGBASMFLAGS  ?= -Weverything -Wtruncation=1
RGBLINKFLAGS ?= -Weverything -Wtruncation=1
RGBFIXFLAGS  ?= -Weverything
RGBGFXFLAGS  ?= -Weverything


### Build targets

.SUFFIXES:
.SECONDEXPANSION:
.PRECIOUS:
.SECONDARY:
.PHONY: \
	all \
	red \
	blue \
	blue_debug \
	mbc5-test \
	mbc5-check \
	red_vc \
	blue_vc \
	clean \
	tidy \
	compare \
	tools

all: $(roms)
red:        pokered.gbc
blue:       pokeblue.gbc
blue_debug: pokeblue_debug.gbc
mbc5-test:  pokeblue_mbc5_test.gbc

# Validate ordinary builds; does not build or boot a diagnostic ROM.
mbc5-check: $(roms)
	python3 tools/check_mbc5.py $(roms)

red_vc:     pokered.patch
blue_vc:    pokeblue.patch

clean: tidy
	find gfx \
	     \( -iname '*.1bpp' \
	        -o -iname '*.2bpp' \
	        -o -iname '*.pic' \) \
	     -delete

tidy:
	$(RM) $(roms) \
	      $(roms:.gbc=.sym) \
	      $(roms:.gbc=.map) \
	      $(patches) \
	      $(patches:.patch=_vc.gbc) \
	      $(patches:.patch=_vc.sym) \
	      $(patches:.patch=_vc.map) \
	      $(patches:%.patch=vc/%.constants.sym) \
	      $(pokered_obj) \
	      $(pokeblue_obj) \
	      $(pokered_vc_obj) \
	      $(pokeblue_vc_obj) \
	      $(pokeblue_debug_obj) \
	      home_blue_mbc5_test.o \
	      main_blue_mbc5_test.o \
	      pokeblue_mbc5_test.gbc \
	      pokeblue_mbc5_test.sym \
	      pokeblue_mbc5_test.map \
	      layout_mbc5_test.link \
	      rgbdscheck.o
	$(MAKE) clean -C tools/

compare: $(roms) $(patches)
	@$(SHA1) -c roms.sha1

tools:
	$(MAKE) -C tools/


RGBASMFLAGS += -Q8 -P includes.asm
# Create a sym/map for debug purposes if `make` run with `DEBUG=1`
ifeq ($(DEBUG),1)
RGBASMFLAGS += -E
endif

$(pokered_obj):        RGBASMFLAGS += -D _RED
$(pokeblue_obj):       RGBASMFLAGS += -D _BLUE
$(pokeblue_debug_obj): RGBASMFLAGS += -D _BLUE -D _DEBUG
$(pokered_vc_obj):     RGBASMFLAGS += -D _RED -D _RED_VC
$(pokeblue_vc_obj):    RGBASMFLAGS += -D _BLUE -D _BLUE_VC
home_blue_mbc5_test.o main_blue_mbc5_test.o: RGBASMFLAGS += -D _BLUE -D _MBC5_TEST

%.patch: %_vc.gbc %.gbc vc/%.patch.template
	tools/make_patch $*_vc.sym $^ $@

rgbdscheck.o: rgbdscheck.asm
	$(RGBASM) -o $@ $<

# Build tools when building the rom.
ifeq (,$(filter clean tidy tools,$(MAKECMDGOALS)))

$(shell $(MAKE) -s -C tools)

preinclude_deps := includes.asm $(shell tools/scan_includes includes.asm)
define DEP
$1: $2 $$(shell tools/scan_includes $2) $(preinclude_deps) | rgbdscheck.o
	$$(RGBASM) $$(RGBASMFLAGS) -o $$@ $$<
endef

# Consolidated object loop to reduce evaluation overhead
all_objs := $(pokered_obj) $(pokeblue_obj) $(pokeblue_debug_obj) $(pokered_vc_obj) $(pokeblue_vc_obj)

$(foreach obj,$(all_objs), \
	$(eval $(call DEP,$(obj), \
		$(patsubst %.o,%.asm, \
			$(subst _red_vc.o,.o, \
				$(subst _blue_vc.o,.o, \
					$(subst _blue_debug.o,.o, \
						$(subst _blue.o,.o, \
							$(subst _red.o,.o,$(obj))))))))))

$(eval $(call DEP,home_blue_mbc5_test.o,home.asm))
$(eval $(call DEP,main_blue_mbc5_test.o,main.asm))

endif


#RGBLINKFLAGS += -d
pokered.gbc:        RGBLINKFLAGS += -p 0x00
pokeblue.gbc:       RGBLINKFLAGS += -p 0x00
pokeblue_debug.gbc: RGBLINKFLAGS += -p 0xff
pokered_vc.gbc:     RGBLINKFLAGS += -p 0x00
pokeblue_vc.gbc:    RGBLINKFLAGS += -p 0x00

RGBFIXFLAGS += -Cjv -n 0 -k 01 -l 0x33 -m MBC5+RAM+BATTERY -r 03
pokered.gbc:        RGBFIXFLAGS += -p 0x00 -t "POKEMON RED"
pokeblue.gbc:       RGBFIXFLAGS += -p 0x00 -t "POKEMON BLUE"
pokeblue_debug.gbc: RGBFIXFLAGS += -p 0xff -t "POKEMON BLUE"
pokered_vc.gbc:     RGBFIXFLAGS += -p 0x00 -t "POKEMON RED"
pokeblue_vc.gbc:    RGBFIXFLAGS += -p 0x00 -t "POKEMON BLUE"

# Only the diagnostic build places test code in the reserved banks.
layout_mbc5_test.link: layout.link Makefile
	awk '{ print } $$0 ~ /"LoadMonFrontSprite"/ { print "\t\"MBC5 Diagnostic Map Helper\"" } $$0 == "ROMX $$FF" { print "\t\"MBC5 Diagnostic FF\"" } $$0 == "ROMX $$100" { print "\t\"MBC5 Diagnostic 100\"" } $$0 == "ROMX $$1FF" { print "\t\"MBC5 Diagnostic 1FF\"" }' $< > $@

pokeblue_mbc5_test.gbc: $(pokeblue_mbc5_test_obj) layout_mbc5_test.link
	$(RGBLINK) $(RGBLINKFLAGS) -p 0x00 -l layout_mbc5_test.link -m $(@:.gbc=.map) -n $(@:.gbc=.sym) -o $@ $(filter %.o,$^)
	$(RGBFIX) $(RGBFIXFLAGS) -p 0x00 -t "MBC5 BANK TEST" $@

# Declare each object list explicitly: ordinary expansion of the old
# %_obj prerequisite produced an empty input list for rgblink.
pokered.gbc: $(pokered_obj)
pokeblue.gbc: $(pokeblue_obj)
pokeblue_debug.gbc: $(pokeblue_debug_obj)
pokered_vc.gbc: $(pokered_vc_obj)
pokeblue_vc.gbc: $(pokeblue_vc_obj)

$(roms) $(patches:.patch=_vc.gbc): %.gbc: layout.link
	$(RGBLINK) $(RGBLINKFLAGS) -l layout.link -m $*.map -n $*.sym -o $@ $(filter %.o,$^)
	$(RGBFIX) $(RGBFIXFLAGS) $@


### Misc file-specific graphics rules

gfx/battle/move_anim_0.2bpp: tools/gfx += --trim-whitespace
gfx/battle/move_anim_1.2bpp: tools/gfx += --trim-whitespace

gfx/intro/blue_jigglypuff_1.2bpp: RGBGFXFLAGS += --columns
gfx/intro/blue_jigglypuff_2.2bpp: RGBGFXFLAGS += --columns
gfx/intro/blue_jigglypuff_3.2bpp: RGBGFXFLAGS += --columns
gfx/intro/red_nidorino_1.2bpp: RGBGFXFLAGS += --columns
gfx/intro/red_nidorino_2.2bpp: RGBGFXFLAGS += --columns
gfx/intro/red_nidorino_3.2bpp: RGBGFXFLAGS += --columns
gfx/intro/gengar.2bpp: RGBGFXFLAGS += --columns
gfx/intro/gengar.2bpp: tools/gfx += --remove-duplicates --preserve=0x19,0x76

gfx/credits/the_end.2bpp: tools/gfx += --interleave --png=$<

gfx/slots/red_slots_1.2bpp: tools/gfx += --trim-whitespace
gfx/slots/blue_slots_1.2bpp: tools/gfx += --trim-whitespace

gfx/tilesets/%.2bpp: tools/gfx += --trim-whitespace
gfx/tilesets/%_bank1.2bpp: tools/gfx :=
gfx/tilesets/reds_house.2bpp: tools/gfx += --preserve=0x48

gfx/trade/game_boy.2bpp: tools/gfx += --remove-duplicates

CUSTOM_PARTY_ICON_PNGS := $(wildcard gfx/icons/custom/*.png)
CUSTOM_PARTY_ICON_2BPPS := $(CUSTOM_PARTY_ICON_PNGS:.png=.2bpp)

# Track the set of custom icon filenames.
.PHONY: force-custom-icon-scan
force-custom-icon-scan:

gfx/icons/custom_icon_manifest.txt: force-custom-icon-scan
	@find gfx/icons/custom -maxdepth 1 -name '*.png' -print | sort > $@.tmp
	@if ! cmp -s $@.tmp $@; then \
		mv $@.tmp $@; \
	else \
		rm $@.tmp; \
	fi

# Regenerate icon assembly and pointer tables when new
# PNGs are added or the generator changes.
data/pokemon/custom_icon_pointers.asm: tools/generate_custom_icons.py gfx/icons/custom_icon_manifest.txt $(CUSTOM_PARTY_ICON_PNGS)
	python3 tools/generate_custom_icons.py

# Generate the pointer table and convert all icon graphics
# before assembling main.asm.
$(filter %main.o,$(all_objs)): data/pokemon/custom_icon_pointers.asm $(CUSTOM_PARTY_ICON_2BPPS)

### Catch-all graphics rules

%.2bpp: %.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@ $<
	$(if $(tools/gfx),\
		tools/gfx $(tools/gfx) -o $@ $@ || $$($(RM) $@ && false))

%.1bpp: %.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) --depth 1 -o $@ $<
	$(if $(tools/gfx),\
		tools/gfx $(tools/gfx) --depth 1 -o $@ $@ || $$($(RM) $@ && false))

%.pic: %.2bpp
	tools/pkmncompress $< $@


### File extensions that are never generated and should be manually created

### File extensions that are never generated and should be manually created

%.asm: ;
%.inc: ;
%.png: ;
%.pal: ;
%.bin: ;
%.blk: ;
%.bst: ;
%.attr: ;
%.rle: ;
