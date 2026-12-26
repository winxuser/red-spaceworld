; Sunrise overworld colors (RGB555). Edit independently of the other time periods.
; Palettes to be used by various maps.
; Each byte in map_palette_sets.asm refers to one of these palettes.

MapPalettesSunrise:
; 0x00: GAMEFREAK_GRAY
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 12, 12, 12
	RGB  0,  0,  0

; 0x01: OUTDOOR_GRAY (Ground Base, Path, Fences)
	RGB 29, 25, 21
	RGB 20, 17, 17
	RGB 13, 11, 12
	RGB  6,  6,  6

; 0x02: OUTDOOR_RED (Pokecenter Roofs & Red Accents)
	RGB 29, 25, 21
	RGB 30, 13, 14
	RGB 21,  5,  5
	RGB  6,  6,  6

; 0x03: OUTDOOR_GREEN (Main Grass)
	RGB 29, 25, 21
	RGB 13, 20,  7
	RGB  5, 12,  3
	RGB  6,  6,  6

; 0x04: OUTDOOR_BLUE (Water)
	RGB 29, 25, 21
	RGB 11, 16, 25
	RGB  4,  7, 15
	RGB  6,  6,  6

; 0x05: OUTDOOR_YELLOW (Flowers, Signs)
	RGB 31, 28, 19
	RGB 30, 23,  7
	RGB 21, 13,  1
	RGB  6,  6,  6

; 0x06: OUTDOOR_BROWN (Roof Shingles & Rocks)
	RGB 29, 25, 21
	RGB 24, 14,  6
	RGB 15,  6,  2
	RGB  6,  6,  6

; 0x07: OUTDOOR_ROOF (Trees & Canopies)
	RGB 29, 25, 21
	RGB 11, 18, 10
	RGB  6,  9,  6
	RGB  6,  6,  6

; 0x08: CRYS_TEXTBOX
	RGB 29, 29, 30
	RGB 28, 28, 29
	RGB 27, 27, 28
	RGB  0,  0,  0

; 0x09: INDOOR_GRAY
	RGB 28, 27, 26
	RGB 18, 17, 16
	RGB 12, 11, 11
	RGB  6,  6,  6

; 0x0a: INDOOR_RED
	RGB 25, 24, 23
	RGB 24, 15, 17
	RGB 21,  9,  5
	RGB  6,  6,  6

; 0x0b: INDOOR_GREEN
	RGB 28, 27, 26
	RGB 16, 19,  6
	RGB 10, 13,  3
	RGB  6,  6,  6

; 0x0c: INDOOR_BLUE
	RGB 28, 27, 26
	RGB 16, 17, 28
	RGB 10, 10, 28
	RGB  6,  6,  6

; 0x0d: INDOOR_YELLOW
	RGB 28, 27, 26
	RGB 25, 25, 11
	RGB 24, 15,  6
	RGB  6,  6,  6

; 0x0e: INDOOR_BROWN
	RGB 28, 27, 26
	RGB 19, 15,  9
	RGB 14, 12,  6
	RGB  6,  6,  6

; 0x0f: INDOOR_LIGHT_BLUE
	RGB 28, 27, 26
	RGB 18, 19, 28
	RGB 15, 17, 28
	RGB  6,  6,  6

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
	RGB 29, 25, 21
	RGB 30, 17, 21
	RGB 22,  8, 13
	RGB  6,  6,  6

; 0x25: OUTDOOR_VIOLET_FLOWERS (Reserved preset)
	RGB 29, 25, 22
	RGB 28, 14, 26
	RGB 17,  5, 19
	RGB  6,  6,  6

; 0x26: OUTDOOR_WHITE_FLOWERS (Reserved preset)
	RGB 29, 25, 22
	RGB 31, 28, 25
	RGB 25, 22, 15
	RGB  6,  6,  6

; 0x27: AUTUMN_AMBER_LEAVES (Reserved preset)
	RGB 29, 23, 14
	RGB 30, 18,  2
	RGB 18,  8,  0
	RGB  6,  6,  6

; 0x28: AUTUMN_RED_LEAVES (Reserved preset)
	RGB 30, 23, 16
	RGB 30, 10,  2
	RGB 18,  4,  0
	RGB  6,  6,  6

; 0x29: SPRING_GRASS (Reserved preset)
	RGB 28, 26, 19
	RGB 20, 26,  5
	RGB 10, 16,  1
	RGB  6,  6,  6

