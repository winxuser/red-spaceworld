; Palettes to be used by various maps.
; Each byte in map_palette_sets.asm refers to one of these palettes.

MapPalettes:
; 0x00: GAMEFREAK_GRAY
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 12, 12, 12
	RGB  0,  0,  0

; 0x01: OUTDOOR_GRAY (Ground Base, Path, Fences)
	RGB 28, 28, 27
	RGB 18, 18, 20
	RGB  9, 10, 12
	RGB  7,  7,  7

; 0x02: OUTDOOR_RED (Pokecenter Roofs & Red Accents)
	RGB 28, 28, 27
	RGB 31, 12, 12
	RGB 19,  4,  5
	RGB  7,  7,  7

; 0x03: OUTDOOR_GREEN (Main Grass)
	RGB 28, 28, 27
	RGB 10, 24,  6
	RGB  3, 13,  3
	RGB  7,  7,  7

; 0x04: OUTDOOR_BLUE (Water)
	RGB 28, 28, 27
	RGB  6, 18, 29
	RGB  1,  7, 18
	RGB  7,  7,  7

; 0x05: OUTDOOR_YELLOW (Flowers, Signs)
	RGB 28, 28, 27
	RGB 31, 24,  2
	RGB 19, 12,  0
	RGB  7,  7,  7

; 0x06: OUTDOOR_BROWN (Roof Shingles & Rocks)
	RGB 28, 28, 27
	RGB 24, 14,  4
	RGB 13,  5,  1
	RGB  7,  7,  7

; 0x07: OUTDOOR_ROOF (Trees & Canopies)
	RGB 28, 28, 27
	RGB  6, 20,  8
	RGB  1,  9,  4
	RGB  7,  7,  7

; 0x08: CRYS_TEXTBOX
	RGB 31,31,31
	RGB 31,31,31
	RGB 31,31,31
	RGB 0,0,0

; 0x09: INDOOR_GRAY
	RGB 30,28,26
	RGB 19,19,19
	RGB 13,13,13
	RGB 7,7,7

; 0x0a: INDOOR_RED
	RGB 30,28,26
	RGB 31,19,24
	RGB 30,10,6
	RGB 7,7,7

; 0x0b: INDOOR_GREEN
	RGB 30,28,26
	RGB 15,20,1
	RGB 9,13,0
	RGB 7,7,7

; 0x0c: INDOOR_BLUE
	RGB 30,28,26
	RGB 15,16,31
	RGB 9,9,31
	RGB 7,7,7

; 0x0d: INDOOR_YELLOW
	RGB 30,28,26
	RGB 31,31,7
	RGB 31,16,1
	RGB 7,7,7

; 0x0e: INDOOR_BROWN
	RGB 30,28,26
	RGB 21,17,7
	RGB 16,13,3
	RGB 7,7,7

; 0x0f: INDOOR_LIGHT_BLUE
	RGB 30,28,26
	RGB 17,19,31
	RGB 14,16,31
	RGB 7,7,7

; 0x10: MAP_PALETTE_10
	RGB 27,31,27
	RGB 31,14,28
	RGB 31,5,21
	RGB 7,7,7

; 0x11: MAP_PALETTE_11
	RGB 27,31,27
	RGB 24,14,31
	RGB 13,7,21
	RGB 7,7,7

; 0x12: MAP_PALETTE_12
	RGB 27,31,27
	RGB 31,19,0
	RGB 27,10,5
	RGB 7,7,7

; 0x13: MAP_PALETTE_13
	RGB 27,31,27
	RGB 22,20,10
	RGB 17,14,3
	RGB 7,7,7

; 0x14: MAP_PALETTE_14
	RGB 27,31,27
	RGB 25,25,0
	RGB 20,17,8
	RGB 7,7,7

; 0x15: MAP_PALETTE_15
	RGB 27,31,27
	RGB 14,17,31
	RGB 7,11,15
	RGB 7,7,7

