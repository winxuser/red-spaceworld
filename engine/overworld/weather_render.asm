; Weather graphics and OAM overlay. No separate tilemap, no reserved OBJ
; palette, no extra OAM DMA, and no modification to NPC OAM entries.
ASSERT vChars0 + (WEATHER_RAIN_TILE + 1) * TILE_SIZE <= vFont
ASSERT WEATHER_FOG_TILE + 1 == WEATHER_RAIN_TILE
ASSERT WEATHER_SNOW_TILE == WEATHER_RAIN_TILE
ASSERT WEATHER_DUST_TILE == WEATHER_FOG_TILE
ASSERT WEATHER_HEAT_TILE == WEATHER_FOG_TILE
ASSERT WEATHER_WIND_TILE == WEATHER_FOG_TILE
ASSERT WEATHER_SNOW_LIGHT_COUNT <= WEATHER_RAIN_LIGHT_COUNT
ASSERT WEATHER_SNOW_HEAVY_COUNT <= WEATHER_RAIN_HEAVY_COUNT
ASSERT WEATHER_DUST_COUNT <= WEATHER_RAIN_HEAVY_COUNT
ASSERT WEATHER_OAM_LIMIT == (OAM_COUNT - 4) * OBJ_SIZE
ASSERT LOW(wShadowOAM) == 0

; D = current weather. Called after the outdoor palette has been rebuilt,
; including when returning from menus that may have overwritten VRAM bank 1.
; Never call from DelayFrameHook. Preserve VBK and the interrupt mask.
WeatherPrepareEffectGraphics:
	ld a, d
	cp WEATHER_HEATWAVE
	jr z, .heat
	cp WEATHER_WIND
	jr z, .wind
	cp WEATHER_SANDSTORM
	jr z, .dust
	cp WEATHER_SNOW
	jr z, .snow
	cp WEATHER_HEAVY_SNOW
	jr z, .snow
	cp WEATHER_FOG
	jr z, .fog
	cp WEATHER_LIGHT_RAIN
	jp c, .disable
	cp WEATHER_THUNDERSTORM + 1
	ret nc
	ld hl, vChars0 tile WEATHER_RAIN_TILE
	ld de, WeatherRainTile
	jr .prepare
.fog
	ld hl, vChars0 tile WEATHER_FOG_TILE
	ld de, WeatherFogTile
	jr .prepare
.snow
	ld hl, vChars0 tile WEATHER_SNOW_TILE
	ld de, WeatherSnowTile
	jr .prepare
.dust
	ld hl, vChars0 tile WEATHER_DUST_TILE
	ld de, WeatherDustTile
	jr .prepare
.heat
	ld hl, vChars0 tile WEATHER_HEAT_TILE
	ld de, WeatherHeatTile
	jr .prepare
.wind
	ld hl, vChars0 tile WEATHER_WIND_TILE
	ld de, WeatherWindTile
.prepare
	push af
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a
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
	jr .setType
.disable
	ld d, WEATHER_CLEAR
.setType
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
	call nz, WeatherEraseLastParticles
	farcall PrepareOAMData
	jr nz, .notPrepared
	call WeatherAppendParticles
	xor a
	ret
.notPrepared
	call WeatherCancelLightning
	or 1 ; retain the original NZ contract
	ret

; Remove weather-only entries before a special animation uses existing
; overworld OAM (e.g. an emotion bubble shifts the entire OAM buffer).
; Full-screen palette modes own all their sprites; never edit their OAM.
WeatherEraseLastParticles:
	begin_extended_wram 2
	ld a, [wWeatherParticlesActive]
	ld c, a
	xor a
	ld [wWeatherParticlesActive], a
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
	jr z, .checkAttr
	cp WEATHER_FOG_TILE
	jr nz, .next
.checkAttr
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

