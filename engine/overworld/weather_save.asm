; Optional, versioned, identity-bound weather extension in the existing SRAM1
; save bank. A failure resets weather only, never the player's main save.
; Save/load callers enter with normal WRAM. The payload excludes transient
; palette, particle and lightning state.

ResetRegionalWeatherState::
	begin_extended_wram 3
	ld hl, wWeatherStateStart
	ld c, wWeatherStateEnd - wWeatherStateStart
	xor a
.clearState
	ld [hli], a
	dec c
	jr nz, .clearState
	end_extended_wram
	begin_extended_wram 2
	ld hl, wWeatherRenderStart
	ld c, wWeatherRenderEnd - wWeatherRenderStart
	xor a
.clearRender
	ld [hli], a
	dec c
	jr nz, .clearRender
	ld [wWeatherVisualValid], a
	ld [wWeatherTransitionSteps], a
	ld [wWeatherTransitionDelay], a
	ld [wWeatherVisualDensity], a
	ld [wBattleWeather], a
	end_extended_wram
	ret

SaveWeatherData::
	; The software clock advances while menus are open. Save current fronts.
	call UpdateRegionalWeather
	call WeatherOpenSave
	xor a
	ld [sWeatherSignature], a ; mark incomplete until all bytes are written
	ld [sWeatherSignature + 1], a
	ld a, WEATHER_SAVE_VERSION
	ld [sWeatherSaveVersion], a
	ld a, [wPlayerID]
	ld [sWeatherPlayerID], a
	ld a, [wPlayerID + 1]
	ld [sWeatherPlayerID + 1], a
	begin_extended_wram 3
	ld hl, wWeatherNihon
	ld de, sWeatherRegionData
	ld c, WEATHER_SAVE_PAYLOAD_SIZE
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy
	end_extended_wram
	call WeatherSaveChecksum
	ld [sWeatherChecksum], a
	ld a, WEATHER_SAVE_MAGIC_2
	ld [sWeatherSignature + 1], a
	ld a, WEATHER_SAVE_MAGIC_1
	ld [sWeatherSignature], a ; commit marker is deliberately last
	jp WeatherCloseSave

LoadWeatherData::
	call ResetRegionalWeatherState
	call WeatherOpenSave
	ld a, [sWeatherSignature]
	cp WEATHER_SAVE_MAGIC_1
	jp nz, WeatherCloseSave
	ld a, [sWeatherSignature + 1]
	cp WEATHER_SAVE_MAGIC_2
	jp nz, WeatherCloseSave
	ld a, [sWeatherSaveVersion]
	cp WEATHER_SAVE_VERSION
	jp nz, WeatherCloseSave
	ld a, [wPlayerID]
	ld c, a
	ld a, [sWeatherPlayerID]
	cp c
	jp nz, WeatherCloseSave
	ld a, [wPlayerID + 1]
	ld c, a
	ld a, [sWeatherPlayerID + 1]
	cp c
	jp nz, WeatherCloseSave
	call WeatherSaveChecksum
	ld c, a
	ld a, [sWeatherChecksum]
	cp c
	jp nz, WeatherCloseSave
	ld hl, sWeatherRegionData
	call WeatherValidateSavedRegion
	jp c, WeatherCloseSave
	call WeatherValidateSavedRegion
	jp c, WeatherCloseSave

	begin_extended_wram 3
	ld hl, sWeatherRegionData
	ld de, wWeatherNihon
	ld c, WEATHER_SAVE_PAYLOAD_SIZE
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy
IF !DEF(_DEBUG)
	; Saves made in the debug build remain playable in release builds.
	ld hl, wWeatherNihonType
	res WEATHER_DEBUG_FORCED_BIT, [hl]
	ld hl, wWeatherRyukaType
	res WEATHER_DEBUG_FORCED_BIT, [hl]
ENDC
	end_extended_wram
	; Rebase to the already restored software clock. Powered-off time does
	; not advance this clock, and a save crossing a slot cannot cause a
	; spurious 96-slot catch-up.
	call WeatherClockSlot
	ld d, a
	begin_extended_wram 3
	ld a, d
	ld [wWeatherLastSlot], a
	end_extended_wram
WeatherCloseSave:
	xor a
	ld [rRAMG], a
	ret

WeatherOpenSave:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ASSERT BANK("Save Data") < $4, "Byte-sized bank argument out of range"
	ld a, BANK("Save Data")
	ld [rRAMB], a
	ret

WeatherSaveChecksum:
	ld hl, sWeatherSaveVersion
	ld b, sWeatherChecksum - sWeatherSaveVersion
	xor a
.loop
	add [hl]
	inc hl
	dec b
	jr nz, .loop
	cpl
	ret

; HL points at a region record; on success skip three bytes with carry clear.
WeatherValidateSavedRegion:
	ld a, [hli]
	res WEATHER_DEBUG_FORCED_BIT, a
	cp NUM_WEATHER_TYPES
	jr nc, .invalid
	ld a, [hli]
	and a
	jr z, .invalid
	cp WEATHER_MIN_DURATION + 8
	jr nc, .invalid
	ld a, [hli]
	and a
	ret nz
.invalid
	scf
	ret
