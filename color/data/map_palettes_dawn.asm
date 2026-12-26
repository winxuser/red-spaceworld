; Dawn overworld colors (RGB555). Edit independently of the other time periods.
; Palettes to be used by various maps.
; Each byte in map_palette_sets.asm refers to one of these palettes.

MapPalettesDawn:
; 0x00: GAMEFREAK_GRAY
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 12, 12, 12
	RGB  0,  0,  0

; 0x01: OUTDOOR_GRAY (Ground Base, Path, Fences)
	RGB 22, 20, 24
	RGB 16, 14, 20
	RGB 10,  9, 13
	RGB  3,  3,  3

; 0x02: OUTDOOR_RED (Pokecenter Roofs & Red Accents)
	RGB 22, 20, 24
	RGB 22, 10, 17
	RGB 17,  4,  8
	RGB  3,  3,  3

; 0x03: OUTDOOR_GREEN (Main Grass)
	RGB 22, 20, 24
	RGB  9, 16, 12
	RGB  3,  9,  7
	RGB  3,  3,  3

; 0x04: OUTDOOR_BLUE (Water)
	RGB 22, 20, 24
	RGB  7, 10, 22
	RGB  2,  4, 14
	RGB  3,  3,  3

; 0x05: OUTDOOR_YELLOW (Flowers, Signs)
	RGB 31, 29, 17
	RGB 23, 19, 14
	RGB 19, 14,  7
	RGB  3,  3,  3

; 0x06: OUTDOOR_BROWN (Roof Shingles & Rocks)
	RGB 22, 20, 24
	RGB 18, 12, 12
	RGB 12,  5,  5
	RGB  3,  3,  3

; 0x07: OUTDOOR_ROOF (Trees & Canopies)
	RGB 22, 20, 24
	RGB 12, 15, 18
	RGB  8,  9, 14
	RGB  4,  4,  5

; 0x08: CRYS_TEXTBOX
	RGB 25, 25, 27
	RGB 22, 22, 25
	RGB 20, 20, 22
	RGB  0,  0,  0

; 0x09: INDOOR_GRAY
	RGB 21, 21, 21
	RGB 13, 13, 13
	RGB  9,  8,  9
	RGB  4,  4,  5

; 0x0a: INDOOR_RED
	RGB 20, 20, 20
	RGB 19, 12, 14
	RGB 16,  7,  4
	RGB  4,  4,  5

; 0x0b: INDOOR_GREEN
	RGB 21, 21, 21
	RGB 11, 14,  4
	RGB  7, 10,  2
	RGB  4,  4,  5

; 0x0c: INDOOR_BLUE
	RGB 21, 21, 21
	RGB 11, 13, 22
	RGB  7,  7, 22
	RGB  4,  4,  5

; 0x0d: INDOOR_YELLOW
	RGB 21, 21, 21
	RGB 20, 20,  8
	RGB 18, 12,  4
	RGB  4,  4,  5

; 0x0e: INDOOR_BROWN
	RGB 21, 21, 21
	RGB 15, 12,  7
	RGB 11,  9,  4
	RGB  4,  4,  5

; 0x0f: INDOOR_LIGHT_BLUE
	RGB 21, 21, 21
	RGB 13, 15, 22
	RGB 11, 13, 22
	RGB  4,  4,  5

; 0x10: MAP_PALETTE_10
	RGB 27, 31, 27
	RGB 31, 14, 28
	RGB 31,  5, 21
	RGB  7,  7,  7

; 0x11: MAP_PALETTE_11
	RGB 27, 31, 27
	RGB 24, 14, 31
	RGB 13,  7, 21
	RGB  7,  7,  7

; 0x12: MAP_PALETTE_12
	RGB 27, 31, 27
	RGB 31, 19,  0
	RGB 27, 10,  5
	RGB  7,  7,  7

; 0x13: MAP_PALETTE_13
	RGB 27, 31, 27
	RGB 22, 20, 10
	RGB 17, 14,  3
	RGB  7,  7,  7

; 0x14: MAP_PALETTE_14
	RGB 27, 31, 27
	RGB 25, 25,  0
	RGB 20, 17,  8
	RGB  7,  7,  7

