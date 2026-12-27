; Summary-only graphics live immediately after the 7x7 portrait.
; Do not overwrite the loaded front picture or the HUD/font tiles.
DEF SUMMARY_BAR_TILE_BASE EQU PIC_SIZE
DEF SUMMARY_BAR_TILE_COUNT EQU 9
DEF SUMMARY_BAR_CELLS EQU 5
DEF SUMMARY_EXP_BAR_CELLS EQU 18
DEF SUMMARY_BAR_PALETTE_BASE EQU 3
ASSERT SUMMARY_BAR_TILE_BASE + SUMMARY_BAR_TILE_COUNT <= $6d
ASSERT SUMMARY_BAR_PALETTE_BASE + NUM_STATS == 8

LoadSummaryStatBarGraphics::
	xor a
	ldh [rVBK], a
	ld de, SummaryStatBarTiles
	ld hl, vFrontPic tile SUMMARY_BAR_TILE_BASE
	load_vram_bank9 SummaryStatBarTiles, SUMMARY_BAR_TILE_COUNT
	jp CopyVideoData9

DrawSummaryStatBars::
	FOR row, NUM_STATS
		hlcoord 10, 9 + row
		ld de, wLoadedMonStats + row * 2
		call DrawSummaryStatBar
	ENDR
	ret

DrawSummaryTrainingBars::
	FOR row, NUM_STATS
		hlcoord 17, 9 + row
		ld de, wLoadedMonHPExp + row * 2
		call DrawSummaryTrainingBar
	ENDR
	ret

; Read a big-endian stat; display one pixel per 10 points (maximum 400).
DrawSummaryStatBar:
	push hl
	call SummaryReadWord
	ld bc, 10
	ld d, SUMMARY_BAR_CELLS * 8
	call SummaryWordMeterPixels
	pop hl
	ld c, SUMMARY_BAR_CELLS
	jr DrawSummaryMeterTiles

; Three tiles = 24 pixels for 0..65535 stat experience.
; Round up to show even small nonzero training progress.
DEF SUMMARY_TRAINING_BAR_CELLS EQU 3
DrawSummaryTrainingBar:
	push hl
	call SummaryReadWord
	ld bc, 2731
	ld d, SUMMARY_TRAINING_BAR_CELLS * 8
	call SummaryWordMeterPixels
	pop hl
	ld c, SUMMARY_TRAINING_BAR_CELLS
	jr DrawSummaryMeterTiles

SummaryReadWord:
	ld a, [de]
	ld h, a
	inc de
	ld a, [de]
	ld l, a
	ret

; HL = value, BC = points per pixel, D = maximum pixels.
SummaryWordMeterPixels:
	ld e, 0
.count
	ld a, h
	or l
	jr z, .done
	inc e
	ld a, e
	cp d
	jr nc, .done
	ld a, l
	sub c
	ld l, a
	ld a, h
	sbc b
	ld h, a
	jr nc, .count
.done
	ld a, e
	ret

; HL = tilemap start, A = filled pixels, C = number of tiles.
DrawSummaryMeterTiles:
.cell
	cp 8
	jr c, .partial
	ld [hl], SUMMARY_BAR_TILE_BASE + 8
	sub 8
	jr .next
.partial
	add SUMMARY_BAR_TILE_BASE
	ld [hl], a
	xor a
.next
	inc hl
	dec c
	jr nz, .cell
	ret

; The base command installs the portrait once per Pokemon. Rebuild
; only the lower-panel attributes and page-specific colours here.
ApplySummaryPagePalettes::
	ld a, [wStatusScreenPage]
	push af
	ld a, 2
	ldh [rWBK], a
	; Remove the last page's type, meter and HP attributes without
	; altering the fixed portrait and identity header.
	ld hl, W2_TilesetPaletteMap + 8 * SCREEN_WIDTH
	ld bc, (SCREEN_HEIGHT - 8) * SCREEN_WIDTH
	ld a, 2
	call FillMemory
	ld hl, SummaryNeutralPalette
	ld de, W2_BgPaletteData + 2 * 8
	ld bc, 8
	rst _CopyData
	; Keep the cached portrait background consistent with the
	; white summary canvas. Page-specific palettes set their own white.
	ld hl, W2_BgPaletteData
	ld a, $ff
	ld [hli], a
	ld [hl], $7f
	xor a
	ldh [rWBK], a
	pop af
	and a
	jr z, .profile
	dec a
	jr z, .stats
	dec a
	jr z, .moves
	dec a
	jr z, .training
	dec a
	jp nz, .refresh
	call ApplySummaryTrainerPalette
	jp .refresh
