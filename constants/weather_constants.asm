; Regional climate state. One weather slot is 15 software-clock minutes.
DEF WEATHER_SLOT_MINUTES EQU 15
DEF WEATHER_SLOTS_PER_DAY EQU 96
DEF WEATHER_MIN_DURATION EQU 2
DEF WEATHER_TABLE_SIZE EQU 16
DEF WEATHER_REGION_SIZE EQU 3

	const_def
	const WEATHER_CLEAR
	const WEATHER_OVERCAST
	const WEATHER_LIGHT_RAIN
	const WEATHER_HEAVY_RAIN
	const WEATHER_THUNDERSTORM
	const WEATHER_FOG
	const WEATHER_SNOW
	const WEATHER_HEAVY_SNOW
	const WEATHER_SANDSTORM
DEF NUM_WEATHER_TYPES EQU const_value

; Weather sprites use an otherwise unused overworld tile in VRAM bank 1.
; Reserve the last four OAM entries for fishing rods, ledge shadows, etc.
DEF WEATHER_RAIN_TILE EQU $7f
DEF WEATHER_RAIN_OAM_ATTR EQU OAM_BANK1 | 5 ; existing neutral/emoji OBJ palette
DEF WEATHER_RAIN_LIGHT_COUNT EQU 8
DEF WEATHER_RAIN_HEAVY_COUNT EQU 16
DEF WEATHER_OAM_LIMIT EQU (OAM_COUNT - 4) * OBJ_SIZE

; Fog shares the weather OAM budget and neutral OBJ palette.
DEF WEATHER_FOG_TILE EQU $7e
DEF WEATHER_FOG_COUNT EQU 8
DEF WEATHER_FOG_FRAME_DIV EQU 3

; Single, restrained lightning pulse with a long randomized cooldown.
DEF WEATHER_LIGHTNING_MIN_WAIT EQU 384 ; 6.4 seconds at 60 FPS
DEF WEATHER_LIGHTNING_FRAMES EQU 3
