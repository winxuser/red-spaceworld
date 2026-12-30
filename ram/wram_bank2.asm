SECTION "Color WRAM Bank 2", WRAMX[EXT_WRAM_START], BANK[2]

; Keep the existing fixed-address W2_* colour engine definitions in
; color/wram.asm. Reserve their entire working range in the linker.
wWRAMBank2Start::
wColorRAMStart::
    ds W2_OverworldSnapshotEnd - @
wColorRAMUsedEnd::

; Animated water frames rebuilt from each tileset's own tile $14.
; Keep this in the lower colour bank for the VBlank renderer.
wWaterAnimationFrames:: ds 4 * TILE_SIZE
wWaterAnimationFramesEnd::
wWaterAnimationPhase:: db
wWaterAnimationValid:: db
ASSERT wWaterAnimationFramesEnd - wWaterAnimationFrames == 4 * TILE_SIZE

; Renderer state, separate from the regional weather controller in WRAM3.
wWeatherRenderStart::
wWeatherRenderType:: db ; clear unless an outdoor weather effect is loaded
wWeatherRainPhase:: db
wWeatherParticlesActive::
wWeatherRainActive:: db ; legacy alias: previous OAM frame contained particles
wWeatherFogPhase:: db
wWeatherFogSubframe:: db
wWeatherLightningTimer:: dw
wWeatherLightningFlash:: db
wWeatherRenderEnd::
ASSERT wWeatherRenderEnd - wWeatherRenderStart == 8

; Visual transitions are independent of the regional timers. Keep snapshots
; outside the menu palette buffers, and never blend colours between maps.
wWeatherTransitionStart::
wWeatherVisualValid:: db
wWeatherVisualGroup:: db
wWeatherVisualMap:: db
wWeatherVisualType:: db
wWeatherVisualTargetType:: db
wWeatherVisualDensity:: db
wWeatherTransitionSteps:: db
wWeatherTransitionDelay:: db
wWeatherVisualPalette:: ds WEATHER_TRANSITION_PALETTE_BYTES
wWeatherVisualPaletteEnd::
wWeatherTargetPalette:: ds WEATHER_TRANSITION_PALETTE_BYTES
wWeatherTargetPaletteEnd::
wWeatherTransitionEnd::
ASSERT wWeatherTransitionEnd - wWeatherTransitionStart == 8 + 2 * WEATHER_TRANSITION_PALETTE_BYTES

; Snapshot for ordinary local battles; never part of link battle state.
wBattleWeather:: db

; Two authored frames cached on each outdoor tileset load.
; The cache key is tileset ID + 1; zero denotes an invalid cache.
wStreetlightCacheKey:: db
wStreetlightDayFrame:: ds STREETLIGHT_FRAME_BYTES
wStreetlightNightFrame:: ds STREETLIGHT_FRAME_BYTES
wStreetlightFramesEnd::
ASSERT wStreetlightNightFrame - wStreetlightDayFrame == STREETLIGHT_FRAME_BYTES
ASSERT wStreetlightFramesEnd - wStreetlightNightFrame == STREETLIGHT_FRAME_BYTES

; Allocate additional colour-engine state here, after existing W2_* data.
wWRAMBank2UsedEnd::

    ds EXT_WRAM_END - @
wWRAMBank2End::
wColorRAMEnd::

; The normal stack lives in bank 1 at these same addresses.
; Do not allocate data here in an alternate bank.
    ds EXT_WRAM_STACK_GUARD_SIZE
ASSERT wColorRAMStart == W2_BgPaletteData
ASSERT wColorRAMUsedEnd == W2_OverworldSnapshotEnd
ASSERT wColorRAMEnd == EXT_WRAM_END
ASSERT @ == EXT_WRAM_END + EXT_WRAM_STACK_GUARD_SIZE