; 0x16: MAP_PALETTE_16
	RGB 27,31,27
	RGB 15,10,31
	RGB 7,5,15
	RGB 7,7,7

; 0x17: CAVE_GRAY
	RGB 15,14,24
	RGB 11,11,19
	RGB 7,7,12
	RGB 0,0,0

; 0x18: CAVE_RED
	RGB 15,14,24
	RGB 14,7,17
	RGB 13,0,8
	RGB 0,0,0

; 0x19: CAVE_GREEN
	RGB 15,14,24
	RGB 8,13,19
	RGB 0,11,13
	RGB 0,0,0

; 0x1a: CAVE_BLUE
	RGB 15,14,24
	RGB 5,5,17
	RGB 3,3,10
	RGB 0,0,0

; 0x1b: CAVE_YELLOW
	RGB 30,30,11
	RGB 16,14,18
	RGB 16,14,10
	RGB 0,0,0

; 0x1c: CAVE_BROWN
	RGB 15,14,24
	RGB 12,9,15
	RGB 8,4,5
	RGB 0,0,0

; 0x1d: CAVE_LIGHT_BLUE
	RGB 15,14,24
	RGB 13,12,23
	RGB 11,9,20
	RGB 0,0,0

; 0x1e: BENCH_GUY_PAL
	RGB 31,19,10
	RGB 31,19,24
	RGB 30,10,6
	RGB 7,7,7

; 0x1f: PC_POKEBALL_PAL
	RGB 31,31,31
	RGB 31,19,10
	RGB 30,10,6
	RGB 0,0,0

; 0x20: FOREST_ROCKS
	RGB 22,31,10
	RGB 24,18,7
	RGB 20,15,3
	RGB 7,7,7

; 0x21: FOREST_TREES
	RGB 22,31,10
	RGB 20,31,14
	RGB 11,23,5
	RGB 7,7,7

; 0x22: ALT_TEXTBOX_PAL
	RGB 31,31,31
	RGB 21,21,21
	RGB 13,13,13
	RGB 0,0,0

; 0x23: INDOOR_PURPLE
	RGB 30,28,26
	RGB 25,22,31
	RGB 18,12,31
	RGB 7,7,7

; 0x24: OUTDOOR_PINK (Reserved for a separate flower assignment)
	RGB 28, 28, 27
	RGB 31, 17, 22
	RGB 21,  7, 12
	RGB  7,  7,  7

; 0x25: OUTDOOR_VIOLET_FLOWERS (Reserved preset)
	RGB 28, 28, 27
	RGB 27, 15, 31
	RGB 15,  6, 23
	RGB  7,  7,  7

; 0x26: OUTDOOR_WHITE_FLOWERS (Reserved preset)
	RGB 28, 28, 27
	RGB 31, 31, 30
	RGB 24, 24, 19
	RGB  7,  7,  7

; 0x27: AUTUMN_AMBER_LEAVES (Reserved preset)
	RGB 28, 25, 19
	RGB 29, 20,  5
	RGB 16,  9,  2
	RGB  7,  7,  7

; 0x28: AUTUMN_RED_LEAVES (Reserved preset)
	RGB 29, 25, 21
	RGB 29, 11,  5
	RGB 17,  5,  3
	RGB  7,  7,  7

; 0x29: SPRING_GRASS (Reserved preset)
	RGB 27, 29, 24
	RGB 18, 29,  8
	RGB  8, 17,  4
	RGB  7,  7,  7

; 0x2a: SUMMER_GRASS (Reserved preset)
	RGB 28, 28, 24
	RGB  9, 24,  9
	RGB  3, 12,  5
	RGB  7,  7,  7

; 0x2b: WINTER_FOLIAGE (Reserved preset)
	RGB 27, 29, 30
	RGB 13, 21, 18
	RGB  5, 12, 12
	RGB  7,  7,  7

