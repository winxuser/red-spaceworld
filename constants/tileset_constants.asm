; tileset ids
; Tilesets indexes (see data/tilesets/tileset_headers.asm)
	const_def
	const OVERWORLD    ; 0
	const REDS_HOUSE_1 ; 1
	const MART         ; 2
	const FOREST       ; 3
	const REDS_HOUSE_2 ; 4
	const DOJO         ; 5
	const POKECENTER   ; 6
	const GYM          ; 7
	const HOUSE        ; 8
	const FOREST_GATE  ; 9
	const MUSEUM       ; 10
	const UNDERGROUND  ; 11
	const GATE         ; 12
	const SHIP         ; 13
	const SHIP_PORT    ; 14
	const CEMETERY     ; 15
	const INTERIOR     ; 16
	const CAVERN       ; 17
	const LOBBY        ; 18
	const MANSION      ; 19
	const LAB          ; 20
	const CLUB         ; 21
	const FACILITY     ; 22
	const PLATEAU      ; 23
	const TRASHEDHOUSE
	const OLD_CITY_TS
	const WEST_CITY_TS
	const BIRDON_TS
	const FONT_TS
	const HIGH_TECH_TS
	const KANTO_TS
	const NORTH_CITY_TS
	const SOUTH_CITY_TS
	const TOWER
	const TRADITIONAL_HOUSE
DEF NUM_TILESETS EQU const_value

DEF MAP_TILESET_SIZE EQU $60 ; tiles

; Extended GBC tileset graphics.
DEF MAP_TILESET_BANK1_SIZE EQU $60
DEF MAP_TILESET_TOTAL_SIZE EQU MAP_TILESET_SIZE + MAP_TILESET_BANK1_SIZE

; Streetlight head graphics in VRAM bank 1. The night pair is source-only.
; Map metatiles use the day IDs in both lighting states.
DEF STREETLIGHT_DAY_TILE EQU $56
DEF STREETLIGHT_NIGHT_TILE EQU $5b
DEF STREETLIGHT_TILE_COUNT EQU 2
DEF STREETLIGHT_FRAME_BYTES EQU STREETLIGHT_TILE_COUNT tiles
DEF STREETLIGHT_ON_HOUR EQU 20
DEF STREETLIGHT_OFF_HOUR EQU 6
ASSERT STREETLIGHT_DAY_TILE + STREETLIGHT_TILE_COUNT <= STREETLIGHT_NIGHT_TILE
ASSERT STREETLIGHT_NIGHT_TILE + STREETLIGHT_TILE_COUNT <= MAP_TILESET_BANK1_SIZE
