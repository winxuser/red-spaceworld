; Keep the expanded tables and their loader together in an MBC5 ROM bank.
PUSHS
SECTION "Overworld Time Palettes", ROMX, BANK[$46]

INCLUDE "color/data/map_palettes.asm"
ASSERT @ - MapPalettes == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_morning.asm"
ASSERT @ - MapPalettesMorning == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_night.asm"
ASSERT @ - MapPalettesNight == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_afternoon.asm"
ASSERT @ - MapPalettesAfternoon == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_midnight.asm"
ASSERT @ - MapPalettesMidnight == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_late_night.asm"
ASSERT @ - MapPalettesLateNight == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_dawn.asm"
ASSERT @ - MapPalettesDawn == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_sunrise.asm"
ASSERT @ - MapPalettesSunrise == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_midday.asm"
ASSERT @ - MapPalettesMidday == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_late_day.asm"
ASSERT @ - MapPalettesLateDay == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_sunset.asm"
ASSERT @ - MapPalettesSunset == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palettes_dusk.asm"
ASSERT @ - MapPalettesDusk == NUM_MAP_PALETTE_IDS * 8
INCLUDE "color/data/map_palette_sets.asm"
INCLUDE "color/data/overworld_palette_profiles.asm"
INCLUDE "color/data/map_palette_assignments.asm"
INCLUDE "color/data/roofpalettes.asm"
INCLUDE "color/data/roofpalettes_morning.asm"
INCLUDE "color/data/roofpalettes_night.asm"
INCLUDE "color/data/roofpalettes_afternoon.asm"
INCLUDE "color/data/roofpalettes_midnight.asm"
INCLUDE "color/data/roofpalettes_late_night.asm"
INCLUDE "color/data/roofpalettes_dawn.asm"
INCLUDE "color/data/roofpalettes_sunrise.asm"
INCLUDE "color/data/roofpalettes_midday.asm"
INCLUDE "color/data/roofpalettes_late_day.asm"
INCLUDE "color/data/roofpalettes_sunset.asm"
INCLUDE "color/data/roofpalettes_dusk.asm"

DEF TIME_STAGE_DAY EQU 0
DEF TIME_STAGE_MORNING EQU 1
DEF TIME_STAGE_NIGHT EQU 2
DEF TIME_STAGE_AFTERNOON EQU 3
DEF TIME_STAGE_MIDNIGHT EQU 4
DEF TIME_STAGE_LATE_NIGHT EQU 5
DEF TIME_STAGE_DAWN EQU 6
DEF TIME_STAGE_SUNRISE EQU 7
DEF TIME_STAGE_MIDDAY EQU 8
DEF TIME_STAGE_LATE_DAY EQU 9
DEF TIME_STAGE_SUNSET EQU 10
DEF TIME_STAGE_DUSK EQU 11
DEF NUM_TIME_STAGES EQU 12

; One entry per two-hour interval; preserve the existing four stage IDs.
TimeOfDayStagesByTwoHours:
	db TIME_STAGE_MIDNIGHT ; 00:00-01:59
	db TIME_STAGE_LATE_NIGHT ; 02:00-03:59
	db TIME_STAGE_DAWN ; 04:00-05:59
	db TIME_STAGE_SUNRISE ; 06:00-07:59
	db TIME_STAGE_MORNING ; 08:00-09:59
	db TIME_STAGE_DAY ; 10:00-11:59
	db TIME_STAGE_MIDDAY ; 12:00-13:59
	db TIME_STAGE_LATE_DAY ; 14:00-15:59
	db TIME_STAGE_AFTERNOON ; 16:00-17:59
	db TIME_STAGE_SUNSET ; 18:00-19:59
	db TIME_STAGE_DUSK ; 20:00-21:59
	db TIME_STAGE_NIGHT ; 22:00-23:59
	ASSERT @ - TimeOfDayStagesByTwoHours == 12

TimeMapPalettePointers:
	table_width 2, TimeMapPalettePointers
	dw MapPalettes ; TIME_STAGE_DAY
	dw MapPalettesMorning ; TIME_STAGE_MORNING
	dw MapPalettesNight ; TIME_STAGE_NIGHT
	dw MapPalettesAfternoon ; TIME_STAGE_AFTERNOON
	dw MapPalettesMidnight ; TIME_STAGE_MIDNIGHT
	dw MapPalettesLateNight ; TIME_STAGE_LATE_NIGHT
	dw MapPalettesDawn ; TIME_STAGE_DAWN
	dw MapPalettesSunrise ; TIME_STAGE_SUNRISE
	dw MapPalettesMidday ; TIME_STAGE_MIDDAY
	dw MapPalettesLateDay ; TIME_STAGE_LATE_DAY
	dw MapPalettesSunset ; TIME_STAGE_SUNSET
	dw MapPalettesDusk ; TIME_STAGE_DUSK
	assert_table_length NUM_TIME_STAGES