; 0x2a: SUMMER_GRASS (Reserved preset)
	RGB 29, 25, 19
	RGB 11, 22,  6
	RGB  5, 11,  2
	RGB  6,  6,  6

; 0x2b: WINTER_FOLIAGE (Reserved preset)
	RGB 28, 26, 24
	RGB 15, 19, 14
	RGB  7, 11,  9
	RGB  6,  6,  6

; 0x2c: SNOW_GROUND (Reserved preset)
	RGB 31, 28, 25
	RGB 26, 26, 26
	RGB 16, 18, 22
	RGB  6,  6,  6

; 0x2d: ICE_SURFACE (Reserved preset)
	RGB 30, 28, 25
	RGB 19, 25, 26
	RGB  9, 14, 20
	RGB  6,  6,  6

; 0x2e: DESERT_SAND (Reserved preset)
	RGB 31, 26, 15
	RGB 28, 18,  6
	RGB 18, 11,  2
	RGB  6,  6,  6

; 0x2f: DESERT_ROCK (Reserved preset)
	RGB 31, 23, 12
	RGB 25, 13,  3
	RGB 15,  6,  0
	RGB  6,  6,  6

; 0x30: JUNGLE_CANOPY (Reserved preset)
	RGB 26, 26, 16
	RGB  9, 20,  4
	RGB  4, 10,  2
	RGB  6,  6,  6

; 0x31: JUNGLE_GROUND (Reserved preset)
	RGB 27, 24, 14
	RGB 17, 18,  3
	RGB  8, 10,  0
	RGB  6,  6,  6

; 0x32: TROPICAL_WATER (Reserved preset)
	RGB 29, 28, 23
	RGB  9, 24, 21
	RGB  4, 12, 14
	RGB  6,  6,  6

; 0x33: DEEP_OCEAN (Reserved preset)
	RGB 26, 25, 25
	RGB  9, 12, 20
	RGB  4,  4, 11
	RGB  6,  6,  6

; 0x34: MARSH_GROUND (Reserved preset)
	RGB 26, 24, 14
	RGB 18, 18,  4
	RGB  9,  9,  0
	RGB  6,  6,  6

; 0x35: VOLCANIC_ROCK (Reserved preset)
	RGB 26, 22, 19
	RGB 19, 12,  8
	RGB 11,  6,  4
	RGB  6,  6,  6

; 0x36: LAVA_SURFACE (Reserved preset)
	RGB 30, 21,  9
	RGB 31, 12,  0
	RGB 24,  4,  0
	RGB  6,  6,  6

; 0x37: ROCKY_CLIFF (Reserved preset)
	RGB 30, 25, 20
	RGB 22, 17, 11
	RGB 14,  9,  5
	RGB  6,  6,  6

; 0x38: SLATE_ROOF (Reserved preset)
	RGB 29, 26, 24
	RGB 17, 17, 20
	RGB 10, 10, 13
	RGB  6,  6,  6

; 0x39: TERRACOTTA_ROOF (Reserved preset)
	RGB 31, 24, 18
	RGB 26, 11,  2
	RGB 16,  5,  0
	RGB  6,  6,  6

; 0x3a: GOLD_ROOF (Reserved preset)
	RGB 31, 26, 15
	RGB 30, 20,  0
	RGB 18, 11,  0
	RGB  6,  6,  6

; 0x3b: WEATHER_RAIN_GROUND (Reserved preset)
	RGB 25, 23, 22
	RGB 16, 15, 16
	RGB  9,  8,  9
	RGB  6,  6,  6

; 0x3c: WEATHER_FOG_GROUND (Reserved preset)
	RGB 29, 26, 23
	RGB 24, 22, 19
	RGB 18, 16, 14
	RGB  6,  6,  6

; 0x3d: WEATHER_OVERCAST_GRASS (Reserved preset)
	RGB 26, 23, 19
	RGB 14, 18,  6
	RGB  7, 11,  3
	RGB  6,  6,  6

; 0x3e: WEATHER_STORM_WATER (Reserved preset)
	RGB 25, 23, 23
	RGB 10, 13, 17
	RGB  5,  5, 10
	RGB  6,  6,  6

; 0x3f: STREETLAMP_GLOW (Reserved preset)
	RGB 29, 23, 11
	RGB 31, 25,  7
	RGB 23, 14,  3
	RGB  6,  6,  6
