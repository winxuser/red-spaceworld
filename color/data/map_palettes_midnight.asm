; Midnight overworld colors (RGB555). Edit independently of the other time periods.
; Palettes to be used by various maps.
; Each byte in map_palette_sets.asm refers to one of these palettes.

MapPalettesMidnight:
; 0x00: GAMEFREAK_GRAY
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 12, 12, 12
	RGB  0,  0,  0

; 0x01: OUTDOOR_GRAY (Ground Base, Path, Fences)
	RGB 12, 12, 23
	RGB  9,  9, 18
	RGB  6,  6, 11
	RGB  0,  0,  0

; 0x02: OUTDOOR_RED (Pokecenter Roofs & Red Accents)
	RGB 12, 12, 23
	RGB 11,  6, 16
	RGB 11,  2,  8
	RGB  0,  0,  0

; 0x03: OUTDOOR_GREEN (Main Grass)
	RGB 12, 12, 23
	RGB  4,  9, 13
	RGB  0,  5,  8
	RGB  0,  0,  0

; 0x04: OUTDOOR_BLUE (Water)
	RGB 12, 12, 23
	RGB  2,  3, 15
	RGB  1,  1,  8
	RGB  0,  0,  0

; 0x05: OUTDOOR_YELLOW (Flowers, Signs)
	RGB 25, 26, 10
	RGB 13, 12, 17
	RGB 13, 12,  9
	RGB  0,  0,  0

; 0x06: OUTDOOR_BROWN (Roof Shingles & Rocks)
	RGB 12, 12, 23
	RGB 10,  8, 14
	RGB  7,  3,  5
	RGB  0,  0,  0

; 0x07: OUTDOOR_ROOF (Trees & Canopies)
	RGB 12, 12, 23
	RGB 11, 10, 22
	RGB  9,  8, 19
	RGB  2,  2,  3

; 0x08: CRYS_TEXTBOX
	RGB 20, 20, 24
	RGB 16, 16, 20
	RGB 12, 12, 16
	RGB  0,  0,  0

; 0x09: INDOOR_GRAY
	RGB 14, 14, 16
	RGB  8,  8, 10
	RGB  5,  5,  7
	RGB  2,  2,  3

; 0x0a: INDOOR_RED
	RGB 14, 14, 16
	RGB 14,  8, 10
	RGB 10,  4,  3
	RGB  2,  2,  3

; 0x0b: INDOOR_GREEN
	RGB 14, 14, 16
	RGB  6,  8,  2
	RGB  4,  6,  0
	RGB  2,  2,  3

; 0x0c: INDOOR_BLUE
	RGB 14, 14, 16
	RGB  6,  8, 16
	RGB  4,  4, 16
	RGB  2,  2,  3

; 0x0d: INDOOR_YELLOW
	RGB 14, 14, 16
	RGB 14, 14,  5
	RGB 12,  8,  2
	RGB  2,  2,  3

; 0x0e: INDOOR_BROWN
	RGB 14, 14, 16
	RGB 10,  8,  4
	RGB  8,  6,  2
	RGB  2,  2,  3

; 0x0f: INDOOR_LIGHT_BLUE
	RGB 14, 14, 16
	RGB  8,  9, 16
	RGB  6,  8, 16
	RGB  2,  2,  3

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
	RGB 12, 12, 23
	RGB 14,  7, 18
	RGB  9,  3, 11
	RGB  0,  0,  0

; 0x25: OUTDOOR_VIOLET_FLOWERS (Reserved preset)
	RGB 14, 14, 23
	RGB 14,  7, 26
	RGB  8,  1, 21
	RGB  0,  0,  0

; 0x26: OUTDOOR_WHITE_FLOWERS (Reserved preset)
	RGB 14, 14, 23
	RGB 17, 17, 26
	RGB 14, 14, 19
	RGB  0,  0,  0

; 0x27: AUTUMN_AMBER_LEAVES (Reserved preset)
	RGB 14, 12, 19
	RGB 16, 10, 10
	RGB  8,  4,  7
	RGB  0,  0,  0

; 0x28: AUTUMN_RED_LEAVES (Reserved preset)
	RGB 14, 12, 20
	RGB 16,  4, 10
	RGB  9,  1,  7
	RGB  0,  0,  0

; 0x29: SPRING_GRASS (Reserved preset)
	RGB 13, 14, 22
	RGB  8, 16, 11
	RGB  3,  9,  8
	RGB  0,  0,  0