TimeRoofPointers:
	table_width 2, TimeRoofPointers
	dw RoofPalettes ; TIME_STAGE_DAY
	dw RoofPalettesMorning ; TIME_STAGE_MORNING
	dw RoofPalettesNight ; TIME_STAGE_NIGHT
	dw RoofPalettesAfternoon ; TIME_STAGE_AFTERNOON
	dw RoofPalettesMidnight ; TIME_STAGE_MIDNIGHT
	dw RoofPalettesLateNight ; TIME_STAGE_LATE_NIGHT
	dw RoofPalettesDawn ; TIME_STAGE_DAWN
	dw RoofPalettesSunrise ; TIME_STAGE_SUNRISE
	dw RoofPalettesMidday ; TIME_STAGE_MIDDAY
	dw RoofPalettesLateDay ; TIME_STAGE_LATE_DAY
	dw RoofPalettesSunset ; TIME_STAGE_SUNSET
	dw RoofPalettesDusk ; TIME_STAGE_DUSK
	assert_table_length NUM_TIME_STAGES

TimeRegion2RoofPointers:
	table_width 2, TimeRegion2RoofPointers
	dw Region2RoofPalettes ; TIME_STAGE_DAY
	dw Region2RoofPalettesMorning ; TIME_STAGE_MORNING
	dw Region2RoofPalettesNight ; TIME_STAGE_NIGHT
	dw Region2RoofPalettesAfternoon ; TIME_STAGE_AFTERNOON
	dw Region2RoofPalettesMidnight ; TIME_STAGE_MIDNIGHT
	dw Region2RoofPalettesLateNight ; TIME_STAGE_LATE_NIGHT
	dw Region2RoofPalettesDawn ; TIME_STAGE_DAWN
	dw Region2RoofPalettesSunrise ; TIME_STAGE_SUNRISE
	dw Region2RoofPalettesMidday ; TIME_STAGE_MIDDAY
	dw Region2RoofPalettesLateDay ; TIME_STAGE_LATE_DAY
	dw Region2RoofPalettesSunset ; TIME_STAGE_SUNSET
	dw Region2RoofPalettesDusk ; TIME_STAGE_DUSK
	assert_table_length NUM_TIME_STAGES

DEF TILESET_SIZE EQU $60

; Load colors for new map and tile placement
LoadTilesetPalette::
	push bc
	push de
	push hl
	ldh a, [rWBK]
	ld d, a
	xor a
	ldh [rWBK], a
	ld a, [wCurMapTileset] ; WRAM bank 1
	ld b, a
	call GetTimeOfDayStage
	ld [wLastTimeOfDayStage], a
	ld e, a ; Snapshot the stage for terrain and roofs.
	ld a, $02
	ldh [rWBK], a
	push de ; Previous WRAM bank and clock stage.

	ld a, 1
	ld [W2_TileBasedPalettes], a
	xor a
	ld [wWeatherRenderType], a ; indoor/clear palettes leave weather disabled
	ld [wWeatherLightningFlash], a
	ld [wWeatherLightningTimer], a
	ld [wWeatherLightningTimer + 1], a

	ld a, b ; Get wCurMapTileset
	push af

	; Resolve the palette table once for all eight hardware BG palettes.
	cp FOREST
	jr z, .forestStage
	call IsTimedOutdoorTileset
	ld a, TIME_STAGE_DAY
	jr nz, .selectPalette
	ld a, e
	jr .selectPalette
.forestStage
	ld a, TIME_STAGE_NIGHT
.selectPalette
	call GetTimeMapPaletteTable
	push hl

	ld a, b
	ld hl, MapPaletteSets
	ld b, 0
	ld c, a
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld d, a
	ld hl, W2_BgPaletteData ; palette data to be copied to wram at hl
	ld b, $08
.nextPalette
	ld c, $08
	ld a, [de] ; source palette ID, not a hardware attribute
	inc de