.moves
	call ApplySummaryMovePalettes
	jp .refresh
.profile
	call ApplySummaryHealthPalette
	ld a, [wMonHType1]
	ld b, 3
	ld hl, W2_TilesetPaletteMap + 11 * SCREEN_WIDTH + 10
	call SummaryColorType
	ld a, [wMonHType1]
	ld b, a
	ld a, [wMonHType2]
	cp b
	jp z, .refresh
	ld b, 5
	ld hl, W2_TilesetPaletteMap + 13 * SCREEN_WIDTH + 10
	call SummaryColorType
	jp .refresh
.stats
	call LoadSummaryMeterPalettes
	ld hl, W2_TilesetPaletteMap + 9 * SCREEN_WIDTH + 10
	ld c, SUMMARY_BAR_CELLS
	jr .meterMap
.training
	call LoadSummaryMeterPalettes
	ld hl, W2_TilesetPaletteMap + 9 * SCREEN_WIDTH + 17
	ld c, SUMMARY_TRAINING_BAR_CELLS
.meterMap
	ld a, SCREEN_WIDTH
	sub c
	ld e, a
	ld d, 0
	ld a, 2
	ldh [rWBK], a
	ld b, NUM_STATS
	ld a, SUMMARY_BAR_PALETTE_BASE
.row
	push bc
.cell
	ld [hli], a
	dec c
	jr nz, .cell
	pop bc
	add hl, de
	inc a
	dec b
	jr nz, .row
	xor a
	ldh [rWBK], a
.refresh
	ld a, 2
	ldh [rWBK], a
	xor a
	ld [W2_TileBasedPalettes], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	xor a
	ldh [rWBK], a
	ret

; Reapply the health palette after the legacy palette command.
; These RGB values match PAL_GREENBAR / PAL_YELLOWBAR / PAL_REDBAR
; in data/sgb/sgb_palettes.asm. Unlike the EXP meter, the health bar
; uses colour 2 for the filled pixels.
ApplySummaryHealthPalette:
	ld a, [wStatusScreenHPBarColor]
	cp HP_BAR_RED + 1
	jr c, .valid
	ld a, HP_BAR_RED
.valid
	add a
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, SummaryHealthPalettes
	add hl, de
	ld a, 2
	ldh [rWBK], a
	ld de, W2_BgPaletteData + 8
	ld bc, 8
	rst _CopyData
	; HP label, end caps and six meter tiles occupy columns 0..8.
	; Set the entire row segment explicitly; no portrait/EXP attributes.
	ld hl, W2_TilesetPaletteMap + 9 * SCREEN_WIDTH
	ld b, 9
	ld a, 1
.cell
	ld [hli], a
	dec b
	jr nz, .cell
	xor a
	ld [W2_TileBasedPalettes], a
	ldh [rWBK], a
	ret

SummaryHealthPalettes:
	RGB 31,31,31, 29,25,15, 00,23,00, 00,00,00 ; PAL_GREENBAR
	RGB 31,31,31, 29,25,15, 30,20,00, 00,00,00 ; PAL_YELLOWBAR
	RGB 31,31,31, 29,25,15, 30,00,00, 00,00,00 ; PAL_REDBAR
	ASSERT @ - SummaryHealthPalettes == 3 * 8

LoadSummaryMeterPalettes:
	ld a, 2
	ldh [rWBK], a
	ld hl, SummaryStatPalettes
	ld de, W2_BgPaletteData + SUMMARY_BAR_PALETTE_BASE * 8
	ld bc, NUM_STATS * 8
	rst _CopyData
	xor a
	ldh [rWBK], a
	ret

ApplySummaryTrainerPalette:
	ld a, 2
	ldh [rWBK], a
	ld hl, SummaryExpPalette
	ld de, W2_BgPaletteData + 4 * 8
	ld bc, 8
	rst _CopyData
	ld hl, W2_TilesetPaletteMap + 16 * SCREEN_WIDTH + 1
	ld c, SUMMARY_EXP_BAR_CELLS
	ld a, 4