; 0x2c: SNOW_GROUND (Reserved preset)
	RGB 31, 31, 31
	RGB 25, 29, 31
	RGB 14, 20, 26
	RGB  7,  7,  7

; 0x2d: ICE_SURFACE (Reserved preset)
	RGB 29, 31, 31
	RGB 17, 27, 31
	RGB  7, 15, 24
	RGB  7,  7,  7

; 0x2e: DESERT_SAND (Reserved preset)
	RGB 31, 29, 20
	RGB 27, 20,  9
	RGB 17, 12,  5
	RGB  7,  7,  7

; 0x2f: DESERT_ROCK (Reserved preset)
	RGB 30, 26, 17
	RGB 24, 14,  6
	RGB 13,  7,  3
	RGB  7,  7,  7

; 0x30: JUNGLE_CANOPY (Reserved preset)
	RGB 25, 29, 21
	RGB  6, 22,  7
	RGB  2, 11,  5
	RGB  7,  7,  7

; 0x31: JUNGLE_GROUND (Reserved preset)
	RGB 26, 27, 19
	RGB 15, 20,  6
	RGB  6, 11,  3
	RGB  7,  7,  7

; 0x32: TROPICAL_WATER (Reserved preset)
	RGB 28, 31, 29
	RGB  7, 26, 26
	RGB  2, 13, 18
	RGB  7,  7,  7

; 0x33: DEEP_OCEAN (Reserved preset)
	RGB 25, 28, 31
	RGB  6, 13, 25
	RGB  2,  5, 14
	RGB  7,  7,  7

; 0x34: MARSH_GROUND (Reserved preset)
	RGB 25, 27, 19
	RGB 16, 20,  7
	RGB  7, 10,  3
	RGB  7,  7,  7

; 0x35: VOLCANIC_ROCK (Reserved preset)
	RGB 25, 24, 24
	RGB 17, 13, 12
	RGB  9,  7,  7
	RGB  7,  7,  7

; 0x36: LAVA_SURFACE (Reserved preset)
	RGB 29, 23, 13
	RGB 31, 13,  1
	RGB 23,  4,  0
	RGB  7,  7,  7

; 0x37: ROCKY_CLIFF (Reserved preset)
	RGB 29, 28, 25
	RGB 21, 19, 15
	RGB 12, 10,  8
	RGB  7,  7,  7

; 0x38: SLATE_ROOF (Reserved preset)
	RGB 28, 29, 30
	RGB 15, 19, 25
	RGB  8, 11, 16
	RGB  7,  7,  7

; 0x39: TERRACOTTA_ROOF (Reserved preset)
	RGB 30, 27, 23
	RGB 25, 12,  5
	RGB 14,  6,  3
	RGB  7,  7,  7

; 0x3a: GOLD_ROOF (Reserved preset)
	RGB 31, 29, 20
	RGB 29, 22,  3
	RGB 17, 12,  1
	RGB  7,  7,  7

; 0x3b: WEATHER_RAIN_GROUND (Reserved preset)
	RGB 24, 25, 27
	RGB 14, 17, 20
	RGB  7,  9, 12
	RGB  7,  7,  7

; 0x3c: WEATHER_FOG_GROUND (Reserved preset)
	RGB 28, 29, 29
	RGB 23, 24, 24
	RGB 16, 17, 18
	RGB  7,  7,  7

; 0x3d: WEATHER_OVERCAST_GRASS (Reserved preset)
	RGB 25, 26, 24
	RGB 12, 20, 10
	RGB  5, 12,  6
	RGB  7,  7,  7

; 0x3e: WEATHER_STORM_WATER (Reserved preset)
	RGB 24, 25, 29
	RGB  8, 14, 22
	RGB  3,  6, 13
	RGB  7,  7,  7

; 0x3f: STREETLAMP_GLOW (Reserved preset)
	RGB 28, 26, 15
	RGB 31, 26,  7
	RGB 23, 14,  3
	RGB  7,  7,  7
