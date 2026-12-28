; Main-thread weather transitions. Neither the LCD interrupt nor the OAM
; renderer interpolates colours. Only the seven outdoor BG palettes are
; copied here; textbox palette 7 and all OBJ palettes are left alone.

; D = newly calculated local weather; W2_BgPaletteData = freshly tinted
; map/time/roof colours. Preserve the displayed palette across a same-map
; reload (including a menu return); snap on a different map or first load.
WeatherFinalizeVisuals::
	ld a, [wCurMapGroup]
	ld e, a
	ld a, [wCurMap]
	ld c, a
	begin_extended_wram 2
	ld a, [wWeatherVisualValid]
	and a
	jr z, .snap
	ld a, [wWeatherVisualGroup]
	cp e
	jr nz, .snap
	ld a, [wWeatherVisualMap]
	cp c
	jr nz, .snap
IF DEF(_DEBUG)
	ld a, [W2_DebugPaletteActive]
	and a
	jr nz, .snap
ENDC
	ld a, [wWeatherVisualTargetType]
	cp d
	jr z, .sameTarget
	ld a, WEATHER_TRANSITION_STEPS
	ld [wWeatherTransitionSteps], a
	xor a
	ld [wWeatherTransitionDelay], a
	jr .keep
.sameTarget
	ld a, [wWeatherTransitionSteps]
	and a
	jr nz, .keep
.snap
	ld a, 1
	ld [wWeatherVisualValid], a
	ld a, e
	ld [wWeatherVisualGroup], a
	ld a, c
	ld [wWeatherVisualMap], a
	ld a, d
	ld [wWeatherVisualType], a
	ld hl, WeatherParticleCounts
	add l
	ld l, a
	jr nc, .countAddressReady
	inc h
.countAddressReady
	ld a, [hl]
	ld [wWeatherVisualDensity], a
	xor a
	ld [wWeatherTransitionSteps], a
	ld [wWeatherTransitionDelay], a
.keep
	ld a, d
	ld [wWeatherVisualTargetType], a
	ld hl, W2_BgPaletteData
	ld de, wWeatherTargetPalette
	ld c, WEATHER_TRANSITION_PALETTE_BYTES
.copyTarget
	ld a, [de]
	cp [hl]
	jr z, .sameByte
	ld a, [wWeatherTransitionSteps]
	and a
	jr z, .sameByte
	; A changed day/night base during a fade gets a full settling interval.
	ld a, WEATHER_TRANSITION_STEPS
	ld [wWeatherTransitionSteps], a
.sameByte
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copyTarget
	ld a, [wWeatherTransitionSteps]
	and a
	jr nz, .restoreVisual

	ld hl, wWeatherTargetPalette
	ld de, wWeatherVisualPalette
	ld c, WEATHER_TRANSITION_PALETTE_BYTES
.copyVisual
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copyVisual
	jr .ready

.restoreVisual
	ld hl, wWeatherVisualPalette
	ld de, W2_BgPaletteData
	ld c, WEATHER_TRANSITION_PALETTE_BYTES
.restoreLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .restoreLoop
.ready
	ld a, [wWeatherVisualType]
	ld d, a
	end_extended_wram
	; Menu loads can overwrite VRAM; reload the CURRENT particle tile.
	jp WeatherPrepareEffectGraphics

; Called only by the normal overworld loop. A maximum of 16 bounded steps,
; spaced eight updates apart. Idle frames have no palette-copy cost.
WeatherTickVisualTransition::
	ld d, 0
	begin_extended_wram 2
	ld a, [W2_TileBasedPalettes]
	cp 1
	jr nz, .ready
	ld a, [wWeatherTransitionSteps]
	and a
	jr z, .ready
	ld a, [wWeatherTransitionDelay]
	inc a
	cp WEATHER_TRANSITION_INTERVAL
	jr c, .saveDelay
	xor a
	ld [wWeatherTransitionDelay], a
	ld hl, wWeatherTransitionSteps
	dec [hl]
	inc d
	jr .ready
.saveDelay
	ld [wWeatherTransitionDelay], a
.ready
	end_extended_wram
	ld a, d
	and a
	ret z
	call WeatherStepPalette
	jp WeatherStepParticles

; Move every component at most two RGB555 levels toward its target.
; Sixteen steps suffice for any possible 0..31 component difference.
; Use normal bank for the stack; all alt-bank windows are leaf operations.
WeatherStepPalette:
	ld hl, wWeatherVisualPalette
	ld de, wWeatherTargetPalette
.loop
	push hl
	push de
	begin_extended_wram 2
	ld c, [hl]
	inc hl
	ld a, [hl]
	ld l, a ; current high byte; original HL is on the normal stack
	ld a, [de]
	inc de
	ld h, a
	ld a, [de]
	ld d, a
	ld e, h
	end_extended_wram
	ld b, l
	call WeatherStepRGB555
	pop de
	pop hl
	push de
	ld d, b ; B is reserved for the interrupt mask in a WRAM window
	begin_extended_wram 2
	ld [hl], c
	inc hl
	ld [hl], d
	inc hl
	end_extended_wram
	pop de
	inc de
	inc de
	ld a, l
	cp LOW(wWeatherVisualPaletteEnd)
	jp nz, .loop

	; Publish the complete new palette via the existing upload path.
	begin_extended_wram 2
	ld hl, wWeatherVisualPalette
	ld de, W2_BgPaletteData
	ld c, WEATHER_TRANSITION_PALETTE_BYTES
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	end_extended_wram
	ret