.cell
	ld [hli], a
	dec c
	jr nz, .cell
	xor a
	ldh [rWBK], a
	ret

SummaryExpPalette:
	RGB 31, 31, 31
	RGB 22, 29, 31
	RGB 10, 21, 27
	RGB  3, 14, 25

; A = type, B = CGB palette slot, HL = tile attribute start.
SummaryColorType:
	cp NUM_TYPES
	jr c, .valid
	xor a
.valid
	push hl
	add a
	ld e, a
	ld d, 0
	ld hl, SummaryTypeTextColors
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ld a, b
	add a
	add a
	add a
	ld l, a
	ld h, 0
	push bc
	ld bc, W2_BgPaletteData
	add hl, bc
	pop bc
	ld a, 2
	ldh [rWBK], a
	ld a, $ff
	ld [hli], a
	ld [hl], $7f
	inc hl
	REPT 3
		ld a, e
		ld [hli], a
		ld a, d
		ld [hli], a
	ENDR
	pop hl
	ld a, b
	ld c, 10
.cell
	ld [hli], a
	dec c
	jr nz, .cell
	xor a
	ldh [rWBK], a
	ret

SummaryNeutralPalette:
	RGB 31, 31, 31
	RGB 20, 23, 26
	RGB  7, 12, 18
	RGB  0,  0,  0

SummaryStatBarTiles:
	FOR fill, SUMMARY_BAR_TILE_COUNT
		db $00, $00
		db $ff, $00
		REPT 4
			db $ff, ($ff << (8 - fill)) & $ff
		ENDR
		db $ff, $00
		db $00, $00
	ENDR
	ASSERT @ - SummaryStatBarTiles == SUMMARY_BAR_TILE_COUNT * TILE_SIZE

SummaryStatPalettes:
	; HP - green
	RGB 31, 31, 31
	RGB 24, 28, 24
	RGB 13, 22, 13
	RGB  4, 19,  6
	; Attack - red
	RGB 31, 31, 31
	RGB 30, 24, 24
	RGB 25, 15, 15
	RGB 23,  5,  6
	; Defense - blue
	RGB 31, 31, 31
	RGB 24, 27, 31
	RGB 14, 20, 29
	RGB  5, 12, 25
	; Speed - amber
	RGB 31, 31, 31
	RGB 31, 29, 21
	RGB 29, 22, 10
	RGB 24, 15,  2
	; Special - violet
	RGB 31, 31, 31
	RGB 29, 25, 31
	RGB 22, 15, 28
	RGB 17,  7, 24
SummaryStatPalettesEnd:
	ASSERT SummaryStatPalettesEnd - SummaryStatPalettes == NUM_STATS * 8

SummaryTypeTextColors:
	table_width 2
	RGB 14, 14, 10 ; NORMAL
	RGB 22,  5,  4 ; FIGHTING
	RGB 10, 10, 23 ; FLYING
	RGB 19,  5, 20 ; POISON
	RGB 19, 10,  3 ; GROUND
	RGB 12, 12, 12 ; ROCK
	RGB  7, 15, 20 ; BIRD
	RGB 12, 16,  3 ; BUG
	RGB 12,  7, 18 ; GHOST
	RGB  9, 13, 15 ; METAL
	REPT UNUSED_TYPES_END - UNUSED_TYPES
		RGB 14, 14, 10
	ENDR
	RGB 24,  7,  2 ; FIRE
	RGB  3, 11, 24 ; WATER
	RGB  3, 17,  5 ; GRASS
	RGB 19, 13,  1 ; ELECTRIC
	RGB 24,  5, 14 ; PSYCHIC_TYPE
	RGB  2, 16, 19 ; ICE
	RGB 13,  6, 25 ; DRAGON
	RGB  7,  5,  9 ; DARK
	assert_table_length NUM_TYPES


; Four move slots, including empty slots and zero remaining PP.
DrawSummaryMovesPage::
	ld a, [wNamedObjectIndex]
	push af
	; Ensure the cursor references a real move (even with empty slots).
	ld a, [wStatusMoveCursor]
	call SummaryFindForward
	ld a, [wStatusMoveDetail]
	and a
	jp nz, .detail
	hlcoord 1, 8
	ld de, .listTitle
	call PlaceString
	hlcoord 14, 8
	ld de, .ppTitle
	call PlaceString
	xor a
	ld [wStatusMoveSlot], a
