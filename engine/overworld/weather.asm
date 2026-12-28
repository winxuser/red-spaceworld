; Both regions advance on the shared software clock, regardless of the map.
; No stack access or calls while an alternate WRAM bank is selected.
; Entry: normal WRAM, main thread only.
; Returns D = current region's weather, E = last applied outdoor weather.
UpdateRegionalWeather::
	call WeatherClockSlot
	ld d, a
	begin_extended_wram 3
	ld a, [wWeatherLastSlot]
	ld e, a
	ld a, d
	ld [wWeatherLastSlot], a
	end_extended_wram

	ld a, e
	and a
	jr z, .initialize
	ld a, d
	sub e
	jr z, .read
	jr nc, .elapsed
	add WEATHER_SLOTS_PER_DAY ; handle midnight rollover
	jr .elapsed
.initialize
	xor a
.elapsed
	; Select climate weights by the current hour. Adjacent tables hold Nihon
	; then Ryuka. Each region has its own PRNG, condition and countdown.
	ld c, a
	ld a, [wRTCHours]
	ld de, WeatherNihonNight
	cp 6
	jr c, .advance
	cp 20
	jr nc, .advance
	ld de, WeatherNihonDay
.advance
	ld a, c
	push af
	ld hl, wWeatherNihon
	call WeatherAdvanceRegion
	pop af
	ld hl, WEATHER_TABLE_SIZE
	add hl, de
	ld d, h
	ld e, l
	ld hl, wWeatherRyuka
	call WeatherAdvanceRegion
.read
	ld a, [wCurMapGroup]
	ld hl, wWeatherNihon
	cp MAPGROUP_NIHON
	jr z, .readRegion
	ld hl, wWeatherRyuka
	cp MAPGROUP_REGION_2
	jr z, .readRegion
	ld d, WEATHER_CLEAR
	jr .readApplied
.readRegion
	begin_extended_wram 3
	ld d, [hl]
	ld a, [wWeatherApplied]
	ld e, a
	end_extended_wram
	jp ResolveLocalWeather
.readApplied
	begin_extended_wram 3
	ld a, [wWeatherApplied]
	ld e, a
	end_extended_wram
	ret

; Translate the regional front according to the current map's climate.
; D = regional weather, E = previously applied local weather.
; The clock/PRNG/countdown are unchanged by crossing a climate boundary.
ResolveLocalWeather:
IF DEF(_DEBUG)
	bit WEATHER_DEBUG_FORCED_BIT, d
	jr z, .natural
	res WEATHER_DEBUG_FORCED_BIT, d
	ret
.natural
ENDC
	ld a, d
	cp NUM_WEATHER_TYPES
	jr c, .valid
	ld d, WEATHER_CLEAR
	ret
.valid
	push de
	call GetWeatherClimate
	add a
	ld c, a
	ld b, 0
	ld hl, WeatherClimatePointers
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop de
	ld c, d
	ld b, 0
	add hl, bc
	ld d, [hl]
	ret

; Group-aware sparse map overrides, with a default for each region.
GetWeatherClimate:
	ld a, [wCurMapGroup]
	ld c, a
	ld a, [wCurMap]
	ld b, a
	ld hl, WeatherClimateOverrides
.search
	ld a, [hli]
	cp $ff
	jr z, .fallback
	cp c
	jr nz, .skip
	ld a, [hl]
	cp b
	jr nz, .skip
	inc hl
	ld a, [hl]
	ret
.skip
	inc hl
	inc hl
	jr .search
.fallback
	ld a, c
	cp MAPGROUP_REGION_2
	ld a, WEATHER_CLIMATE_TEMPERATE
	ret nz
	ld a, WEATHER_CLIMATE_TROPICAL
	ret

; Return a 1-based quarter-hour of the day. Read hour/minute atomically.
WeatherClockSlot:
	ldh a, [rIE]
	ld b, a
	xor a
	ldh [rIE], a
	ld a, [wRTCHours]
	ld d, a
	ld a, [wRTCMinutes]
	ld e, a
	ld a, b
	ldh [rIE], a
	ld a, d
	cp 24
	jr c, .hourValid
	xor a
.hourValid
	add a
	add a
	ld d, a
	ld a, e
	cp 60
	jr c, .minuteValid
	xor a
.minuteValid
	ld c, 0
.minuteLoop
	cp WEATHER_SLOT_MINUTES
	jr c, .slotReady
	sub WEATHER_SLOT_MINUTES
	inc c
	jr .minuteLoop
.slotReady
	ld a, d
	add c
	inc a
	ret

; HL = 3-byte region record, DE = climate weights, A = elapsed slots.
; Preserves DE. A zero countdown initializes the record.
; After a long menu/battle or clock adjustment, an expired event is rerolled
; once rather than replaying every missed weather event.
WeatherAdvanceRegion:
	push de
	push hl
	ld c, a
	begin_extended_wram 3
	inc hl
	ld a, [hl]
	sub c
	jr z, .roll
	jr c, .roll
	ld [hl], a
	end_extended_wram
	pop hl
	pop de
	ret
