; Rain graphics and OAM overlay. No separate tilemap, no reserved OBJ
; palette, no extra VBlank work, and no modification to NPC OAM entries.
ASSERT vChars0 + (WEATHER_RAIN_TILE + 1) * TILE_SIZE <= vFont
ASSERT WEATHER_OAM_LIMIT == (OAM_COUNT - 4) * OBJ_SIZE
ASSERT LOW(wShadowOAM) == 0

; A = current weather. Called after the outdoor palette has been rebuilt,
; including when returning from menus that may have overwritten VRAM bank 1.
; Never call from DelayFrameHook. Preserve VBK and the interrupt mask.
WeatherPrepareRainGraphics:
	cp WEATHER_LIGHT_RAIN
	ret c
	cp WEATHER_THUNDERSTORM + 1
	ret nc
	push af
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a
	ld hl, vChars0 tile WEATHER_RAIN_TILE
	ld de, WeatherRainTile
	ld b, TILE_SIZE
.copy
	; LCD-off mode is also safe. Mode 0/1 gives enough time for one write
	; before the next busy period; mask interrupts so VBK cannot change.
	ldh a, [rSTAT]
	and 2
	jr nz, .copy
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, .copy
	pop af
	ldh [rVBK], a
	pop af
	ldh [rIE], a
	pop af
	ld d, a
	begin_extended_wram 2
	ld a, d
	ld [wWeatherRenderType], a
	end_extended_wram
	ret

; Replace the original DelayFrameHook call without growing ROM0. Preserve
; its Z/NZ contract: only a normal successful OAM preparation returns Z.
PrepareWeatherOAMData::
	ld a, [wUpdateSpritesEnabled]
	cp 1
	call nz, WeatherEraseLastRain
	farcall PrepareOAMData
	ret nz
	call WeatherAppendRain
	xor a
	ret

; Remove weather-only entries before a special animation uses existing
; overworld OAM (e.g. an emotion bubble shifts the entire OAM buffer).
; Full-screen palette modes own all their sprites; never edit their OAM.
WeatherEraseLastRain:
	begin_extended_wram 2
	ld a, [wWeatherRainActive]
	ld c, a
	xor a
	ld [wWeatherRainActive], a
	ld a, [W2_TileBasedPalettes]
	ld d, a
	end_extended_wram
	ld a, c
	and a
	ret z
	ld a, d
	cp 1
	ret nz
	ld hl, wShadowOAM
	ld b, OAM_COUNT
.loop
	inc l
	inc l
	ld a, [hli]
	cp WEATHER_RAIN_TILE
	jr nz, .next
	ld a, [hl]
	cp WEATHER_RAIN_OAM_ATTR
	jr nz, .next
	dec l
	dec l
	dec l
	ld [hl], SCREEN_HEIGHT_PX + OAM_Y_OFS
	inc l
	inc l
	inc l
.next
	inc l
	dec b
	jr nz, .loop
	ret

WeatherAppendRain:
	; The original OAM pass cleared all unoccupied entries. Never overwrite
	; a player/NPC, a fishing/ledge sprite, or a menu-controlled sprite.
	begin_extended_wram 2
	xor a
	ld [wWeatherRainActive], a
	ld a, [W2_TileBasedPalettes]
	ld d, a
	ld a, [wWeatherRenderType]
	ld e, a
	end_extended_wram
	ld a, d
	cp 1
	ret nz
	ld a, e
	cp WEATHER_LIGHT_RAIN
	ret c
	cp WEATHER_THUNDERSTORM + 1
	ret nc
	ld a, [wUpdateSpritesEnabled]
	cp 1
	ret nz
	ld a, [wIsInBattle]
	and a
	ret nz
	ld a, [wDefaultPaletteCommand]
	cp SET_PAL_OVERWORLD
	ret nz
	ldh a, [hAutoBGTransferEnabled]
	and a
	ret nz
	ldh a, [hWY]
	cp SCREEN_HEIGHT_PX
	ret c
	ldh a, [hSkipOAMUpdates]
	bit 0, a
	ret nz
	ldh a, [rLCDC]
	bit B_LCDC_OBJ_SIZE, a
	ret nz
	ld a, [wMovementFlags]
	bit BIT_LEDGE_OR_FISHING, a
	ret nz

	ldh a, [hOAMBufferOffset]
	cp WEATHER_OAM_LIMIT
	ret nc
	ld c, a
	and OBJ_SIZE - 1
	ret nz
	ld a, WEATHER_OAM_LIMIT
	sub c
	srl a
	srl a
	ld d, a ; usable unused OAM entries
	ld a, e
	cp WEATHER_LIGHT_RAIN
	ld a, WEATHER_RAIN_LIGHT_COUNT
	jr z, .limitCount
	ld a, WEATHER_RAIN_HEAVY_COUNT
.limitCount
	cp d
	jr c, .countReady
	ld a, d
.countReady
	ld d, a
	ld a, e
	cp WEATHER_LIGHT_RAIN
	ld c, 4
	jr z, .speedReady
	ld c, 6
	cp WEATHER_THUNDERSTORM
	jr nz, .speedReady
	ld c, 7
.speedReady
	begin_extended_wram 2
	ld a, [wWeatherRainPhase]
	add c
	cp SCREEN_HEIGHT_PX
	jr c, .phaseReady
	sub SCREEN_HEIGHT_PX
.phaseReady
	ld [wWeatherRainPhase], a
	ld c, a
	ld a, 1
	ld [wWeatherRainActive], a
	end_extended_wram
	ld b, d
	ldh a, [hOAMBufferOffset]
	ld e, a
	ld d, HIGH(wShadowOAM)
	ld hl, WeatherRainPositions
.particle
	; Evenly staggered screen Y offsets (at least 9 px apart) keep the
	; extra sprite load at no more than one full drop per scanline.
	ld a, [hli]
	add c
	jr c, .wrapY
	cp SCREEN_HEIGHT_PX
	jr c, .yReady
.wrapY
	sub SCREEN_HEIGHT_PX
.yReady
	add OAM_Y_OFS
	ld [de], a
	inc e
	ld a, c
	srl a
	add [hl]
	inc hl
	cp SCREEN_WIDTH_PX
	jr c, .xReady
	sub SCREEN_WIDTH_PX
.xReady
	add OAM_X_OFS
	ld [de], a
	inc e
	ld a, WEATHER_RAIN_TILE
	ld [de], a
	inc e
	ld a, WEATHER_RAIN_OAM_ATTR
	ld [de], a
	inc e
	dec b
	jr nz, .particle
	ret

; Eight evenly spaced light-rain drops followed by eight interleaved drops.
WeatherRainPositions:
	db 0, 13
	db 18, 91
	db 36, 50
	db 54, 141
	db 72, 27
	db 90, 112
	db 108, 71
	db 126, 152
	db 9, 63
	db 27, 130
	db 45, 8
	db 63, 84
	db 81, 154
	db 99, 44
	db 117, 103
	db 135, 22
ASSERT @ - WeatherRainPositions == WEATHER_RAIN_HEAVY_COUNT * 2

; Original 8x8 two-colour diagonal raindrop. Transparent background.
WeatherRainTile:
	db $40, $00
	db $00, $40
	db $00, $20
	db $00, $20
	db $00, $10
	db $00, $10
	db $00, $08
	db $08, $00
ASSERT @ - WeatherRainTile == TILE_SIZE