.loop
	ld a, [wStatusMoveSlot]
	call SummaryGetMoveID
	jr nc, .empty
	; GetMaxPP uses the same WRAM union as wNameBuffer. Print PP first,
	; then fetch the move name and copy it without text-engine callbacks.
	call SummaryMoveRow
	ld de, 14
	add hl, de
	call SummaryPrintMovePP
	call SummaryMoveRow
	inc hl
	call SummaryPrintMoveName
	ld a, [wStatusMoveSlot]
	ld b, a
	ld a, [wStatusMoveCursor]
	cp b
	jr nz, .next
	call SummaryMoveRow
	ld [hl], '▶'
	jr .next
.empty
	call SummaryMoveRow
	inc hl
	ld de, .noMove
	call PlaceString
.next
	ld hl, wStatusMoveSlot
	inc [hl]
	ld a, [hl]
	cp NUM_MOVES
	jp nz, .loop
	jr .done
.detail
	call DrawSummaryMoveDetail
.done
	pop af
	ld [wNamedObjectIndex], a
	ret

.listTitle: db "MOVE@"
.ppTitle: db "PP@"
.noMove: db "---@"

; A = slot. Return move ID in A, carry set only for a valid move.
SummaryGetMoveID:
	ld e, a
	ld d, 0
	ld hl, wLoadedMonMoves
	add hl, de
	ld a, [hl]
	and a
	ret z
	cp NUM_ATTACKS + 1
	ret

; A = slot. Carry set for a valid move; copy its real six-byte record.
SummaryLoadMove:
	call SummaryGetMoveID
	ret nc
	dec a
	ld hl, Moves
	ld bc, MOVE_LENGTH
	call AddNTimes
	ld de, wStatusMoveRecord
	ld bc, MOVE_LENGTH
	farcopy_data9 Moves
	scf
	ret

; HL = name destination. Names contain ordinary font tiles, not text
; commands. Keep the 12-cell field bounded and independent of text speed.
SummaryPrintMoveName:
	push hl
	ld a, [wStatusMoveSlot]
	call SummaryGetMoveID
	jr nc, .invalid
	ld [wNamedObjectIndex], a
	call GetMoveName
	pop hl
	ld b, MOVE_NAME_LENGTH - 2
.copy
	ld a, [de]
	cp '@'
	ret z
	ld [hli], a
	inc de
	dec b
	jr nz, .copy
	ret
.invalid
	pop hl
	ret

; HL = column 0 of the slot's name row (9, 11, 13, 15).
SummaryMoveRow:
	ld a, [wStatusMoveSlot]
SummaryMoveCursorAddress:
	ld hl, wTileMap + 9 * SCREEN_WIDTH
	ld bc, SCREEN_WIDTH * 2
	jp AddNTimes

; Preserve the battle type scratch used by the existing type printer.
SummaryPrintMoveType:
	ld a, [wPlayerMoveType]
	push af
	ld a, [wStatusMoveRecord + MOVE_TYPE]
	ld [wPlayerMoveType], a
	predef PrintMoveType
	pop af
	ld [wPlayerMoveType], a
	ret

; HL = left edge of the five-cell PP fraction.
SummaryPrintMovePP:
	push hl
	ld a, [wCurrentMenuItem]
	push af
	ld a, [wStatusMoveSlot]
	ld [wCurrentMenuItem], a
	callfar GetMaxPP
	pop af
	ld [wCurrentMenuItem], a
	ld a, [wStatusMoveSlot]
	ld e, a
	ld d, 0
	ld hl, wLoadedMonPP
	add hl, de
	ld a, [hl]
	and PP_MASK
	ld [wStatusScreenCurrentPP], a
	pop hl
	ld de, wStatusScreenCurrentPP
	lb bc, 1, 2
	call PrintNumber
	ld [hl], '/'
	inc hl
	ld de, wMaxPP
	lb bc, 1, 2
	jp PrintNumber