WeatherAppendParticles:
	; The original OAM pass cleared all unoccupied entries. Never overwrite
	; a player/NPC, a fishing/ledge sprite, or a menu-controlled sprite.
	begin_extended_wram 2
	xor a
	ld [wWeatherParticlesActive], a
	ld a, [W2_TileBasedPalettes]
	ld d, a
	ld a, [wWeatherRenderType]
	ld e, a
	end_extended_wram
	ld a, d
	cp 1
	jp nz, WeatherCancelLightning
	ld a, e
	cp WEATHER_LIGHT_RAIN
	jp c, WeatherCancelLightning
	cp NUM_WEATHER_TYPES
	jp nc, WeatherCancelLightning
	ld a, [wUpdateSpritesEnabled]
	cp 1
	jp nz, WeatherCancelLightning
	ld a, [wIsInBattle]
	and a
	jp nz, WeatherCancelLightning
	ld a, [wDefaultPaletteCommand]
	cp SET_PAL_OVERWORLD
	jp nz, WeatherCancelLightning
	ldh a, [hAutoBGTransferEnabled]
	and a
	jp nz, WeatherCancelLightning
	ldh a, [hWY]
	cp SCREEN_HEIGHT_PX
	jp c, WeatherCancelLightning
	ldh a, [hSkipOAMUpdates]
	bit 0, a
	jp nz, WeatherCancelLightning
	ldh a, [rLCDC]
	bit B_LCDC_OBJ_SIZE, a
	jp nz, WeatherCancelLightning
	ld a, [wMovementFlags]
	bit BIT_LEDGE_OR_FISHING, a
	jp nz, WeatherCancelLightning

	; Lightning does not depend on how many OAM entries are available.
	call WeatherUpdateLightning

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
	; Density is advanced by the main-thread visual transition engine.
	begin_extended_wram 2
	ld a, [wWeatherVisualDensity]
	ld c, a
	end_extended_wram
	ld a, c
	and a
	ret z
	cp d
	jr nc, .densityReady
	ld d, a
.densityReady
	ld a, e
	cp WEATHER_FOG
	jp z, WeatherAppendFog
	cp WEATHER_HEATWAVE
	jp z, WeatherAppendFog
	cp WEATHER_SANDSTORM
	jp z, WeatherAppendDust
	cp WEATHER_WIND
	jp z, WeatherAppendDust
	ld a, e
	cp WEATHER_SNOW
	ld c, 1
	jr z, .speedReady
	cp WEATHER_HEAVY_SNOW
	ld c, 2
	jr z, .speedReady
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
	ld [wWeatherParticlesActive], a
	end_extended_wram
	ld a, e
	push af
	ld b, d
	ldh a, [hOAMBufferOffset]
	ld e, a
	ld d, HIGH(wShadowOAM)
	ld hl, WeatherRainPositions
	pop af
	cp WEATHER_SNOW
	jr nc, .snowParticle
.particle
	call WeatherFallingParticleXY
	ld a, WEATHER_RAIN_TILE
	call WeatherWriteParticleTile
	dec b
	jr nz, .particle
	ret
.snowParticle
	call WeatherFallingParticleXY
	ld a, WEATHER_SNOW_TILE
	call WeatherWriteParticleTile
	dec b
	jr nz, .snowParticle
	ret

; HL = seed pair, DE = OAM cursor, C = falling phase.
WeatherFallingParticleXY:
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
	ret

; Shared attribute for all original particle tiles (neutral existing OBJ palette).
WeatherWriteParticleTile:
	ld [de], a
	inc e
	ld a, WEATHER_RAIN_OAM_ATTR
	ld [de], a
	inc e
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

; D = available OAM entries. Four pairs of wisps, moving horizontally;
; at most two weather sprites overlap any single scanline.
WeatherAppendFog:
	ld a, WEATHER_FOG_COUNT
	cp d
	jr c, .countReady
	ld a, d
.countReady
	ld d, a
	begin_extended_wram 2
	ld a, [wWeatherFogSubframe]
	inc a
	cp WEATHER_FOG_FRAME_DIV
	jr c, .saveSubframe
	xor a
	ld [wWeatherFogSubframe], a
	ld a, [wWeatherFogPhase]
	inc a
	cp SCREEN_WIDTH_PX
	jr c, .savePhase
	xor a
.savePhase
	ld [wWeatherFogPhase], a
	jr .ready
.saveSubframe
	ld [wWeatherFogSubframe], a
.ready
	ld a, [wWeatherFogPhase]
	ld c, a
	ld a, 1
	ld [wWeatherParticlesActive], a
	end_extended_wram
	ld b, d
	ldh a, [hOAMBufferOffset]
	ld e, a
	ld d, HIGH(wShadowOAM)
	ld hl, WeatherFogPositions
.particle
	call WeatherHorizontalParticleXY
	ld a, WEATHER_FOG_TILE
	call WeatherWriteParticleTile
	dec b
	jr nz, .particle
	ret

; Dust shares the horizontal phase and OAM budget with fog. Faster motion,
; staggered Y coordinates and narrow particles convey strong wind.
WeatherAppendDust:
	ld a, WEATHER_DUST_COUNT
	cp d
	jr c, .countReady
	ld a, d
.countReady
	ld d, a
	ld c, WEATHER_DUST_SPEED
	ld a, e
	cp WEATHER_WIND
	jr nz, .speedReady
	ld c, WEATHER_WIND_SPEED
.speedReady
	begin_extended_wram 2
	ld a, [wWeatherFogPhase]
	add c
	cp SCREEN_WIDTH_PX
	jr c, .phaseReady
	sub SCREEN_WIDTH_PX
