; Sunset overworld colors (RGB555). Edit independently of the other time periods.
; Palettes to be used by various maps.
; Each byte in map_palette_sets.asm refers to one of these palettes.

MapPalettesSunset:
; 0x00: GAMEFREAK_GRAY
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 12, 12, 12
	RGB  0,  0,  0

; 0x01: OUTDOOR_GRAY (Ground Base, Path, Fences)
	RGB 27, 21, 19
	RGB 19, 14, 16
	RGB 13,  9, 10
	RGB  4,  4,  4

; 0x02: OUTDOOR_RED (Pokecenter Roofs & Red Accents)
	RGB 27, 21, 19
	RGB 27, 10, 12
	RGB 19,  3,  4
	RGB  4,  4,  4

; 0x03: OUTDOOR_GREEN (Main Grass)
	RGB 27, 21, 19
	RGB 13, 16,  7
	RGB  5,  9,  4
	RGB  4,  4,  4

; 0x04: OUTDOOR_BLUE (Water)
	RGB 27, 21, 19
	RGB  8, 11, 21
	RGB  3,  4, 12
	RGB  4,  4,  4

; 0x05: OUTDOOR_YELLOW (Flowers, Signs)
	RGB 31, 26, 14
	RGB 28, 18,  7
	RGB 21, 11,  3
	RGB  4,  4,  4

; 0x06: OUTDOOR_BROWN (Roof Shingles & Rocks)
	RGB 27, 21, 19
	RGB 22, 11,  7
	RGB 14,  4,  1
	RGB  4,  4,  4

; 0x07: OUTDOOR_ROOF (Trees & Canopies)
	RGB 27, 21, 19
	RGB 11, 15, 11
	RGB  7,  7,  8
	RGB  5,  5,  6

; 0x08: CRYS_TEXTBOX
	RGB 27, 27, 28
	RGB 26, 26, 27
	RGB 24, 24, 26
	RGB  0,  0,  0

; 0x09: INDOOR_GRAY
	RGB 25, 24, 24
	RGB 16, 15, 15
	RGB 11, 10, 10
	RGB  5,  5,  6

; 0x0a: INDOOR_RED
	RGB 23, 22, 22
	RGB 22, 14, 16
	RGB 19,  8,  5
	RGB  5,  5,  6

; 0x0b: INDOOR_GREEN
	RGB 25, 24, 24
	RGB 14, 17,  5
	RGB  9, 12,  3
	RGB  5,  5,  6

; 0x0c: INDOOR_BLUE
	RGB 25, 24, 24
	RGB 14, 15, 26
	RGB  9,  9, 26
	RGB  5,  5,  6

; 0x0d: INDOOR_YELLOW
	RGB 25, 24, 24
	RGB 23, 23, 10
	RGB 22, 14,  5
	RGB  5,  5,  6

; 0x0e: INDOOR_BROWN
	RGB 25, 24, 24
	RGB 17, 14,  8
	RGB 13, 10,  5
	RGB  5,  5,  6

; 0x0f: INDOOR_LIGHT_BLUE
	RGB 25, 24, 24
	RGB 16, 17, 26
	RGB 13, 15, 26
	RGB  5,  5,  6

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
	RGB 27, 21, 19
	RGB 28, 11, 19
	RGB 20,  5, 10
	RGB  4,  4,  4

; 0x25: OUTDOOR_VIOLET_FLOWERS (Reserved preset)
	RGB 27, 22, 20
	RGB 26, 11, 24
	RGB 16,  4, 18
	RGB  4,  4,  4

; 0x26: OUTDOOR_WHITE_FLOWERS (Reserved preset)
	RGB 27, 22, 20
	RGB 30, 25, 23
	RGB 24, 20, 14
	RGB  4,  4,  4

; 0x27: AUTUMN_AMBER_LEAVES (Reserved preset)
	RGB 27, 19, 13
	RGB 28, 16,  2
	RGB 17,  7,  0
	RGB  4,  4,  4

; 0x28: AUTUMN_RED_LEAVES (Reserved preset)
	RGB 28, 19, 15
	RGB 28,  8,  2
	RGB 18,  3,  1
	RGB  4,  4,  4

; 0x29: SPRING_GRASS (Reserved preset)
	RGB 26, 23, 17
	RGB 19, 23,  4
	RGB 10, 14,  2
	RGB  4,  4,  4