DrawSummaryMoveDetail:
	ld a, [wStatusMoveCursor]
	ld [wStatusMoveSlot], a
	call SummaryLoadMove
	ret nc
	hlcoord 14, 8
	call SummaryPrintMovePP
	hlcoord 1, 8
	call SummaryPrintMoveName
	hlcoord 1, 9
	call SummaryPrintMoveType
	ld a, [wStatusMoveRecord + MOVE_POWER]
	ld b, a
	ld a, [wStatusMoveRecord + MOVE_EFFECT]
	cp SPECIAL_DAMAGE_EFFECT
	jr z, .variable
	cp BIDE_EFFECT
	jr z, .variable
	ld a, b
	cp 1
	jr z, .variable
	and a
	ld de, .status
	jr z, .category
	ld a, [wStatusMoveRecord + MOVE_TYPE]
	cp SPECIAL
	ld de, .physical
	jr c, .category
	ld de, .special
	jr .category
.variable
	ld de, .variableText
.category
	hlcoord 11, 9
	call PlaceString
	hlcoord 1, 10
	ld de, .powerLabel
	call PlaceString
	ld a, [wStatusMoveRecord + MOVE_EFFECT]
	cp SPECIAL_DAMAGE_EFFECT
	jr z, .varPower
	cp BIDE_EFFECT
	jr z, .varPower
	ld a, [wStatusMoveRecord + MOVE_POWER]
	cp 1
	jr z, .varPower
	and a
	jr z, .noPower
	hlcoord 7, 10
	ld de, wStatusMoveRecord + MOVE_POWER
	lb bc, 1, 3
	call PrintNumber
	jr .accuracy
.varPower
	ld de, .var
	jr .powerText
.noPower
	ld de, .dash
.powerText
	hlcoord 7, 10
	call PlaceString
.accuracy
	hlcoord 11, 10
	ld de, .accuracyLabel
	call PlaceString
	ld a, [wStatusMoveRecord + MOVE_EFFECT]
	cp SWIFT_EFFECT
	jr z, .always
	ld a, [wStatusMoveRecord + MOVE_ACC]
	call SummaryAccuracyPercent
	ld [wStatusScreenCurrentPP], a
	hlcoord 16, 10
	ld de, wStatusScreenCurrentPP
	lb bc, 1, 3
	call PrintNumber
	hlcoord 19, 10
	ld [hl], '%'
	jr .effect
.always
	hlcoord 15, 10
	ld de, .sure
	call PlaceString
.effect
	hlcoord 1, 11
	ld de, .effectLabel
	call PlaceString
	farcall PrintSummaryMoveEffect
	ret

.status: db "STATUS@"
.physical: db "PHYSICAL@"
.special: db "SPECIAL@"
.variableText: db "VARIABLE@"
.powerLabel: db "POWER@"
.accuracyLabel: db "ACC@"
.effectLabel: db "EFFECT@"
.var: db "VAR@"
.dash: db "---@"
.sure: db "SURE@"

; Recover nominal percent from the encoded accuracy (same as Move Dex).
SummaryAccuracyPercent:
	ld e, a
	ld d, 0
	ld hl, 254
	ld b, 100
.multiply
	add hl, de
	dec b
	jr nz, .multiply
	ld de, -255
	ld b, 0
.divide
	add hl, de
	jr nc, .done
	inc b
	jr .divide
.done
	ld a, b
	ret

SummaryMoveNext::
	ld d, 1
	jr SummaryStepMoveCursor

SummaryMovePrevious::
	ld d, -1

; Only edit the two arrow tiles. The normal VBlank BG transfer
; will display the changes without reloading the page or palettes.
SummaryStepMoveCursor:
	ld a, [wStatusMoveCursor]
	push af
	add d
	call SummaryFindMove
	ld b, a ; new slot (or unchanged when no other move is available)
	pop af ; old slot
	cp b
	ret z
	call SummaryMoveCursorAddress
	ld [hl], ' '
	ld a, [wStatusMoveCursor]
	call SummaryMoveCursorAddress
	ld [hl], '▶'
	ret

SummaryFindForward:
	ld d, 1
SummaryFindMove:
	ASSERT NUM_MOVES == 4
	ld c, NUM_MOVES
.loop
	and NUM_MOVES - 1
	ld b, a
	push bc
	push de
	ld e, a
	ld d, 0
	ld hl, wLoadedMonMoves
	add hl, de
	ld a, [hl]
	pop de
	pop bc
	and a
	jr z, .next
	cp NUM_ATTACKS + 1
	jr c, .found
.next
	ld a, b
	add d
	dec c
	jr nz, .loop
	xor a
	ld [wStatusMoveCursor], a
	ret
.found
	ld a, b
	ld [wStatusMoveCursor], a
	ret