.phaseReady
	ld [wWeatherFogPhase], a
	ld c, a
	ld a, 1
	ld [wWeatherParticlesActive], a
	end_extended_wram
	ld b, d
	ldh a, [hOAMBufferOffset]
	ld e, a
	ld d, HIGH(wShadowOAM)
	ld hl, WeatherRainPositions
.particle
	call WeatherHorizontalParticleXY
	ld a, WEATHER_DUST_TILE
	call WeatherWriteParticleTile
	dec b
	jr nz, .particle
	ret

WeatherHorizontalParticleXY:
	ld a, [hli]
	add OAM_Y_OFS
	ld [de], a
	inc e
	ld a, [hli]
	add c
	jr c, .wrapX
	cp SCREEN_WIDTH_PX
	jr c, .xReady
.wrapX
	sub SCREEN_WIDTH_PX
.xReady
	add OAM_X_OFS
	ld [de], a
	inc e
	ret

WeatherFogPositions:
	db 20, 13
	db 20, 21
	db 52, 101
	db 52, 109
	db 84, 48
	db 84, 56
	db 116, 140
	db 116, 148
ASSERT @ - WeatherFogPositions == WEATHER_FOG_COUNT * 2

; A sparse, two-colour wisp. Transparent pixels preserve the scenery.
WeatherFogTile:
	db $00, $00
	db $18, $00
	db $24, $18
	db $42, $3c
	db $18, $24
	db $00, $18
	db $00, $00
	db $00, $00
ASSERT @ - WeatherFogTile == TILE_SIZE

; Small original two-tone flake; the white core remains visible at night.
WeatherSnowTile:
	db $00, $00
	db $10, $00
	db $00, $10
	db $28, $10
	db $00, $10
	db $10, $00
	db $00, $00
	db $00, $00
ASSERT @ - WeatherSnowTile == TILE_SIZE

; Thin original dust streak, using the existing neutral OBJ palette.
WeatherDustTile:
	db $00, $00
	db $00, $00
	db $30, $08
	db $00, $60
	db $04, $18
	db $00, $00
	db $00, $00
	db $00, $00
ASSERT @ - WeatherDustTile == TILE_SIZE

; Original sparse horizontal heat shimmer. No LCD register effects.
WeatherHeatTile:
	db $00, $00
	db $00, $00
	db $24, $00
	db $00, $18
	db $00, $00
	db $42, $00
	db $00, $00
	db $00, $00
ASSERT @ - WeatherHeatTile == TILE_SIZE

; Original small windblown leaf/debris silhouette. Uses the neutral OBJ
; palette and existing horizontal tile slot; no new sprite palettes.
WeatherWindTile:
	db $00, $00
	db $08, $00
	db $10, $08
	db $20, $18
	db $40, $20
	db $20, $00
	db $00, $00
	db $00, $00
ASSERT @ - WeatherWindTile == TILE_SIZE

; E = current effect. Preserve E for the particle renderer.
; Only changes the transient flash flag and requests a normal BG upload.
; The LCD preparation routine applies the pulse to its output buffer,
; never to the source palette or sprite palettes.
WeatherUpdateLightning:
	ld a, e
	cp WEATHER_THUNDERSTORM
	jr nz, WeatherCancelLightning
	begin_extended_wram 2
	ld a, [wWeatherLightningFlash]
	and a
	jr z, .countdown
	dec a
	ld [wWeatherLightningFlash], a
	jr nz, .done
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	jr .done
.countdown
	ld a, [wWeatherLightningTimer]
	ld l, a
	ld a, [wWeatherLightningTimer + 1]
	ld h, a
	or l
	jr z, .schedule
	dec hl
	ld a, l
	ld [wWeatherLightningTimer], a
	ld a, h
	ld [wWeatherLightningTimer + 1], a
	or l
	jr nz, .done
	ld a, WEATHER_LIGHTNING_FRAMES
	ld [wWeatherLightningFlash], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
.schedule
	; Sample the existing RNG without altering its state. The cooldown is
	; always 384-639 frames, even when a storm begins or a menu closes.
	ldh a, [hRandomAdd]
	add LOW(WEATHER_LIGHTNING_MIN_WAIT)
	ld [wWeatherLightningTimer], a
	ld a, HIGH(WEATHER_LIGHTNING_MIN_WAIT)
	adc 0
	ld [wWeatherLightningTimer + 1], a
.done
	end_extended_wram
	ret

WeatherCancelLightning:
	begin_extended_wram 2
	ld a, [wWeatherLightningFlash]
	ld c, a
	xor a
	ld [wWeatherLightningFlash], a
	ld [wWeatherLightningTimer], a
	ld [wWeatherLightningTimer + 1], a
	ld a, c
	and a
	jr z, .done
	ld a, 1
	ld [W2_ForceBGPUpdate], a
.done
	end_extended_wram
	ret
