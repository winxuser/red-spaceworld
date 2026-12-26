; TEMPORARY debug-only preview of any source palette $00-$3f.
; Select a terrain/roof hardware slot 0-6; slot 7 stays readable for text.
; No SRAM or save-format changes. Uses the normal overworld palette refresh.
DebugOverworldPalettePicker::
	hlcoord 1, 1
	lb bc, 8, 8
	call ClearScreenArea
	hlcoord 1, 1
	ld de, .slotLabel
	call PlaceString
	hlcoord 1, 2
	ld de, .idLabel
	call PlaceString
	hlcoord 1, 4
	ld de, .slotHelp
	call PlaceString
	hlcoord 1, 5
	ld de, .idHelp
	call PlaceString
	hlcoord 1, 6
	ld de, .applyHelp
	call PlaceString
	hlcoord 1, 7
	ld de, .resetHelp
	call PlaceString

	; Enter with the previous selection, or the pink preset in slot 1.
	ld a, 2
	ldh [rWBK], a
	ld a, [W2_DebugPaletteActive]
	ld d, a
	ld a, [W2_DebugPaletteSlot]
	ld b, a
	ld a, [W2_DebugPaletteID]
	ld c, a
	xor a
	ldh [rWBK], a
	ld a, d
	and a
	jr z, .initial
	ld a, b
	cp PAL_BG_TEXT
	jr nc, .initial
	ld a, c
	cp NUM_MAP_PALETTE_IDS
	jr c, .waitRelease
.initial
	lb bc, PAL_BG_RED, OUTDOOR_PINK

.waitRelease
	push bc
	call DelayFrame
	call Joypad
	ldh a, [hJoyHeld]
	and PAD_SELECT
	pop bc
	jr nz, .waitRelease

.draw
	hlcoord 6, 1
	ld a, b
	call .digit
	hlcoord 7, 2
	ld a, c
	swap a
	and $f
	call .digit
	ld a, c
	and $f
	call .digit

.input
	push bc
	call DelayFrame
	call Joypad
	ldh a, [hJoyPressed]
	pop bc
	bit B_PAD_B, a
	jp nz, .cancel
	bit B_PAD_SELECT, a
	jp nz, .reset
	bit B_PAD_A, a
	jp nz, .apply
	bit B_PAD_UP, a
	jr nz, .prevSlot
	bit B_PAD_DOWN, a
	jr nz, .nextSlot
	bit B_PAD_LEFT, a
	jr nz, .prevID
	bit B_PAD_RIGHT, a
	jr z, .input
	inc c
	ld a, c
	and NUM_MAP_PALETTE_IDS - 1
	ld c, a
	jr .draw

.prevID
	dec c
	ld a, c
	and NUM_MAP_PALETTE_IDS - 1
	ld c, a
	jr .draw

.prevSlot
	ld a, b
	and a
	jr nz, .decSlot
	ld b, PAL_BG_ROOF
	jr .draw
.decSlot
	dec b
	jr .draw
.nextSlot
	inc b
	ld a, b
	cp PAL_BG_TEXT
	jr c, .draw
	ld b, 0
	jr .draw

.apply
	ld a, 2
	ldh [rWBK], a
	ld a, b
	ld [W2_DebugPaletteSlot], a
	ld a, c
	ld [W2_DebugPaletteID], a
	ld a, 1
	ld [W2_DebugPaletteActive], a
	jr .refresh
.reset
	ld a, 2
	ldh [rWBK], a
	xor a
	ld [W2_DebugPaletteActive], a
.refresh
	xor a
	ldh [rWBK], a
	ld b, SET_PAL_OVERWORLD
	call RunPaletteCommand
.cancel
	ld d, PAD_B
	ret

; Write one hex digit to HL without clobbering BC.
.digit
	cp 10
	jr c, .number
	sub 10
	add 'A'
	jr .write
.number
	add '0'
.write
	ld [hli], a
	ret

.slotLabel: db "SLOT@"
.idLabel:   db "HEX ID@"
.slotHelp:  db "UP/DN SL@"
.idHelp:    db "L/R ID@"
.applyHelp: db "A OK B X@"
.resetHelp: db "SEL CLR@"