SummaryToggleMoveDetail::
	ld a, [wStatusMoveDetail]
	and a
	jr nz, .close
	ld a, [wStatusMoveCursor]
	call SummaryLoadMove
	ret nc
	ld a, 1
	ld [wStatusMoveDetail], a
	scf
	ret
.close
	xor a
	ld [wStatusMoveDetail], a
	scf
	ret

ApplySummaryMovePalettes:
	ld a, [wStatusMoveDetail]
	and a
	ret z ; list names and PP use the neutral summary palette
	ld a, [wStatusMoveRecord + MOVE_TYPE]
	ld b, 3
	ld hl, W2_TilesetPaletteMap + 9 * SCREEN_WIDTH + 1
	jp SummaryColorType

; The summary may also be opened by the PC or for a daycare mon.
; Only the player's current party supports this read-only browsing.
; Return carry and A = party count when there are 2..6 members.
SummaryPartyBrowseCount:
	ld a, [wMonDataLocation]
	cp PLAYER_PARTY_DATA
	jr nz, .disabled
	ld a, [wPartyCount]
	cp 2
	jr c, .disabled
	cp PARTY_LENGTH + 1
	ret
.disabled
	and a
	ret

DrawSummaryPartyBrowseHint::
	call SummaryPartyBrowseCount
	ret nc
	hlcoord 9, 6
	ld de, .hint
	jp PlaceString

.hint: db "SEL/ST MON@"

SummaryPartyPrevious::
	ld d, -1
	jr SummaryPartyStep

SummaryPartyNext::
	ld d, 1

; Carry means a different valid party slot has been selected.
; Wrap at the ends, never select the party menu's CANCEL entry.
SummaryPartyStep:
	call SummaryPartyBrowseCount
	ret nc
	ld b, a
	ld a, [wWhichPokemon]
	cp b
	jr nc, .disabled
	add d
	cp b
	jr c, .store
	cp $ff
	jr nz, .first
	ld a, b
	dec a
	jr .store
.first
	xor a
.store
	ld [wWhichPokemon], a
	scf
	ret
.disabled
	and a
	ret

; All trainer EXP data is calculated from the loaded Pokemon and its
; actual growth curve. Never change wLoadedMonExp or battle EXP state.
DrawSummaryTrainerExperience::
	call CalculateSummaryExperience
	hlcoord 1, 11
	ld de, .total
	call PlaceString
	hlcoord 12, 11
	ld de, wLoadedMonExp
	lb bc, 3, 7
	call PrintNumber
	hlcoord 1, 12
	ld de, .remaining
	call PlaceString
	hlcoord 12, 12
	ld de, wSummaryExpRemaining
	lb bc, 3, 7
	call PrintNumber
	hlcoord 1, 13
	ld de, .next
	call PlaceString
	ld a, [wLoadedMonLevel]
	cp MAX_LEVEL
	jr nc, .max
	inc a
	ld [wSummaryExpFloor], a ; the level-floor scratch is no longer needed
	hlcoord 16, 13
	ld de, wSummaryExpFloor
	lb bc, 1, 3
	call PrintNumber
	jr .progress
.max
	hlcoord 16, 13
	ld de, .maxText
	call PlaceString
.progress
	hlcoord 1, 15
	ld de, .progressText
	call PlaceString
	hlcoord 16, 15
	ld de, wSummaryExpPercent
	lb bc, 1, 3
	call PrintNumber
	hlcoord 19, 15
	ld [hl], '%'
	; Convert nominal progress percentage into an 18-cell meter.
	xor a
	ldh [hMultiplicand], a
	ldh [hMultiplicand + 1], a
	ld a, [wSummaryExpPercent]
	ldh [hMultiplicand + 2], a
	ld a, SUMMARY_EXP_BAR_CELLS * 8
	ldh [hMultiplier], a
	call Multiply
	ld a, 100
	ldh [hDivisor], a
	ld b, 4
	call Divide
	ldh a, [hQuotient + 3]
	hlcoord 1, 16
	ld c, SUMMARY_EXP_BAR_CELLS
	jp DrawSummaryMeterTiles

.total: db "TOTAL EXP@"
.remaining: db "TO NEXT@"
.next: db "NEXT LEVEL@"
.maxText: db "MAX@"
.progressText: db "LEVEL PROGRESS@"