; 0x2a: SUMMER_GRASS (Reserved preset)
	RGB 27, 22, 17
	RGB 11, 19,  5
	RGB  6,  9,  2
	RGB  4,  4,  4

; 0x2b: WINTER_FOLIAGE (Reserved preset)
	RGB 26, 23, 22
	RGB 15, 16, 13
	RGB  7,  9,  8
	RGB  4,  4,  4

; 0x2c: SNOW_GROUND (Reserved preset)
	RGB 30, 24, 23
	RGB 25, 23, 24
	RGB 15, 16, 21
	RGB  4,  4,  4

; 0x2d: ICE_SURFACE (Reserved preset)
	RGB 28, 24, 23
	RGB 18, 21, 24
	RGB  9, 12, 19
	RGB  4,  4,  4

; 0x2e: DESERT_SAND (Reserved preset)
	RGB 30, 23, 14
	RGB 26, 16,  5
	RGB 18,  9,  2
	RGB  4,  4,  4

; 0x2f: DESERT_ROCK (Reserved preset)
	RGB 29, 20, 12
	RGB 24, 10,  3
	RGB 14,  5,  1
	RGB  4,  4,  4

; 0x30: JUNGLE_CANOPY (Reserved preset)
	RGB 25, 23, 15
	RGB  9, 17,  4
	RGB  5,  8,  2
	RGB  4,  4,  4

; 0x31: JUNGLE_GROUND (Reserved preset)
	RGB 25, 21, 13
	RGB 16, 16,  3
	RGB  8,  8,  1
	RGB  4,  4,  4

; 0x32: TROPICAL_WATER (Reserved preset)
	RGB 27, 24, 21
	RGB  9, 21, 20
	RGB  5, 10, 14
	RGB  4,  4,  4

; 0x33: DEEP_OCEAN (Reserved preset)
	RGB 25, 22, 23
	RGB  9, 10, 19
	RGB  5,  3, 10
	RGB  4,  4,  4

; 0x34: MARSH_GROUND (Reserved preset)
	RGB 25, 21, 13
	RGB 17, 16,  4
	RGB  9,  8,  1
	RGB  4,  4,  4

; 0x35: VOLCANIC_ROCK (Reserved preset)
	RGB 25, 18, 17
	RGB 18, 10,  8
	RGB 11,  5,  4
	RGB  4,  4,  4

; 0x36: LAVA_SURFACE (Reserved preset)
	RGB 28, 18,  8
	RGB 30, 10,  0
	RGB 23,  2,  0
	RGB  4,  4,  4

; 0x37: ROCKY_CLIFF (Reserved preset)
	RGB 28, 22, 18
	RGB 21, 15, 10
	RGB 13,  8,  5
	RGB  4,  4,  4

; 0x38: SLATE_ROOF (Reserved preset)
	RGB 27, 23, 22
	RGB 16, 15, 19
	RGB 10,  8, 12
	RGB  4,  4,  4

; 0x39: TERRACOTTA_ROOF (Reserved preset)
	RGB 29, 21, 16
	RGB 25,  9,  2
	RGB 15,  4,  1
	RGB  4,  4,  4

; 0x3a: GOLD_ROOF (Reserved preset)
	RGB 30, 23, 14
	RGB 28, 17,  0
	RGB 18,  9,  0
	RGB  4,  4,  4

; 0x3b: WEATHER_RAIN_GROUND (Reserved preset)
	RGB 24, 19, 20
	RGB 15, 13, 15
	RGB  9,  7,  8
	RGB  4,  4,  4

; 0x3c: WEATHER_FOG_GROUND (Reserved preset)
	RGB 27, 23, 21
	RGB 23, 19, 18
	RGB 17, 14, 14
	RGB  4,  4,  4

; 0x3d: WEATHER_OVERCAST_GRASS (Reserved preset)
	RGB 25, 20, 17
	RGB 14, 16,  6
	RGB  7,  9,  3
	RGB  4,  4,  4

; 0x3e: WEATHER_STORM_WATER (Reserved preset)
	RGB 24, 19, 21
	RGB 10, 10, 16
	RGB  6,  4,  9
	RGB  4,  4,  4

; 0x3f: STREETLAMP_GLOW (Reserved preset)
	RGB 27, 20, 10
	RGB 30, 25,  6
	RGB 22, 13,  2
	RGB  4,  4,  4
