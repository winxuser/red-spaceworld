; Debug-only Start menu shortcut, assembled in bank $46.
; D = resulting menu buttons (legacy farcall does not preserve return A).
; A clock adjustment returns PAD_B to use the existing menu close/restore path.
DebugStartMenuClockInput::
	farcall DrawMenuAccount

	farcall IsStartMenuSafariMap
	hlcoord 1, 6
	ld a, d
	and a
	jr z, .drawHints
	hlcoord 1, 8 ; below the Safari counters
.drawHints
	ld de, .hint
	call .drawHint
	ld de, .palHint
	call .drawHint
	ld de, .weatherHint
	call .drawHint
	ld de, .seasonHint
	call PlaceString

	call HandleMenuInput
	ld d, a
	; Ordinary menu actions take precedence over the debug shortcut.
	and PAD_UP | PAD_DOWN | PAD_A | PAD_B | PAD_START
	ret nz
	ldh a, [hJoyHeld]
	and PAD_SELECT | PAD_RIGHT
	cp PAD_SELECT | PAD_RIGHT
	jr z, .weather
	ldh a, [hJoyHeld]
	and PAD_SELECT | PAD_LEFT
	cp PAD_SELECT | PAD_LEFT
	jr z, .season
	ld a, d
	cp PAD_SELECT
	jp z, DebugOverworldPalettePicker
	and PAD_LEFT | PAD_RIGHT
	cp PAD_LEFT
	jr z, .previous
	cp PAD_RIGHT
	ret nz
	jr .next

.weather
	farcall DebugCycleRegionalWeather
	ld d, PAD_B
	ret

.season
	ld a, [wRTCDays]
	add 16 ; next season, retaining the day within it
	ld [wRTCDays], a
	farcall DebugRerollRegionalWeather
	ld d, PAD_B
	ret

.next
	call .getBoundary
	add 2
	cp 24
	jr c, .set
	xor a
	jr .set

.previous
	call .getBoundary
	sub 2
	jr nc, .set
	ld a, 22
	jr .set

.getBoundary
	ld a, [wRTCHours]
	cp 24
	jr c, .valid
	xor a
.valid
	and $fe
	ret

.set
	; The software RTC ticks in VBlank. Mask interrupt sources for the
	; short update so its counters and hour change as a single operation.
	ld b, a
	ldh a, [rIE]
	ld c, a
	xor a
	ldh [rIE], a
	ld [wRTCSeconds], a
	ld [wRTCMinutes], a
	ld [wRTCSubFrames], a
	ld [wRTCFrames], a
	ld a, b
	ld [wRTCHours], a
	ld a, $ff
	ld [wLastTimeOfDayStage], a
	ld a, c
	ldh [rIE], a
	ld d, PAD_B
	ret

.drawHint
	push hl
	call PlaceString
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	ret

.hint:
	db "L/R TIME@"
.palHint:
	db "SEL PALS@"

.weatherHint:
	db "SEL R WX@"
.seasonHint:
	db "SEL L SZN@"