CalculateSummaryExperience:
	xor a
	ld hl, wSummaryExpRemaining
	ld bc, 4
	call FillMemory
	ld a, [wLoadedMonLevel]
	cp MAX_LEVEL
	jr c, .calculate
	ld a, 100
	ld [wSummaryExpPercent], a
	ret
.calculate
	; Level floor. Some growth curves have a negative level-1
	; threshold; clamp it to zero instead of treating it as 24-bit EXP.
	and a
	jr nz, .levelValid
	inc a
.levelValid
	ld d, a
	farcall CalcExperience
	ld hl, hExperience
	ld de, wSummaryExpFloor
	ld bc, 3
	rst _CopyData
	ld a, [wSummaryExpFloor]
	bit 7, a
	jr z, .nextLevel
	xor a
	ld hl, wSummaryExpFloor
	ld bc, 3
	call FillMemory
.nextLevel
	ld a, [wLoadedMonLevel]
	and a
	jr nz, .hasLevel
	inc a
.hasLevel
	inc a
	ld d, a
	farcall CalcExperience
	ld hl, hExperience
	ld de, wSummaryExpRange
	ld bc, 3
	rst _CopyData
	; Remaining EXP = max(next threshold - current, 0).
	ld hl, wSummaryExpRange
	ld de, wSummaryExpRemaining
	ld bc, 3
	rst _CopyData
	ld hl, wSummaryExpRemaining + 2
	ld de, wLoadedMonExp + 2
	call SummarySubtract24
	jr nc, .range
	xor a
	ld hl, wSummaryExpRemaining
	ld bc, 3
	call FillMemory
.range
	; Span = next threshold - current level threshold.
	ld hl, wSummaryExpRange + 2
	ld de, wSummaryExpFloor + 2
	call SummarySubtract24
	ret c
	ld a, [wSummaryExpRange]
	ld hl, wSummaryExpRange + 1
	or [hl]
	inc hl
	or [hl]
	ret z
	; Progress = span - remaining. Clamp at zero for invalid or
	; under-level EXP, and at the complete span for over-level EXP.
	ld hl, wSummaryExpRange
	ld de, wSummaryExpFloor
	ld bc, 3
	rst _CopyData
	ld hl, wSummaryExpFloor + 2
	ld de, wSummaryExpRemaining + 2
	call SummarySubtract24
	ret c
	; Percent = floor(progress * 100 / span).
	; Multiply has a full four-byte product; divide by the three-byte
	; span using at most 100 subtractions, with no 8-bit truncation.
	ld hl, wSummaryExpFloor
	ld a, [hli]
	ldh [hMultiplicand], a
	ld a, [hli]
	ldh [hMultiplicand + 1], a
	ld a, [hl]
	ldh [hMultiplicand + 2], a
	ld a, 100
	ldh [hMultiplier], a
	call Multiply
	ld c, 0
.percentLoop
	ld hl, wSummaryExpRange + 2
	ldh a, [hProduct + 3]
	sub [hl]
	ldh [hProduct + 3], a
	dec hl
	ldh a, [hProduct + 2]
	sbc [hl]
	ldh [hProduct + 2], a
	dec hl
	ldh a, [hProduct + 1]
	sbc [hl]
	ldh [hProduct + 1], a
	ldh a, [hProduct]
	sbc 0
	ldh [hProduct], a
	jr c, .percentDone
	inc c
	ld a, c
	cp 100
	jr c, .percentLoop
.percentDone
	ld a, c
	ld [wSummaryExpPercent], a
	ret

; Subtract a three-byte big-endian value at DE from HL in place.
; Call with pointers to low bytes. Carry means unsigned underflow.
SummarySubtract24:
	ld b, 3
	and a
.loop
	ld a, [de]
	ld c, a
	ld a, [hl]
	sbc c
	ld [hld], a
	dec de
	dec b
	jr nz, .loop
	ret

; Render into wTileMap with automatic BG transfers paused. The caller
; re-enables transfers after the tilemap and CGB attributes are ready.
ClearSummaryMonCanvas::
	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, ' '
	jp FillMemory

ClearSummaryPageCanvas::
	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 8, 0
	ld bc, SCREEN_WIDTH - 8
	ld a, ' '
	call FillMemory
	hlcoord 0, 8
	ld bc, (SCREEN_HEIGHT - 8) * SCREEN_WIDTH
	ld a, ' '
	jp FillMemory
