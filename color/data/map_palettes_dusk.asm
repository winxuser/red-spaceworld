; Dusk overworld colors (RGB555). Edit independently of the other time periods.
; Palettes to be used by various maps.
; Each byte in map_palette_sets.asm refers to one of these palettes.

MapPalettesDusk:
; 0x00: GAMEFREAK_GRAY
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 12, 12, 12
	RGB  0,  0,  0

; 0x01: OUTDOOR_GRAY (Ground Base, Path, Fences)
	RGB 19, 16, 24
	RGB 14, 12, 20
	RGB  9,  7, 14
	RGB  2,  2,  2

; 0x02: OUTDOOR_RED (Pokecenter Roofs & Red Accents)
	RGB 19, 16, 24
	RGB 19,  8, 17
	RGB 15,  2,  9
	RGB  2,  2,  2

; 0x03: OUTDOOR_GREEN (Main Grass)
	RGB 19, 16, 24
	RGB  7, 12, 13
	RGB  1,  7,  9
	RGB  2,  2,  2

; 0x04: OUTDOOR_BLUE (Water)
	RGB 19, 16, 24
	RGB  4,  7, 21
	RGB  1,  2, 13
	RGB  2,  2,  2

; 0x05: OUTDOOR_YELLOW (Flowers, Signs)
	RGB 30, 28, 15
	RGB 20, 15, 16
	RGB 17, 12,  9
	RGB  2,  2,  2

; 0x06: OUTDOOR_BROWN (Roof Shingles & Rocks)
	RGB 19, 16, 24
	RGB 16,  9, 14
	RGB 10,  3,  6
	RGB  2,  2,  2

; 0x07: OUTDOOR_ROOF (Trees & Canopies)
	RGB 19, 16, 24
	RGB 11, 13, 20
	RGB  9,  8, 17
	RGB  3,  3,  4

; 0x08: CRYS_TEXTBOX
	RGB 23, 23, 26
	RGB 20, 20, 23
	RGB 17, 17, 20
	RGB  0,  0,  0

; 0x09: INDOOR_GRAY
	RGB 19, 18, 19
	RGB 11, 11, 12
	RGB  7,  7,  8
	RGB  3,  3,  4

; 0x0a: INDOOR_RED
	RGB 18, 18, 18
	RGB 17, 10, 12
	RGB 14,  6,  4
	RGB  3,  3,  4

; 0x0b: INDOOR_GREEN
	RGB 19, 18, 19
	RGB  9, 12,  3
	RGB  6,  8,  1
	RGB  3,  3,  4

; 0x0c: INDOOR_BLUE
	RGB 19, 18, 19
	RGB  9, 11, 20
	RGB  6,  6, 20
	RGB  3,  3,  4

; 0x0d: INDOOR_YELLOW
	RGB 19, 18, 19
	RGB 18, 18,  7
	RGB 16, 10,  3
	RGB  3,  3,  4

; 0x0e: INDOOR_BROWN
	RGB 19, 18, 19
	RGB 13, 10,  6
	RGB 10,  8,  3
	RGB  3,  3,  4

; 0x0f: INDOOR_LIGHT_BLUE
	RGB 19, 18, 19
	RGB 11, 13, 20
	RGB  9, 11, 20
	RGB  3,  3,  4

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
	RGB 19, 16, 24
	RGB 21,  9, 21
	RGB 14,  3, 14
	RGB  2,  2,  2

; 0x25: OUTDOOR_VIOLET_FLOWERS (Reserved preset)
	RGB 20, 17, 24
	RGB 20,  8, 28
	RGB 11,  2, 22
	RGB  2,  2,  2

; 0x26: OUTDOOR_WHITE_FLOWERS (Reserved preset)
	RGB 20, 17, 24
	RGB 23, 20, 27
	RGB 19, 16, 19
	RGB  2,  2,  2

; 0x27: AUTUMN_AMBER_LEAVES (Reserved preset)
	RGB 20, 15, 18
	RGB 21, 12,  8
	RGB 12,  4,  5
	RGB  2,  2,  2

; 0x28: AUTUMN_RED_LEAVES (Reserved preset)
	RGB 21, 15, 20
	RGB 21,  5,  8
	RGB 13,  1,  6
	RGB  2,  2,  2

; 0x29: SPRING_GRASS (Reserved preset)
	RGB 19, 18, 22
	RGB 13, 19, 10
	RGB  6, 11,  7
	RGB  2,  2,  2

