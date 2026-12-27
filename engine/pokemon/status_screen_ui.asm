; Summary-only graphics live immediately after the 7x7 portrait.
; Do not overwrite the loaded front picture or the HUD/font tiles.
DEF SUMMARY_BAR_TILE_BASE EQU PIC_SIZE
DEF SUMMARY_BAR_TILE_COUNT EQU 9
DEF SUMMARY_BAR_CELLS EQU 5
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

; Actual stat is a big-endian word. One pixel per 10 points,
; rounded up for nonzero values, saturation at 400.
DrawSummaryStatBar:
	push hl
	ld a, [de]
	ld h, a
	inc de
	ld a, [de]
	ld l, a
	ld bc, 10
	ld e, 0
.count
	ld a, h
	or l
	jr z, .done
	inc e
	ld a, e
	cp SUMMARY_BAR_CELLS * 8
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
	pop hl
	ld c, SUMMARY_BAR_CELLS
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

; Base palette command installs the portrait, HP and EXP palettes.
; Replace only the UI palette and page-specific attributes here.
ApplySummaryPagePalettes::
	ld a, [wStatusScreenPage]
	push af
	ld a, 2
	ldh [rWBK], a
	ld hl, SummaryNeutralPalette
	ld de, W2_BgPaletteData + 2 * 8
	ld bc, 8
	rst _CopyData
	; Keep the portrait, HP and EXP tile backgrounds consistent with
	; the white summary canvas without altering their foregrounds.
	ld hl, W2_BgPaletteData
	ld a, $ff
	ld [hli], a
	ld [hl], $7f
	ld hl, W2_BgPaletteData + 8
	ld [hli], a
	ld [hl], $7f
	ld hl, W2_BgPaletteData + 4 * 8
	ld [hli], a
	ld [hl], $7f
	xor a
	ldh [rWBK], a
	pop af
	and a
	jr z, .profile
	dec a
	jr z, .stats
	jr .refresh
.profile
	ld a, [wMonHType1]
	ld b, 3
	ld hl, W2_TilesetPaletteMap + 11 * SCREEN_WIDTH + 10
	call SummaryColorType
	ld a, [wMonHType1]
	ld b, a
	ld a, [wMonHType2]
	cp b
	jr z, .refresh
	ld b, 5
	ld hl, W2_TilesetPaletteMap + 13 * SCREEN_WIDTH + 10
	call SummaryColorType
	jr .refresh
.stats
	ld a, 2
	ldh [rWBK], a
	ld hl, SummaryStatPalettes
	ld de, W2_BgPaletteData + SUMMARY_BAR_PALETTE_BASE * 8
	ld bc, NUM_STATS * 8
	rst _CopyData
	ld hl, W2_TilesetPaletteMap + 9 * SCREEN_WIDTH + 10
	ld de, SCREEN_WIDTH - SUMMARY_BAR_CELLS
	ld b, NUM_STATS
	ld a, SUMMARY_BAR_PALETTE_BASE
.row
	ld c, SUMMARY_BAR_CELLS
.cell
	ld [hli], a
	dec c
	jr nz, .cell
	add hl, de
	inc a
	dec b
	jr nz, .row
	xor a
	ldh [rWBK], a
.refresh
	ld a, 2
	ldh [rWBK], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	xor a
	ldh [rWBK], a
	ret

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