IF DEF(_DEBUG)
	push af
	ld a, [W2_DebugPaletteActive]
	and a
	jr z, .useConfiguredID
	ld a, 8
	sub b ; hardware slot = 8 - countdown
	ld c, a
	ld a, [W2_DebugPaletteSlot]
	cp c
	jr nz, .useConfiguredID
	pop af
	ld a, [W2_DebugPaletteID]
	jr .resolvedID
.useConfiguredID
	pop af
.resolvedID
	ld c, 8
ENDC
	cp NUM_MAP_PALETTE_IDS
	jr c, .validID
	ld a, OUTDOOR_GRAY
.validID
	push de
	ld d, 0
	ld e, a
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	push hl

	; Stack: destination, next palette index, selected table, tileset, bank/stage.
	ld hl, sp + 4
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	ld d, h
	ld e, l ; de now points to map's palette data
	pop hl
.nextColor
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .nextColor
	pop de
	dec b
	jp nz, .nextPalette

	; Start copying palette assignments
	pop hl ; Discard selected time palette table.
	pop af ; Retrieve wCurMapTileset
	ld hl, MapPaletteAssignments
	ld b, 0
	ld c, a
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld d, a
	ld hl, W2_TilesetPaletteMap
	ld b, TILESET_SIZE
.copyLoop
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, .copyLoop

	; Set the remaining values to 7 for text
	ld b, $100 - TILESET_SIZE
	ld a, 7
.fillLoop
	ld [hli], a
	dec b
	jr nz, .fillLoop

	; Read both map identifiers from WRAM bank 1.
	xor a
	ldh [rWBK], a
	ld a, [wCurMap]
	ld b, a
	ld a, [wCurMapGroup]
	ld c, a
	ld a, 2
	ldh [rWBK], a

	; Nihon-specific map palette overrides.
	ld a, c
	cp MAPGROUP_NIHON
	jr nz, .notCeladonRoof

	; Check for celadon mart roof (make the "outside" blue)
	ld a, b
	cp CELADON_MART_ROOF
	jr nz, .notCeladonRoof
	ld a, PAL_BG_WATER
	ld hl, W2_TilesetPaletteMap + $4b
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
.notCeladonRoof
	; Check for celadon 1st floor (change bench color from blue to yellow)
	ld a, c
	cp MAPGROUP_NIHON
	jr nz, .notCeladon1st
	ld a, b
	cp CELADON_MART_1F
	jr nz, .notCeladon1st
	ld hl, W2_TilesetPaletteMap + $07
	ld a, PAL_BG_YELLOW
	ld [hli], a
	ld [hli], a
	ld l, $17
	ld [hli], a
	ld [hli], a
.notCeladon1st

; Retrieve former WRAM bank and snapshotted stage.
	pop de

	xor a
	ldh [rWBK], a
	ld a, [wCurMapTileset]
	ld c, a

	ld a, d
	ldh [rWBK], a

	; Load town roof palettes only for supported outdoor tilesets.
	ld a, c
	call IsTimedOutdoorTileset
	call z, LoadSelectedTownRoofPalette

	; Weather runs only on timed outdoor tilesets after the roof is loaded.
	; Its bank access windows require the normal stack bank.
	ldh a, [rWBK]
	and 7
	cp 2
	jr nc, .weatherDone
	ld a, [wCurMapTileset]
	call IsTimedOutdoorTileset
	jr nz, .weatherDone
	; Reload the lamp frame on clock changes and when restoring menus.
	farcall RefreshStreetlightGraphics
	farcall ApplyRegionalWeatherPalette
.weatherDone
	pop hl
	pop de
	pop bc
	ret

; Return Z for tilesets that follow the clock. Preserve all registers.
IsTimedOutdoorTileset:
	and a ; OVERWORLD
	ret z
	cp PLATEAU
	ret z
	cp OLD_CITY_TS
	ret z
	cp WEST_CITY_TS
	ret z
	cp BIRDON_TS
	ret z
	cp FONT_TS
	ret z
	cp HIGH_TECH_TS
	ret z
	cp KANTO_TS
	ret z
	cp NORTH_CITY_TS
	ret z
	cp SOUTH_CITY_TS
	ret

	; Gameplay queries share this exact outdoor tileset policy.
GetTimedOutdoorWeather::
	ld a, [wCurMapTileset]
	call IsTimedOutdoorTileset
	jr z, .outdoor
	ld d, WEATHER_CLEAR
	ret
.outdoor
	farjp UpdateRegionalWeather

; A = visual time stage. HL = pointer to RGB555 map palette table.
GetTimeMapPaletteTable:
	add a
	ld e, a
	ld d, 0
	ld hl, TimeMapPalettePointers
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