; 0x2a: SUMMER_GRASS (Reserved preset)
	RGB 20, 17, 22
	RGB  6, 15, 11
	RGB  2,  7,  7
	RGB  2,  2,  2

; 0x2b: WINTER_FOLIAGE (Reserved preset)
	RGB 19, 18, 27
	RGB  9, 13, 18
	RGB  3,  7, 13
	RGB  2,  2,  2

; 0x2c: SNOW_GROUND (Reserved preset)
	RGB 22, 19, 27
	RGB 18, 19, 28
	RGB 11, 13, 24
	RGB  2,  2,  2

; 0x2d: ICE_SURFACE (Reserved preset)
	RGB 21, 19, 27
	RGB 12, 17, 28
	RGB  5,  9, 23
	RGB  2,  2,  2

; 0x2e: DESERT_SAND (Reserved preset)
	RGB 22, 18, 19
	RGB 20, 12, 11
	RGB 13,  7,  7
	RGB  2,  2,  2

; 0x2f: DESERT_ROCK (Reserved preset)
	RGB 21, 16, 17
	RGB 18,  7,  9
	RGB 10,  3,  6
	RGB  2,  2,  2

; 0x30: JUNGLE_CANOPY (Reserved preset)
	RGB 18, 18, 20
	RGB  4, 14,  9
	RGB  1,  6,  7
	RGB  2,  2,  2

; 0x31: JUNGLE_GROUND (Reserved preset)
	RGB 18, 16, 18
	RGB 11, 12,  9
	RGB  4,  6,  6
	RGB  2,  2,  2

; 0x32: TROPICAL_WATER (Reserved preset)
	RGB 20, 19, 26
	RGB  5, 17, 24
	RGB  1,  8, 18
	RGB  2,  2,  2

; 0x33: DEEP_OCEAN (Reserved preset)
	RGB 18, 17, 27
	RGB  4,  7, 23
	RGB  1,  1, 15
	RGB  2,  2,  2

; 0x34: MARSH_GROUND (Reserved preset)
	RGB 18, 16, 18
	RGB 11, 12,  9
	RGB  5,  5,  6
	RGB  2,  2,  2

; 0x35: VOLCANIC_ROCK (Reserved preset)
	RGB 18, 14, 22
	RGB 12,  7, 13
	RGB  7,  3,  9
	RGB  2,  2,  2

; 0x36: LAVA_SURFACE (Reserved preset)
	RGB 21, 14, 14
	RGB 23,  7,  5
	RGB 18,  0,  3
	RGB  2,  2,  2

; 0x37: ROCKY_CLIFF (Reserved preset)
	RGB 21, 17, 23
	RGB 15, 11, 15
	RGB  9,  5, 10
	RGB  2,  2,  2

; 0x38: SLATE_ROOF (Reserved preset)
	RGB 20, 18, 27
	RGB 11, 11, 23
	RGB  6,  6, 16
	RGB  2,  2,  2

; 0x39: TERRACOTTA_ROOF (Reserved preset)
	RGB 21, 16, 21
	RGB 18,  6,  8
	RGB 11,  2,  6
	RGB  2,  2,  2

; 0x3a: GOLD_ROOF (Reserved preset)
	RGB 22, 18, 19
	RGB 21, 14,  6
	RGB 13,  7,  4
	RGB  2,  2,  2

; 0x3b: WEATHER_RAIN_GROUND (Reserved preset)
	RGB 17, 15, 24
	RGB 10, 10, 19
	RGB  5,  4, 13
	RGB  2,  2,  2

; 0x3c: WEATHER_FOG_GROUND (Reserved preset)
	RGB 20, 18, 26
	RGB 17, 15, 22
	RGB 12, 11, 18
	RGB  2,  2,  2

; 0x3d: WEATHER_OVERCAST_GRASS (Reserved preset)
	RGB 18, 16, 22
	RGB  8, 12, 12
	RGB  3,  7,  8
	RGB  2,  2,  2

; 0x3e: WEATHER_STORM_WATER (Reserved preset)
	RGB 17, 15, 26
	RGB  5,  7, 21
	RGB  2,  2, 14
	RGB  2,  2,  2

; 0x3f: STREETLAMP_GLOW (Reserved preset)
	RGB 20, 16, 15
	RGB 29, 24,  6
	RGB 21, 13,  3
	RGB  2,  2,  2