; 0x15: MAP_PALETTE_15
	RGB 27, 31, 27
	RGB 14, 17, 31
	RGB  7, 11, 15
	RGB  7,  7,  7

; 0x16: MAP_PALETTE_16
	RGB 27, 31, 27
	RGB 15, 10, 31
	RGB  7,  5, 15
	RGB  7,  7,  7

; 0x17: CAVE_GRAY
	RGB 15, 14, 24
	RGB 11, 11, 19
	RGB  7,  7, 12
	RGB  0,  0,  0

; 0x18: CAVE_RED
	RGB 15, 14, 24
	RGB 14,  7, 17
	RGB 13,  0,  8
	RGB  0,  0,  0

; 0x19: CAVE_GREEN
	RGB 15, 14, 24
	RGB  8, 13, 19
	RGB  0, 11, 13
	RGB  0,  0,  0

; 0x1a: CAVE_BLUE
	RGB 15, 14, 24
	RGB  5,  5, 17
	RGB  3,  3, 10
	RGB  0,  0,  0

; 0x1b: CAVE_YELLOW
	RGB 30, 30, 11
	RGB 16, 14, 18
	RGB 16, 14, 10
	RGB  0,  0,  0

; 0x1c: CAVE_BROWN
	RGB 15, 14, 24
	RGB 12,  9, 15
	RGB  8,  4,  5
	RGB  0,  0,  0

; 0x1d: CAVE_LIGHT_BLUE
	RGB 15, 14, 24
	RGB 13, 12, 23
	RGB 11,  9, 20
	RGB  0,  0,  0

; 0x1e: BENCH_GUY_PAL
	RGB 31, 19, 10
	RGB 31, 19, 24
	RGB 30, 10,  6
	RGB  7,  7,  7

; 0x1f: PC_POKEBALL_PAL
	RGB 31, 31, 31
	RGB 31, 19, 10
	RGB 30, 10,  6
	RGB  0,  0,  0

; 0x20: FOREST_ROCKS
	RGB 22, 31, 10
	RGB 24, 18,  7
	RGB 20, 15,  3
	RGB  7,  7,  7

; 0x21: FOREST_TREES
	RGB 22, 31, 10
	RGB 20, 31, 14
	RGB 11, 23,  5
	RGB  7,  7,  7

; 0x22: ALT_TEXTBOX_PAL
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 13, 13, 13
	RGB  0,  0,  0

; 0x23: INDOOR_PURPLE
	RGB 30, 28, 26
	RGB 25, 22, 31
	RGB 18, 12, 31
	RGB  7,  7,  7

; 0x24: OUTDOOR_PINK (Reserved for a separate flower assignment)
	RGB 22, 20, 24
	RGB 24, 13, 22
	RGB 17,  6, 14
	RGB  3,  3,  3

; 0x25: OUTDOOR_VIOLET_FLOWERS (Reserved preset)
	RGB 23, 21, 24
	RGB 22, 11, 28
	RGB 13,  4, 21
	RGB  3,  3,  3

; 0x26: OUTDOOR_WHITE_FLOWERS (Reserved preset)
	RGB 23, 21, 24
	RGB 26, 24, 27
	RGB 20, 19, 18
	RGB  3,  3,  3

; 0x27: AUTUMN_AMBER_LEAVES (Reserved preset)
	RGB 23, 18, 18
	RGB 24, 15,  6
	RGB 14,  6,  3
	RGB  3,  3,  3

; 0x28: AUTUMN_RED_LEAVES (Reserved preset)
	RGB 23, 18, 19
	RGB 24,  7,  6
	RGB 14,  3,  4
	RGB  3,  3,  3

; 0x29: SPRING_GRASS (Reserved preset)
	RGB 22, 22, 22
	RGB 15, 22,  9
	RGB  7, 13,  5
	RGB  3,  3,  3

; 0x2a: SUMMER_GRASS (Reserved preset)
	RGB 23, 21, 22
	RGB  7, 18, 10
	RGB  2,  9,  6
	RGB  3,  3,  3

