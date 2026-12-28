; Called after a fresh time/terrain/roof palette load. Never tint text slot 7.
; Normal bank on entry; no ROM0 growth and no changes to VRAM/attributes/OAM.
ApplyRegionalWeatherPalette::
	farcall UpdateRegionalWeather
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
	jp WeatherFinalizeVisuals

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

INCLUDE "data/weather/palette_tints.asm"