; 0x2a: SUMMER_GRASS (Reserved preset)
	RGB 14, 14, 22
	RGB  3, 12, 12
	RGB  0,  6,  9
	RGB  0,  0,  0

; 0x2b: WINTER_FOLIAGE (Reserved preset)
	RGB 13, 14, 25
	RGB  5, 10, 18
	RGB  1,  6, 14
	RGB  0,  0,  0

; 0x2c: SNOW_GROUND (Reserved preset)
	RGB 15, 15, 26
	RGB 13, 16, 26
	RGB  7, 11, 24
	RGB  0,  0,  0

; 0x2d: ICE_SURFACE (Reserved preset)
	RGB 14, 15, 26
	RGB  8, 14, 26
	RGB  2,  8, 22
	RGB  0,  0,  0

; 0x2e: DESERT_SAND (Reserved preset)
	RGB 15, 14, 19
	RGB 14, 10, 12
	RGB  9,  6,  9
	RGB  0,  0,  0

; 0x2f: DESERT_ROCK (Reserved preset)
	RGB 15, 12, 17
	RGB 12,  6, 10
	RGB  6,  2,  7
	RGB  0,  0,  0

; 0x30: JUNGLE_CANOPY (Reserved preset)
	RGB 12, 14, 20
	RGB  1, 11, 11
	RGB  0,  5,  9
	RGB  0,  0,  0

; 0x31: JUNGLE_GROUND (Reserved preset)
	RGB 12, 13, 19
	RGB  7, 10, 10
	RGB  1,  5,  7
	RGB  0,  0,  0

; 0x32: TROPICAL_WATER (Reserved preset)
	RGB 14, 15, 25
	RGB  1, 14, 23
	RGB  0,  6, 18
	RGB  0,  0,  0

; 0x33: DEEP_OCEAN (Reserved preset)
	RGB 12, 14, 26
	RGB  1,  5, 22
	RGB  0,  1, 15
	RGB  0,  0,  0

; 0x34: MARSH_GROUND (Reserved preset)
	RGB 12, 13, 19
	RGB  7, 10, 11
	RGB  2,  4,  7
	RGB  0,  0,  0

; 0x35: VOLCANIC_ROCK (Reserved preset)
	RGB 12, 11, 22
	RGB  8,  5, 14
	RGB  4,  2, 10
	RGB  0,  0,  0

; 0x36: LAVA_SURFACE (Reserved preset)
	RGB 14, 11, 15
	RGB 17,  5,  7
	RGB 13,  0,  5
	RGB  0,  0,  0

; 0x37: ROCKY_CLIFF (Reserved preset)
	RGB 14, 14, 22
	RGB 10,  9, 16
	RGB  6,  4, 11
	RGB  0,  0,  0

; 0x38: SLATE_ROOF (Reserved preset)
	RGB 14, 14, 25
	RGB  7,  9, 22
	RGB  3,  5, 17
	RGB  0,  0,  0

; 0x39: TERRACOTTA_ROOF (Reserved preset)
	RGB 15, 13, 21
	RGB 13,  5, 10
	RGB  7,  1,  7
	RGB  0,  0,  0

; 0x3a: GOLD_ROOF (Reserved preset)
	RGB 15, 14, 19
	RGB 16, 11,  8
	RGB  9,  6,  6
	RGB  0,  0,  0

; 0x3b: WEATHER_RAIN_GROUND (Reserved preset)
	RGB 11, 12, 23
	RGB  6,  8, 19
	RGB  2,  4, 14
	RGB  0,  0,  0

; 0x3c: WEATHER_FOG_GROUND (Reserved preset)
	RGB 14, 14, 25
	RGB 12, 12, 22
	RGB  8,  9, 18
	RGB  0,  0,  0

; 0x3d: WEATHER_OVERCAST_GRASS (Reserved preset)
	RGB 12, 12, 22
	RGB  5, 10, 13
	RGB  1,  6, 10
	RGB  0,  0,  0

; 0x3e: WEATHER_STORM_WATER (Reserved preset)
	RGB 11, 12, 25
	RGB  2,  6, 20
	RGB  0,  1, 14
	RGB  0,  0,  0

; 0x3f: STREETLAMP_GLOW (Reserved preset)
	RGB 14, 12, 16
	RGB 28, 23,  6
	RGB 20, 12,  3
	RGB  0,  0,  0