; 0x2b: WINTER_FOLIAGE (Reserved preset)
	RGB 22, 22, 27
	RGB 11, 16, 17
	RGB  4,  9, 12
	RGB  3,  3,  3

; 0x2c: SNOW_GROUND (Reserved preset)
	RGB 25, 23, 28
	RGB 21, 22, 28
	RGB 12, 16, 24
	RGB  3,  3,  3

; 0x2d: ICE_SURFACE (Reserved preset)
	RGB 23, 23, 28
	RGB 14, 21, 28
	RGB  6, 11, 22
	RGB  3,  3,  3

; 0x2e: DESERT_SAND (Reserved preset)
	RGB 25, 22, 19
	RGB 22, 15, 10
	RGB 14,  9,  6
	RGB  3,  3,  3

; 0x2f: DESERT_ROCK (Reserved preset)
	RGB 24, 19, 16
	RGB 20, 10,  7
	RGB 11,  4,  4
	RGB  3,  3,  3

; 0x30: JUNGLE_CANOPY (Reserved preset)
	RGB 20, 22, 19
	RGB  5, 16,  8
	RGB  2,  8,  6
	RGB  3,  3,  3

; 0x31: JUNGLE_GROUND (Reserved preset)
	RGB 21, 20, 18
	RGB 12, 15,  7
	RGB  5,  8,  4
	RGB  3,  3,  3

; 0x32: TROPICAL_WATER (Reserved preset)
	RGB 23, 23, 26
	RGB  6, 20, 24
	RGB  2, 10, 17
	RGB  3,  3,  3

; 0x33: DEEP_OCEAN (Reserved preset)
	RGB 20, 21, 28
	RGB  5,  9, 23
	RGB  2,  3, 14
	RGB  3,  3,  3

; 0x34: MARSH_GROUND (Reserved preset)
	RGB 20, 20, 18
	RGB 13, 15,  8
	RGB  6,  7,  4
	RGB  3,  3,  3

; 0x35: VOLCANIC_ROCK (Reserved preset)
	RGB 20, 18, 22
	RGB 14,  9, 12
	RGB  8,  4,  8
	RGB  3,  3,  3

; 0x36: LAVA_SURFACE (Reserved preset)
	RGB 23, 17, 13
	RGB 26,  9,  3
	RGB 20,  2,  2
	RGB  3,  3,  3

; 0x37: ROCKY_CLIFF (Reserved preset)
	RGB 23, 21, 23
	RGB 17, 14, 15
	RGB 10,  7,  9
	RGB  3,  3,  3

; 0x38: SLATE_ROOF (Reserved preset)
	RGB 23, 22, 27
	RGB 12, 14, 23
	RGB  7,  8, 15
	RGB  3,  3,  3

; 0x39: TERRACOTTA_ROOF (Reserved preset)
	RGB 24, 20, 21
	RGB 21,  8,  6
	RGB 12,  4,  4
	RGB  3,  3,  3

; 0x3a: GOLD_ROOF (Reserved preset)
	RGB 25, 22, 19
	RGB 24, 16,  5
	RGB 14,  9,  3
	RGB  3,  3,  3

; 0x3b: WEATHER_RAIN_GROUND (Reserved preset)
	RGB 19, 18, 24
	RGB 11, 12, 19
	RGB  6,  6, 12
	RGB  3,  3,  3

; 0x3c: WEATHER_FOG_GROUND (Reserved preset)
	RGB 23, 22, 26
	RGB 19, 18, 22
	RGB 14, 13, 17
	RGB  3,  3,  3

; 0x3d: WEATHER_OVERCAST_GRASS (Reserved preset)
	RGB 20, 19, 22
	RGB 10, 15, 10
	RGB  4,  9,  7
	RGB  3,  3,  3

; 0x3e: WEATHER_STORM_WATER (Reserved preset)
	RGB 19, 18, 26
	RGB  6, 10, 20
	RGB  2,  4, 13
	RGB  3,  3,  3

; 0x3f: STREETLAMP_GLOW (Reserved preset)
	RGB 23, 19, 15
	RGB 30, 25,  7
	RGB 22, 13,  3
	RGB  3,  3,  3