; Only the standard OUTDOOR_ROOF source ID requests the town-specific
; overlay. A custom slot-6 source must retain its own four colors.
; C = tileset, E = raw clock stage.
LoadSelectedTownRoofPalette:
IF DEF(_DEBUG)
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	ld a, [W2_DebugPaletteActive]
	and a
	jr z, .restoreDebugBank
	ld a, [W2_DebugPaletteSlot]
	cp PAL_BG_ROOF
	jr nz, .restoreDebugBank
	ld a, b
	ldh [rWBK], a
	ret
.restoreDebugBank
	ld a, b
	ldh [rWBK], a
ENDC
	ld b, 0
	ld hl, MapPaletteSets
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld bc, PAL_BG_ROOF
	add hl, bc
	ld a, [hl]
	cp OUTDOOR_ROOF
	ret nz
	jp LoadTownPalette

; Towns share a tileset but have individual roof colors.
; E = same raw time stage used for terrain.
LoadTownPalette:
	ldh a, [rWBK]
	ld b, a
	xor a
	ldh [rWBK], a
	ld a, [wCurMap]
	ld c, a
	ld a, [wCurMapGroup]
	cp MAPGROUP_NIHON
	jr z, .nihon
	cp MAPGROUP_REGION_2
	jr nz, .restore

	; Do not index missing or indoor roof entries.
	ld a, c
	cp FIRST_REGION2_INDOOR_MAP
	jr nc, .restore
	ld hl, TimeRegion2RoofPointers
	jr .select
.nihon
	ld a, c
	cp FIRST_INDOOR_MAP
	jr nc, .restore
	ld hl, TimeRoofPointers

.select
	ld a, e
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a

	; The map ID is a full byte; use a 16-bit offset.
	ld e, c
	ld d, 0
	sla e
	rl d
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a

	ld a, 2
	ldh [rWBK], a
	ld a, c
	ld [W2_TownMapLoaded], a
	ld de, W2_BgPaletteData + $32
	ld c, 4
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy
.restore
	ld a, b
	ldh [rWBK], a
	ret

; Read the existing software clock. Preserve BC, DE, HL and WRAM bank.
GetTimeOfDayStage::
	push bc
	push hl
	ldh a, [rWBK]
	ld b, a
	xor a
	ldh [rWBK], a
	ld a, [wRTCHours]
	ld c, a
	ld a, b
	ldh [rWBK], a

	ld a, c
	cp 24
	jr c, .validHour
	xor a
.validHour
	srl a
	ld c, a
	ld b, 0
	ld hl, TimeOfDayStagesByTwoHours
	add hl, bc
	ld a, [hl]
	pop hl
	pop bc
	ret

CheckOverworldTimeOfDay::
	push af
	push bc
	push de
	push hl
	ldh a, [rWBK]
	push af

	; Overworld callers run with WRAM bank 1 selected.
	and 7
	cp 2
	jr nc, .done

	; Advance both regions even on indoor maps. DE contains current/applied weather.
	farcall UpdateRegionalWeather
	call GetTimeOfDayStage
	ld b, a
	ld a, [wLastTimeOfDayStage]
	cp b
	ld a, b
	ld [wLastTimeOfDayStage], a
	jr nz, .refresh
	ld a, d
	cp e
	jr z, .tickWeather
.refresh
	; Indoors and the permanently dark forest do not change lighting.
	ld a, [wCurMapTileset]
	call IsTimedOutdoorTileset
	jr nz, .done

	ld a, 1
	ld [wTimeOfDayPalettesNeedUpdate], a

	; Use the same working palette refresh path as the four-stage system.
	ld b, SET_PAL_OVERWORLD
	call RunPaletteCommand

	xor a
	ld [wTimeOfDayPalettesNeedUpdate], a

.tickWeather
	; Once per normal overworld loop, not from VBlank or a menu.
	ld a, [wCurMapTileset]
	call IsTimedOutdoorTileset
	jr nz, .done
	ld a, [wDefaultPaletteCommand]
	cp SET_PAL_OVERWORLD
	jr nz, .done
	farcall WeatherTickVisualTransition
.done
	pop af
	ldh [rWBK], a
	pop hl
	pop de
	pop bc
	pop af
	ret

IF DEF(_DEBUG)
INCLUDE "engine/debug/overworld_clock.asm"
INCLUDE "engine/debug/overworld_palette_picker.asm"
ENDC

POPS