; BC = current packed RGB555, DE = target packed RGB555. Return BC.
; Unpack separately to prevent a carry from crossing colour channels.
WeatherStepRGB555:
	ld a, e
	and $1f
	ld h, a
	ld a, c
	and $1f
	call WeatherStepChannel
	push af

	ld a, e
	rlca
	rlca
	rlca
	and 7
	ld l, a
	ld a, d
	and 3
	add a
	add a
	add a
	or l
	ld h, a
	ld a, c
	rlca
	rlca
	rlca
	and 7
	ld l, a
	ld a, b
	and 3
	add a
	add a
	add a
	or l
	call WeatherStepChannel
	push af

	ld a, d
	srl a
	srl a
	and $1f
	ld h, a
	ld a, b
	srl a
	srl a
	and $1f
	call WeatherStepChannel
	add a
	add a
	ld b, a

	pop af ; green
	ld h, a
	srl a
	srl a
	srl a
	or b
	ld b, a
	ld a, h
	swap a
	add a
	and $e0
	ld c, a
	pop af ; red
	or c
	ld c, a
	ret

; A = current component, H = target. Never overshoot.
WeatherStepChannel:
	cp h
	ret z
	jr c, .up
	dec a
	cp h
	ret z
	dec a
	ret
.up
	inc a
	cp h
	ret z
	inc a
	ret

; Particle density also advances by two per step. Rain and snow intensity
; changes keep the same tile/phase; unrelated particles fade out before
; their replacement tile is uploaded on the main thread.
WeatherStepParticles:
	begin_extended_wram 2
	ld a, [wWeatherVisualType]
	ld e, a
	ld a, [wWeatherVisualDensity]
	ld c, a
	ld a, [wWeatherVisualTargetType]
	ld d, a
	end_extended_wram
	ld b, e
	ld a, b
	cp d
	jr z, .approach
	ld a, c
	and a
	jr z, .switchType
	ld a, b
	cp WEATHER_LIGHT_RAIN
	jr c, .fadeOut
	cp WEATHER_THUNDERSTORM + 1
	jr nc, .checkSnow
	ld a, d
	cp WEATHER_LIGHT_RAIN
	jr c, .fadeOut
	cp WEATHER_THUNDERSTORM + 1
	jr c, .switchType
	jr .fadeOut
.checkSnow
	ld a, b
	cp WEATHER_SNOW
	jr z, .snowTarget
	cp WEATHER_HEAVY_SNOW
	jr nz, .fadeOut
.snowTarget
	ld a, d
	cp WEATHER_SNOW
	jr z, .switchType
	cp WEATHER_HEAVY_SNOW
	jr z, .switchType
.fadeOut
	ld a, c
	sub WEATHER_PARTICLE_STEP
	jr nc, .fadeCount
	xor a
.fadeCount
	ld c, a
	and a
	jr nz, .save
	ld b, d ; zero density: swap tile now, increase next step
	jr .save
.switchType
	ld b, d
.approach
	ld l, b
	ld h, 0
	ld de, WeatherParticleCounts
	add hl, de
	ld h, [hl]
	ld a, c
	call WeatherStepChannel
	ld c, a
.save
	ld e, b
	begin_extended_wram 2
	ld a, [wWeatherVisualType]
	cp e
	ld d, 0
	jr z, .sameType
	inc d
.sameType
	ld a, e
	ld [wWeatherVisualType], a
	ld a, c
	ld [wWeatherVisualDensity], a
	end_extended_wram
	ld a, d
	and a
	ret z
	ld d, e
	jp WeatherPrepareEffectGraphics

WeatherParticleCounts:
	db 0, 0
	db WEATHER_RAIN_LIGHT_COUNT, WEATHER_RAIN_HEAVY_COUNT, WEATHER_RAIN_HEAVY_COUNT
	db WEATHER_FOG_COUNT, WEATHER_SNOW_LIGHT_COUNT, WEATHER_SNOW_HEAVY_COUNT, WEATHER_DUST_COUNT
	db WEATHER_HEAT_COUNT, WEATHER_WIND_COUNT
ASSERT @ - WeatherParticleCounts == NUM_WEATHER_TYPES
ASSERT WEATHER_PARTICLE_STEP == 2
ASSERT WEATHER_TRANSITION_STEPS * WEATHER_PARTICLE_STEP >= WEATHER_RAIN_HEAVY_COUNT + WEATHER_SNOW_HEAVY_COUNT
ASSERT WEATHER_TRANSITION_STEPS * 2 >= 31