.roll
	inc hl
	ld c, [hl]
	dec hl
	dec hl
	ld h, [hl] ; previous front; original pointer is already on the stack
	end_extended_wram
	ld b, h ; B is reserved by the WRAM window for the interrupt mask
	ld a, c
	and a
	jr nz, .seeded
	ld b, $ff ; first event uses the unfiltered regional weights
	ldh a, [hRandomAdd]
	xor e ; separate the two regional sequences using distinct table addresses
	jr nz, .seeded
	inc a
.seeded
	call WeatherNextRandom
	ld c, a
	and WEATHER_TABLE_SIZE - 1
	ld l, a
	ld h, 0
	add hl, de
	ld d, [hl]
	; Resolve a weighted candidate through the previous front. Debug/initial
	; conditions outside the natural front enum bypass this filter once.
	ld a, b
	cp WEATHER_FRONT_TYPES
	jr nc, .frontReady
	add a
	ld l, a
	add a
	add l ; previous front * 6
	add d
	ld l, a
	ld h, 0
	ld de, WeatherFrontProgression
	add hl, de
	ld d, [hl]
.frontReady
	ld a, c
	call WeatherNextRandom
	ld e, a
	and 7
	add WEATHER_MIN_DURATION ; 2-9 slots (30-135 software minutes)
	ld c, a
	pop hl
	begin_extended_wram 3
	ld [hl], d
	inc hl
	ld [hl], c
	inc hl
	ld [hl], e
	end_extended_wram
	pop de
	ret

; Nonzero 8-bit Galois LFSR. Independent of battle/gameplay randomness.
WeatherNextRandom:
	srl a
	ret nc
	xor $b8
	ret

; Called after a fresh time/terrain/roof palette load. Never tint text slot 7.
; Normal bank on entry; no ROM0 growth and no changes to VRAM/attributes/OAM.
ApplyRegionalWeatherPalette::
	call UpdateRegionalWeather
	begin_extended_wram 3
	ld a, d
	ld [wWeatherApplied], a
	end_extended_wram
	ld a, d
	cp NUM_WEATHER_TYPES
	ret nc
	push af ; retain target weather for the visual transition after tinting
	and a
	jp z, .effectGraphics
IF DEF(_DEBUG)
	; The palette picker should display the exact selected preset.
	begin_extended_wram 2
	ld a, [W2_DebugPaletteActive]
	ld c, a
	end_extended_wram
	ld a, c
	and a
	jp nz, .effectGraphics
	ld a, d
ENDC
	dec a
	add a
	ld c, a
	ld b, 0
	ld hl, WeatherTintPointers
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, W2_BgPaletteData
	ld c, 7 * 4
.colorLoop
	push bc
	push hl ; tint table
	push de ; palette address
	begin_extended_wram 2
	ld a, [de]
	ld c, a
	inc de
	ld a, [de]
	ld d, a
	ld e, c
	end_extended_wram
	call WeatherTintColor
	pop hl ; palette address
	begin_extended_wram 2
	ld [hl], e
	inc hl
	ld [hl], d
	inc hl
	end_extended_wram
	ld d, h
	ld e, l
	pop hl
	pop bc
	dec c
	jr nz, .colorLoop
.effectGraphics
	pop af
	ld d, a
	farjp WeatherFinalizeVisuals

; HL = 3 x 32 packed RGB555 contributions, DE = original color.
; Returns DE = tinted color. Tables scale each channel separately.
WeatherTintColor:
	push hl
	ld a, e
	and $1f
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	ld c, a
	ld b, [hl]
	pop hl
	push bc ; packed red

	ld a, e
	rlca
	rlca
	rlca
	and 7
	ld c, a
	ld a, d
	and 3
	add a
	add a
	add a
	or c
	add a
	add 64
	ld c, a
	ld b, 0
	push hl
	add hl, bc
	ld a, [hli]
	ld c, a
	ld b, [hl]
	pop hl
	push bc ; packed green

	ld a, d
	srl a
	srl a
	and $1f
	add a
	add 128
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop bc
	ld a, e
	or c
	ld e, a
	ld a, d
	or b
	ld d, a
	pop bc
	ld a, e
	or c
	ld e, a
	ld a, d
	or b
	ld d, a
	ret

INCLUDE "data/weather/regional_climates.asm"
INCLUDE "data/weather/front_progression.asm"
INCLUDE "data/weather/climate_zones.asm"
INCLUDE "data/weather/palette_tints.asm"

IF DEF(_DEBUG)
; Cycle only the current region's weather for play-testing. The clock and
; other region keep their own state; the new condition expires normally.
DebugCycleRegionalWeather::
	call UpdateRegionalWeather
	ld a, [wCurMapGroup]
	ld hl, wWeatherNihon
	cp MAPGROUP_NIHON
	jr z, .cycle
	ld hl, wWeatherRyuka
	cp MAPGROUP_REGION_2
	ret nz
.cycle
	begin_extended_wram 3
	ld a, [hl]
	res WEATHER_DEBUG_FORCED_BIT, a
	inc a
	cp NUM_WEATHER_TYPES
	jr c, .valid
	xor a
.valid
	set WEATHER_DEBUG_FORCED_BIT, a
	ld [hli], a
	ld [hl], 9
	end_extended_wram
	ret
ENDC
