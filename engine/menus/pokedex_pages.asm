; Lost Horizons Pokédex detail pages.
; The overview entry stays in its original module. New pages share its
; navigation and read the existing gameplay data rather than duplicating it.

DEF DEX_STAT_BAR_CELLS EQU 5
DEF DEX_STAT_BAR_TILE_COUNT EQU 9

; Count only real Pokédex bits, not the unused high bits in the last byte.
; A full debug flag array must report 251, not overflow the 8-bit counter.
CountPokedexSeenBits::
	ld hl, wPokedexSeen
	jr CountPokedexFlagBits

CountPokedexOwnedBits::
	ld hl, wPokedexOwned
CountPokedexFlagBits:
	ld b, NUM_POKEMON
	ld c, 0
.byte
	ld a, [hli]
	ld d, 8
.bit
	srl a
	jr nc, .next
	inc c
.next
	dec b
	jr z, .done
	dec d
	jr nz, .bit
	jr .byte
.done
	ld a, c
	ld [wNumSetBits], a
	ret

; Load the original thin-frame tiles once on entering a detail page.
; Scrolling and nested move detail screens only redraw the tilemap.
DrawPokedexDetailFrame::
	xor a
	ldh [rVBK], a
	ld de, PokedexDetailFrameGfx
	ld hl, vChars2 tile DEX_FRAME_TOP_LEFT
	load_vram_bank9 PokedexDetailFrameGfx, (PokedexDetailFrameGfxEnd - PokedexDetailFrameGfx) / TILE_SIZE
	call CopyVideoData9

PlacePokedexDetailFrame:
	hlcoord 0, 0
	ld de, 1
	lb bc, DEX_FRAME_TOP, SCREEN_WIDTH
	call DrawPokedexDetailTileLine

	hlcoord 0, 17
	ld b, DEX_FRAME_BOTTOM
	call DrawPokedexDetailTileLine

	hlcoord 0, 1
	ld de, SCREEN_WIDTH
	lb bc, DEX_FRAME_LEFT, SCREEN_HEIGHT - 2
	call DrawPokedexDetailTileLine

	hlcoord 19, 1
	ld b, DEX_FRAME_RIGHT
	call DrawPokedexDetailTileLine

	ld a, DEX_FRAME_TOP_LEFT
	ldcoord_a 0, 0
	ld a, DEX_FRAME_TOP_RIGHT
	ldcoord_a 19, 0
	ld a, DEX_FRAME_BOT_LEFT
	ldcoord_a 0, 17
	ld a, DEX_FRAME_BOT_RIGHT
	ldcoord_a 19, 17
	ret

; The interactive overview keeps its species palette (slot 0) intact.
; Reapply only the named UI regions after a shiny/normal palette refresh.
ApplyDexInfoPaletteMap::
	call LoadDexEvolutionTextPalettes
	hlcoord 9, 2
	ld b, DEX_EVO_SELECTED_PALETTE
	ld c, 10
	call ColorDexEvolutionTextRange

	hlcoord 9, 3
	ld b, DEX_EVO_REQUIREMENT_PALETTE
	ld c, 5
	call ColorDexEvolutionTextRange
	hlcoord 9, 6
	ld b, DEX_EVO_REQUIREMENT_PALETTE
	ld c, 2
	call ColorDexEvolutionTextRange
	hlcoord 9, 7
	ld b, DEX_EVO_REQUIREMENT_PALETTE
	ld c, 2
	call ColorDexEvolutionTextRange
	hlcoord 9, 8
	ld b, DEX_EVO_REQUIREMENT_PALETTE
	ld c, 10
	call ColorDexEvolutionTextRange
	hlcoord 1, 9
	ld b, DEX_EVO_REQUIREMENT_PALETTE
	ld c, SCREEN_WIDTH - 2
	call ColorDexEvolutionTextRange
	jp RefreshDexEvolutionPaletteMap

DrawPokedexDetailTileLine:
	push bc
	push de
.loop
	ld [hl], b
	add hl, de
	dec c
	jr nz, .loop
	pop de
	pop bc
	ret

; Original 2bpp line art: one-pixel frame and divider. All strokes use
; palette colour 2 consistently; colour zero is the background.
PokedexDetailFrameGfx:
	; TOP_LEFT
	db $00, $00, $00, $7f, $00, $40, $00, $40
	db $00, $40, $00, $40, $00, $40, $00, $40
	; TOP
	db $00, $00, $00, $ff, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00
	; TOP_RIGHT
	db $00, $00, $00, $fe, $00, $02, $00, $02
	db $00, $02, $00, $02, $00, $02, $00, $02
	; LEFT
	db $00, $40, $00, $40, $00, $40, $00, $40
	db $00, $40, $00, $40, $00, $40, $00, $40
	; RIGHT
	db $00, $02, $00, $02, $00, $02, $00, $02
	db $00, $02, $00, $02, $00, $02, $00, $02
	; BOT_LEFT
	db $00, $40, $00, $40, $00, $40, $00, $40
	db $00, $40, $00, $40, $00, $7f, $00, $00
	; BOTTOM
	db $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $ff, $00, $00
	; BOT_RIGHT
	db $00, $02, $00, $02, $00, $02, $00, $02
	db $00, $02, $00, $02, $00, $fe, $00, $00
	; DIV_LEFT
	db $00, $40, $00, $40, $00, $40, $00, $40
	db $00, $7f, $00, $40, $00, $40, $00, $40
	; DIVIDER
	db $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $ff, $00, $00, $00, $00, $00, $00
	; DIV_RIGHT
	db $00, $02, $00, $02, $00, $02, $00, $02
	db $00, $fe, $00, $02, $00, $02, $00, $02
PokedexDetailFrameGfxEnd:
	ASSERT PokedexDetailFrameGfxEnd - PokedexDetailFrameGfx == (DEX_FRAME_DIV_RIGHT - DEX_FRAME_TOP_LEFT + 1) * TILE_SIZE
	ASSERT DEX_FRAME_DIV_RIGHT < $60

; Print a stat label, a right-aligned three-digit value, and its meter.
MACRO dex_stat_row
	hlcoord 2, \1
	ld de, \2
	call PlaceString
	hlcoord 9, \1
	ld de, \3
	lb bc, 1, 3
	call PrintNumber
	hlcoord 13, \1
	ld de, \3
	call DrawPokedexStatBar
ENDM

MACRO dex_number_row
	hlcoord 2, \1
	ld de, \2
	call PlaceString
	hlcoord 14, \1
	ld de, \3
	lb bc, 1, 3
	call PrintNumber
ENDM

; Entry: wPokedexNum is the internal species index.
; Preserve that index since it is also used by the detail navigator.
DrawPokedexStatsPage::
	ld a, [wPokedexNum]
	push af
	xor a
	ldh [hAutoBGTransferEnabled], a
	; No portrait on this page: use the normal dex UI palette everywhere.
	call InitDexEvolutionPaletteMap

	hlcoord 2, 1
	ld de, .title
	call PlaceString
	call GetMonName
	hlcoord 2, 2
	call PlaceString

	predef IndexToPokedex
	hlcoord 13, 2
	ld [hl], '№'
	hlcoord 15, 2
	ld de, wPokedexNum
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber

	; Detailed statistics unlock once the species has been obtained.
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, FLAG_TEST
	ld hl, wPokedexOwned
	predef FlagActionPredef
	ld a, c
	and a
	jp z, .locked

	pop af
	ld [wPokedexNum], a
	ld [wCurSpecies], a
	push af

	; Use the game's existing type-name renderer. It also loads wMonHeader
	; via GetMonHeader, including the full-bank base-stat lookup.
	hlcoord 2, 3
	ld de, .type
	call PlaceString
	hlcoord 8, 3
	predef PrintMonType
	call ColorDexStatTypes

	; Bars use the first nine front-picture tiles. This page has no
	; portrait, and returning to overview reloads all front-picture tiles.
	ld de, PokedexStatBarTiles
	ld hl, vFrontPic
	ld bc, BANK(PokedexStatBarTiles)
	srl b
	ld b, c
	ld c, DEX_STAT_BAR_TILE_COUNT
	call CopyVideoData9

	dex_stat_row 6, .hp, wMonHBaseHP
	dex_stat_row 7, .attack, wMonHBaseAttack
	dex_stat_row 8, .defense, wMonHBaseDefense
	dex_stat_row 9, .speed, wMonHBaseSpeed
	dex_stat_row 10, .special, wMonHBaseSpecial
	call LoadDexStatBarPalettes

	hlcoord 2, 11
	ld de, .total
	call PlaceString
	ld hl, wMonHBaseStats
	ld bc, 0
	ld e, NUM_STATS
.sumLoop
	ld a, [hli]
	add c
	ld c, a
	jr nc, .noCarry
	inc b
.noCarry
	dec e
	jr nz, .sumLoop
	; PrintNumber expects the high byte first. Reverse the register word
	; before pushing it, then pass the temporary stack address as DE.
	ld a, b
	ld b, c
	ld c, a
	push bc
	ld hl, sp+0
	ld d, h
	ld e, l
	hlcoord 13, 11
	lb bc, 2, 4
	call PrintNumber
	pop bc

	dex_number_row 12, .catchRate, wMonHCatchRate
	dex_number_row 13, .baseExp, wMonHBaseEXP

	hlcoord 2, 14
	ld de, .growth
	call PlaceString
	ld a, [wMonHGrowthRate]
	cp NUM_GROWTH_RATES
	jr nc, .footer
	ld hl, PokedexGrowthNames
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld e, a
	ld d, [hl]
	hlcoord 9, 14
	call PlaceString
	jr .footer

.locked
	hlcoord 3, 7
	ld de, .unregistered
	call PlaceString
	hlcoord 3, 9
	ld de, .catchFirst
	call PlaceString

.footer
	hlcoord 2, 15
	ld de, .controls
	call PlaceString
	hlcoord 2, 16
	ld de, .browse
	call PlaceString
	pop af
	ld [wPokedexNum], a
	call RefreshDexEvolutionPaletteMap
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	jp GBPalNormal

.title:        db "STATS 2/5 L/R@"
.type:         db "TYPE@"
.hp:           db "HP@"
.attack:       db "ATTACK@"
.defense:      db "DEFENSE@"
.speed:        db "SPEED@"
.special:      db "SPECIAL@"
.total:        db "TOTAL@"
.catchRate:    db "CATCH RATE@"
.baseExp:      db "BASE EXP@"
.growth:       db "GROWTH@"
.unregistered: db "NO STATS YET@"
.catchFirst:   db "CATCH TO UNLOCK@"
.controls:     db "L/R PAGE  B BACK@"
.browse:       db "UP/DOWN: MON@"

PokedexGrowthNames:
	table_width 2
	dw .medFast
	dw .slFast
	dw .slSlow
	dw .medSlow
	dw .fast
	dw .slow
	assert_table_length NUM_GROWTH_RATES
.medFast: db "MED. FAST@"
.slFast:  db "SL. FAST@"
.slSlow:  db "SL. SLOW@"
.medSlow: db "MED. SLOW@"
.fast:    db "FAST@"
.slow:    db "SLOW@"

; HL = destination, DE = stat byte. 0..255 maps to 0..40 pixels.
; Each meter consists of five 8-pixel cells, using tiles 0..8.
DrawPokedexStatBar:
	ld a, [de]
	push hl
	ld l, a
	ld h, 0
	ld e, l
	ld d, h
	add hl, hl
	add hl, hl
	add hl, de
	ld de, 31 ; round up so every nonzero value has a visible mark
	add hl, de
	REPT 5
		srl h
		rr l
	ENDR
	ld a, l
	pop hl
	ld c, DEX_STAT_BAR_CELLS
.loop
	cp 8
	jr c, .partial
	ld [hl], 8
	sub 8
	jr .next
.partial
	ld [hl], a
	xor a
.next
	inc hl
	dec c
	jr nz, .loop
	ret

; Original meter graphics, nine fill widths. Palette colour 1 is the
; track, colour 3 the fill. Leave the top and bottom rows blank.
PokedexStatBarTiles:
	FOR DexBarFill, DEX_STAT_BAR_TILE_COUNT
		db $00, $00
		db $ff, $00
		REPT 4
			db $ff, ($ff << (8 - DexBarFill)) & $ff
		ENDR
		db $ff, $00
		db $00, $00
	ENDR
PokedexStatBarTilesEnd:
	ASSERT PokedexStatBarTilesEnd - PokedexStatBarTiles == DEX_STAT_BAR_TILE_COUNT * TILE_SIZE


; Five page-local CGB palettes. Slots 0 and 1 are reserved for the
; species portrait and version-specific dex UI. Only meter cells use 2..6.
DEF DEX_STAT_PALETTE_BASE EQU 2
ASSERT NUM_STATS == 5
ASSERT DEX_STAT_PALETTE_BASE + NUM_STATS <= 8

LoadDexStatBarPalettes:
	ld a, 2
	ldh [rWBK], a
	ld hl, DexStatBarPalettes
	ld de, W2_BgPaletteData + DEX_STAT_PALETTE_BASE * 8
	ld b, DexStatBarPalettesEnd - DexStatBarPalettes
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy

	; Match the background of palette 1 exactly (both versions).
	ld a, [W2_BgPaletteData + 8]
	ld c, a
	ld a, [W2_BgPaletteData + 9]
	ld b, a
	ld hl, W2_BgPaletteData + DEX_STAT_PALETTE_BASE * 8
	ld de, 7
	ld a, NUM_STATS
.background
	ld [hl], c
	inc hl
	ld [hl], b
	add hl, de
	dec a
	jr nz, .background

	; The existing five-cell meters occupy columns 13..17, rows 6..10.
	ld hl, W2_TilesetPaletteMap + 6 * SCREEN_WIDTH + 13
	ld de, SCREEN_WIDTH - DEX_STAT_BAR_CELLS
	ld b, NUM_STATS
	ld a, DEX_STAT_PALETTE_BASE
.row
	ld c, DEX_STAT_BAR_CELLS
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
	ret

; RGB555: background (replaced with UI white), pale track, spare
; mid-tone, saturated fill. The current meter tiles use colours 0, 1, 3.
DexStatBarPalettes:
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
DexStatBarPalettesEnd:
	ASSERT DexStatBarPalettesEnd - DexStatBarPalettes == NUM_STATS * 8

; Type labels use the two palette slots not occupied by the UI
; (1) or stat meters (2..6). The portrait page reloads slot 0 as usual.
DEF DEX_TYPE_PALETTE_FIRST EQU 0
DEF DEX_TYPE_PALETTE_SECOND EQU 7
DEF DEX_TYPE_TEXT_WIDTH EQU 8
ASSERT DEX_STAT_PALETTE_BASE + NUM_STATS == DEX_TYPE_PALETTE_SECOND

ColorDexStatTypes:
	ld a, [wMonHType1]
	ld b, DEX_TYPE_PALETTE_FIRST
	ld hl, W2_TilesetPaletteMap + 3 * SCREEN_WIDTH + 8
	call ColorDexTypeText

	ld a, [wMonHType1]
	ld b, a
	ld a, [wMonHType2]
	cp b
	ret z ; no second label for a single-type species
	ld b, DEX_TYPE_PALETTE_SECOND
	ld hl, W2_TilesetPaletteMap + 5 * SCREEN_WIDTH + 8
	jp ColorDexTypeText

; A = gameplay type ID, B = palette slot, HL = attribute-map address.
; Preserve the UI background and recolour only the type-name text.
; No calls or stack operations while WRAM bank 2 is mapped.
ColorDexTypeText:
	cp NUM_TYPES
	jr c, .valid
	xor a ; invalid types use the Normal colour
.valid
	push hl
	add a
	ld e, a
	ld d, 0
	ld hl, DexTypeTextColors
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]

	ld a, b
	add a
	add a
	add a
	ld hl, W2_BgPaletteData
	add l
	ld l, a
	jr nc, .paletteAddress
	inc h
.paletteAddress
	ld a, 2
	ldh [rWBK], a
	ld a, [W2_BgPaletteData + 8]
	ld [hli], a
	ld a, [W2_BgPaletteData + 9]
	ld [hli], a
	; The font uses a dark foreground; use the same hue for all
	; three non-background indices to keep text legible.
	REPT 3
		ld a, e
		ld [hli], a
		ld a, d
		ld [hli], a
	ENDR
	xor a
	ldh [rWBK], a
	pop hl
	ld a, 2
	ldh [rWBK], a
	ld a, b
	ld c, DEX_TYPE_TEXT_WIDTH
.cell
	ld [hli], a
	dec c
	jr nz, .cell
	xor a
	ldh [rWBK], a
	ret

; Indexed by the game's type constants, including prototype BIRD,
; METAL and DARK. Unused IDs mirror the existing Normal-name fallback.
DexTypeTextColors:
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

; Starting moves and the real level-up learnset, without a duplicate table.
DEF DEX_LEARNSET_VISIBLE_ROWS EQU 10

DrawPokedexMovesPage::
	ld a, [wPokedexNum]
	push af
	xor a
	ld [wPokedexLearnsetHasMore], a
	ld [wPokedexVisibleMoves], a
	ldh [hAutoBGTransferEnabled], a

	; Redraw the thin frame after clearing the tilemap.
	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call ClearScreenArea
	call PlacePokedexDetailFrame
	call InitDexEvolutionPaletteMap
	call LoadDexEvolutionTextPalettes ; shared version-tinted selection
	hlcoord 2, 1
	ld de, .title
	call PlaceString
	ld a, [wPokedexNum]
	ld [wNamedObjectIndex], a
	call GetMonName
	hlcoord 2, 2
	call PlaceString
	predef IndexToPokedex
	hlcoord 14, 2
	ld [hl], '№'
	hlcoord 16, 2
	ld de, wPokedexNum
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, FLAG_TEST
	ld hl, wPokedexOwned
	predef FlagActionPredef
	ld a, c
	and a
	jp z, .locked

	pop af
	ld [wPokedexNum], a
	ld [wCurSpecies], a
	push af
	call GetMonHeader

	hlcoord 2, 3
	ld de, .columns
	call PlaceString

	ld a, [wPokedexLearnsetOffset]
	ld b, a ; logical entry index (starting moves precede level-up moves)
	ld c, DEX_LEARNSET_VISIBLE_ROWS
	hlcoord 2, 4
.rowLoop
	push bc
	push hl
	ld e, b
	call GetPokedexLevelMove
	ld a, d
	and a
	jr z, .endRows
	ld hl, wPokedexVisibleMoves
	inc [hl]
	pop hl
	push hl
	push de ; little endian: move at SP, level at SP+1
	ld hl, sp+1
	ld d, h
	ld e, l
	ld hl, sp+2 ; saved destination tilemap coordinate
	ld a, [hli]
	ld h, [hl]
	ld l, a
	lb bc, 1, 3
	call PrintNumber

	pop de ; recover move ID
	pop hl ; row start
	push hl
	ld bc, 5
	add hl, bc ; align names with the machine and standalone lists
	push hl
	ld a, [wPokedexNum]
	push af
	ld a, e
	ld [wNamedObjectIndex], a
	call GetMoveName ; wNamedObjectIndex aliases wPokedexNum
	pop af
	ld [wPokedexNum], a
	pop hl
	call PlaceString
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	inc b
	dec c
	jr nz, .rowLoop

	; The next entry determines whether Down may scroll the list.
	ld e, b
	call GetPokedexLevelMove
	ld a, d
	and a
	jr z, .scrollStatus
	ld a, 1
	ld [wPokedexLearnsetHasMore], a
	jr .scrollStatus
.endRows
	pop hl
	pop bc
	; Show a message when the species truly has no starting or level moves.
	ld a, b
	and a
	jr nz, .scrollStatus
	hlcoord 3, 7
	ld de, .noMoves
	call PlaceString

.scrollStatus
	ld a, [wPokedexLearnsetOffset]
	and a
	jr z, .checkMore
	hlcoord 2, 14
	ld de, .above
	call PlaceString
.checkMore
	ld a, [wPokedexLearnsetHasMore]
	and a
	jr z, .footer
	hlcoord 12, 14
	ld de, .below
	call PlaceString
	jr .footer

.locked
	hlcoord 3, 7
	ld de, .unknown
	call PlaceString
	hlcoord 3, 9
	ld de, .catchFirst
	call PlaceString
.footer
	call DrawPokedexMoveListCursor
	ld a, [wPokedexVisibleMoves]
	and a
	jr z, .browseHint
	hlcoord 2, 15
	ld de, .selectMove
	call PlaceString
.browseHint
	hlcoord 2, 16
	ld de, .browse
	call PlaceString
	pop af
	ld [wPokedexNum], a
	ld [wNamedObjectIndex], a
	call RefreshDexEvolutionPaletteMap
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	jp GBPalNormal

.title:      db "MOVES 3/5 L/R@"
.columns:    db "LV   MOVE@"
.noMoves:    db "NO MOVES LISTED@"
.above:      db "UP MORE@"
.below:      db "MORE ▼@"
.unknown:    db "NO MOVES YET@"
.catchFirst: db "CATCH TO UNLOCK@"
.selectMove: db "A MOVE  B BACK@"
.browse:     db "SEL/START MON@"

; E = zero-based logical row. wMonHeader and wPokedexNum describe the
; current species. Return D = level, E = move; D = 0 at the end.
; Starting moves are displayed as level 1; skip empty starting slots.
GetPokedexLevelMove:
	ld c, e
	ld hl, wMonHMoves
	ld b, NUM_MOVES
.startingMoves
	ld a, [hli]
	and a
	jr z, .nextStarting
	ld e, a
	ld a, c
	and a
	jr nz, .skipStarting
	ld d, 1
	ret
.skipStarting
	dec c
.nextStarting
	dec b
	jr nz, .startingMoves

	ld a, [wPokedexNum]
	dec a
	cp NUM_POKEMON_INDEXES
	jr nc, .end
	push bc
	ld hl, EvosMovesPointerTable
	ld b, 0
	add a
	rl b
	ld c, a
	add hl, bc
	call ReadPokedexEvoByte
	ld e, a
	call ReadPokedexEvoByte
	ld h, a
	ld l, e
	pop bc

	; Skip one whole evolution record at a time, not arbitrary zeroes
	; in item or level fields. Use the original gameplay table encoding.
.skipEvolution
	call ReadPokedexEvoByte
	and a
	jr z, .readMove
	cp EVOLVE_ITEM
	jr z, .item
	cp EVOLVE_LEVEL
	jr z, .skipTwo
	cp EVOLVE_TRADE
	jr nz, .end
	jr .skipTwo
.item
	inc hl
.skipTwo
	inc hl
	inc hl
	jr .skipEvolution

.readMove
	call ReadPokedexEvoByte
	and a
	jr z, .end
	ld d, a
	call ReadPokedexEvoByte
	ld e, a
	ld a, c
	and a
	ret z
	dec c
	jr .readMove
.end
	ld de, 0
	ret

; Read one byte from the existing evolution/learnset section.
; HL = ROMX pointer, returns A and increments HL; preserves BC and DE.
; Use a stack far-pointer descriptor and one scratch byte, so this works
; even when the data bank differs from the page engine's bank.
ReadPokedexEvoByte:
	push bc
	push de
	push hl ; scratch (low byte overwritten by the copied byte)
	push hl ; source pointer
	ld bc, BANK(EvosMovesPointerTable)
	push bc ; descriptor bank word
	ld hl, sp+4
	ld d, h
	ld e, l
	ld hl, sp+0
	ld bc, 1
	call FarCopyData9
	pop bc ; bank word
	pop hl ; original ROMX pointer
	pop bc ; copied byte in C
	ld a, c
	inc hl
	pop de
	pop bc
	ret


; The evolution page lists every edge in the selected species' connected
; family, including branching evolutions and multiple possible parents.
DEF DEX_FAMILY_SET_BYTES EQU 32
DEF DEX_FAMILY_EDGE_SIZE EQU 5
DEF DEX_FAMILY_VISIBLE_LINKS EQU 2
DEF DEX_EVO_ICON_BASE EQU $40
DEF DEX_EVO_ICON_PALETTE_BASE EQU 2
DEF DEX_EVO_SELECTED_PALETTE EQU 6
DEF DEX_EVO_REQUIREMENT_PALETTE EQU 7
ASSERT DEX_EVO_ICON_PALETTE_BASE + DEX_FAMILY_VISIBLE_LINKS * 2 == DEX_EVO_SELECTED_PALETTE
ASSERT NAME_LENGTH <= SCREEN_WIDTH - 5
ASSERT DEX_EVO_ICON_BASE + 4 * DEX_FAMILY_VISIBLE_LINKS * 2 <= DEX_FRAME_TOP_LEFT
ASSERT DEX_EVO_ICON_PALETTE_BASE + DEX_FAMILY_VISIBLE_LINKS * 2 <= 8

DrawPokedexEvolutionPage::
	ASSERT BANK(PokedexEvolutionEdges) == BANK(DrawPokedexEvolutionPage)
	ld a, [wPokedexNum]
	push af
	xor a
	ld [wPokedexLearnsetHasMore], a
	ldh [hAutoBGTransferEnabled], a

	; Clear the complete tilemap and restore the shared thin frame.
	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call ClearScreenArea
	call PlacePokedexDetailFrame
	call InitDexEvolutionPaletteMap
	hlcoord 2, 1
	ld de, .title
	call PlaceString
	ld a, [wPokedexNum]
	ld [wNamedObjectIndex], a
	call GetMonName
	hlcoord 2, 2
	call PlaceString
	predef IndexToPokedex
	hlcoord 14, 2
	ld [hl], '№'
	hlcoord 16, 2
	ld de, wPokedexNum
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, FLAG_TEST
	ld hl, wPokedexOwned
	predef FlagActionPredef
	ld a, c
	and a
	jp z, .locked

	pop af
	ld [wPokedexNum], a
	push af
	call LoadDexEvolutionTextPalettes

	; Temporary family membership bitset lives on the stack, not in
	; the save or in a menu buffer that a name lookup might overwrite.
	add sp, -DEX_FAMILY_SET_BYTES
	ld hl, sp+0
	ld a, l
	ld [wPokedexFamilySetPtr], a
	ld a, h
	ld [wPokedexFamilySetPtr + 1], a
	ld bc, DEX_FAMILY_SET_BYTES
	xor a
	call FillMemory
	ld a, [wPokedexNum]
	call SetDexFamilyMember
	call BuildDexEvolutionFamily

	ld a, [wPokedexLearnsetOffset]
	ld e, a
	ld d, 0 ; icon slots 0 and 1
	hlcoord 5, 4
	call DrawDexEvolutionCard
	and a
	jr z, .noLinks

	ld a, [wPokedexLearnsetOffset]
	inc a
	ld e, a
	ld d, 2 ; icon slots 2 and 3
	hlcoord 5, 9
	call DrawDexEvolutionCard
	and a
	jr z, .scrollStatus

	; A light divider separates two complete evolution links.
	hlcoord 2, 8
	ld de, 1
	lb bc, DEX_FRAME_DIVIDER, SCREEN_WIDTH - 4
	call DrawPokedexDetailTileLine

	ld a, [wPokedexLearnsetOffset]
	add DEX_FAMILY_VISIBLE_LINKS
	ld e, a
	call FindDexFamilyLink
	and a
	jr z, .scrollStatus
	ld a, 1
	ld [wPokedexLearnsetHasMore], a
	jr .scrollStatus

.noLinks
	hlcoord 3, 8
	ld de, .noEvolution
	call PlaceString
.scrollStatus
	ld a, [wPokedexLearnsetOffset]
	and a
	jr z, .checkMore
	hlcoord 2, 15
	ld de, .above
	call PlaceString
.checkMore
	ld a, [wPokedexLearnsetHasMore]
	and a
	jr z, .releaseSet
	hlcoord 10, 15
	ld de, .below
	call PlaceString
.releaseSet
	add sp, DEX_FAMILY_SET_BYTES
	xor a
	ld [wPokedexFamilySetPtr], a
	ld [wPokedexFamilySetPtr + 1], a
	jr .footer

.locked
	hlcoord 3, 7
	ld de, .unknown
	call PlaceString
	hlcoord 3, 9
	ld de, .catchFirst
	call PlaceString
.footer
	; The directional hints above are drawn only when a page can scroll.
	hlcoord 2, 16
	ld de, .browse
	call PlaceString
	pop af
	ld [wPokedexNum], a
	ld [wNamedObjectIndex], a
	call RefreshDexEvolutionPaletteMap
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	jp GBPalNormal

.title:       db "EVOS 4/5 L/R@"
.noEvolution: db "NO EVOLUTIONS@"
.above:       db "UP MORE@"
.below:       db "DOWN MORE@"
.unknown:     db "NO EVO DATA YET@"
.catchFirst:  db "CATCH TO UNLOCK@"
.browse:      db "SEL/START MON@"

; Expand across each edge in either direction until no new species can be
; added. Unlike a single-parent walk this also includes alternate parents.
BuildDexEvolutionFamily:
.pass
	ld hl, PokedexEvolutionEdges
	ld d, 0 ; changed during this pass
.scan
	ld a, [hli] ; source, zero marks end
	and a
	jr z, .endPass
	ld b, a
	inc hl ; method
	inc hl ; requirement
	inc hl ; minimum level
	ld a, [hli] ; destination
	ld c, a
	ld a, b
	call TestDexFamilyMember
	jr nz, .sourceKnown
	ld a, c
	call TestDexFamilyMember
	jr z, .scan
	ld a, b
	call SetDexFamilyMember
	ld d, 1
	jr .scan
.sourceKnown
	ld a, c
	call TestDexFamilyMember
	jr nz, .scan
	ld a, c
	call SetDexFamilyMember
	ld d, 1
	jr .scan
.endPass
	ld a, d
	and a
	jr nz, .pass
	ret

; A = internal species (1..255). Return mask in A and address in HL.
; Test/set wrappers save the caller's registers.
DexFamilyBitAddress:
	dec a
	ld b, a
	and 7
	ld c, a
	ld a, 1
	jr z, .maskReady
.maskLoop
	add a
	dec c
	jr nz, .maskLoop
.maskReady
	ld c, a
	ld a, b
	srl a
	srl a
	srl a
	ld e, a
	ld d, 0
	ld a, [wPokedexFamilySetPtr]
	ld l, a
	ld a, [wPokedexFamilySetPtr + 1]
	ld h, a
	add hl, de
	ld a, c
	ret

TestDexFamilyMember:
	push bc
	push de
	push hl
	call DexFamilyBitAddress
	and [hl]
	pop hl
	pop de
	pop bc
	ret

SetDexFamilyMember:
	push bc
	push de
	push hl
	call DexFamilyBitAddress
	or [hl]
	ld [hl], a
	pop hl
	pop de
	pop bc
	ret

; E = logical edge index, A = nonzero on success, HL = full edge pointer.
; List root evolutions first, then links from evolved species. All current
; families have at most two evolution steps, including branching families.
FindDexFamilyLink:
	ld d, 0 ; pass 0: roots; pass 1: evolved sources
.startPass
	ld hl, PokedexEvolutionEdges
.loop
	ld a, [hl]
	and a
	jr z, .endPass
	call TestDexFamilyMember
	jr z, .next
	ld a, [hl]
	call DexEvolutionHasParent
	cp d
	jr nz, .next
	ld a, e
	and a
	jr z, .found
	dec e
.next
	ld bc, DEX_FAMILY_EDGE_SIZE
	add hl, bc
	jr .loop
.endPass
	ld a, d
	and a
	jr nz, .missing
	inc d
	jr .startPass
.missing
	xor a
	ret
.found
	ld a, 1
	ret

; A = internal species. Return 1 if any evolution leads to it, otherwise 0.
; Preserve the edge pointer and both the pass and logical index in DE.
DexEvolutionHasParent:
	push bc
	push hl
	ld c, a
	ld hl, PokedexEvolutionEdges
.loop
	ld a, [hli]
	and a
	jr z, .done
	inc hl
	inc hl
	inc hl
	ld a, [hli]
	cp c
	jr nz, .loop
	ld a, 1
.done
	pop hl
	pop bc
	ret

; HL = name coordinate (column 5), E = logical edge, D = first icon slot.
; Draw the text and then the two 16x16 party icons. No OAM is used, so
; leaving the page does not require restoring sprite state.
DrawDexEvolutionCard:
	push hl
	push de
	call DrawDexEvolutionLink
	pop de
	pop hl
	and a
	ret z
	ld bc, -4
	add hl, bc ; icon column 1, with space before the selected marker
	call DrawDexEvolutionIconsForLink
	ld a, 1
	ret

; HL = name coordinate, E = logical family edge number.
; The downward arrow and requirement connect two named stages.
DrawDexEvolutionLink:
	push hl
	call FindDexFamilyLink
	and a
	jr z, .missing
	pop de
	push hl ; record pointer
	push de ; row coordinate
	ld a, [hl]
	ld h, d
	ld l, e
	call DrawDexEvolutionName

	pop hl
	pop de
	push de
	push hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	push hl
	push de
	ld b, DEX_EVO_REQUIREMENT_PALETTE
	ld c, SCREEN_WIDTH - 6 ; columns 5..18, including arrow
	call ColorDexEvolutionTextRange
	pop de
	pop hl
	ld [hl], '▼'
	inc hl
	inc hl
	call DrawDexEvolutionCondition

	pop hl
	pop de
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	inc de
	inc de
	inc de
	inc de
	ld a, [de]
	call DrawDexEvolutionName
	ld a, 1
	ret
.missing
	pop hl
	xor a
	ret

; HL = tilemap position, A = internal species.
DrawDexEvolutionName:
	; wNamedObjectIndex aliases wPokedexNum. Preserve the viewed species
	; across every name lookup so only its own appearances are highlighted.
	ld b, a
	ld a, [wPokedexNum]
	push af
	ld a, b
	push hl
	push af
	ld a, [wPokedexNum]
	cp b
	jr nz, .notSelected
	dec hl
	ld [hl], '▶'
	ld b, DEX_EVO_SELECTED_PALETTE
	ld c, NAME_LENGTH ; marker plus the full species name field
	call ColorDexEvolutionTextRange
.notSelected
	pop af
	ld [wNamedObjectIndex], a
	call GetMonName
	pop hl
	call PlaceString
	pop af
	ld [wPokedexNum], a
	ret

; HL = icon coordinate, E = logical edge, D = first icon slot.
DrawDexEvolutionIconsForLink:
	push de
	push hl
	call FindDexFamilyLink
	and a
	jr z, .missing
	ld a, [hli]
	inc hl
	inc hl
	inc hl
	ld b, [hl] ; destination species
	pop hl
	pop de
	push bc
	push hl
	push de
	ld e, a
	call DrawDexEvolutionIcon
	pop de
	pop hl
	pop bc
	inc d
	ld e, b
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	jp DrawDexEvolutionIcon
.missing
	pop hl
	pop de
	ret

; Two extra text palettes for this page. Slots 2..5 remain the original
; four independently coloured party icons. Slot 6 is a version-tinted
; selection strip; slot 7 has a neutral background and teal text.
LoadDexEvolutionTextPalettes:
	ld a, 2
	ldh [rWBK], a
	ld hl, DexEvolutionTextPalettes
	ld de, W2_BgPaletteData + DEX_EVO_SELECTED_PALETTE * 8
	ld b, DexEvolutionTextPalettesEnd - DexEvolutionTextPalettes
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy
	; Match the frame/UI's exact background for the requirements row.
	ld a, [W2_BgPaletteData + 8]
	ld [W2_BgPaletteData + DEX_EVO_REQUIREMENT_PALETTE * 8], a
	ld a, [W2_BgPaletteData + 9]
	ld [W2_BgPaletteData + DEX_EVO_REQUIREMENT_PALETTE * 8 + 1], a
	xor a
	ldh [rWBK], a
	ret

; HL = tilemap coordinate, B = slot, C = number of contiguous cells.
; Attribute grid only: the species names and icon tiles stay unchanged.
ColorDexEvolutionTextRange:
	ld d, b
	ld e, c
	ld bc, W2_TilesetPaletteMap - wTileMap
	add hl, bc
	ld a, 2
	ldh [rWBK], a
	ld a, d
.loop
	ld [hli], a
	dec e
	jr nz, .loop
	xor a
	ldh [rWBK], a
	ret

DexEvolutionTextPalettes:
IF DEF(_BLUE)
	RGB 25, 28, 31 ; pale blue selection background
	REPT 3
		RGB  4,  8, 19
	ENDR
ELSE
	RGB 31, 26, 25 ; pale red selection background
	REPT 3
		RGB 19,  5,  5
	ENDR
ENDC
	RGB 31, 31, 31 ; replaced with the UI background
	REPT 3
		RGB  4, 13, 14 ; readable muted teal requirements
	ENDR
DexEvolutionTextPalettesEnd:
	ASSERT DexEvolutionTextPalettesEnd - DexEvolutionTextPalettes == 16

; The detail palette command normally reserves the top-left for a large
; portrait. For this page fill the whole static palette grid with text
; palette 1, then reserve individual slots for the two pairs of icons.
InitDexEvolutionPaletteMap:
	ld a, 2
	ldh [rWBK], a
	ld hl, W2_TilesetPaletteMap
	ld bc, SCREEN_AREA
	ld a, 1
	call FillMemory
	xor a
	ld [W2_TileBasedPalettes], a
	ldh [rWBK], a
	ret

RefreshDexEvolutionPaletteMap:
	ld a, 2
	ldh [rWBK], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	xor a
	ldh [rWBK], a
	ret

; HL = icon tilemap coordinate, D = slot (0..3), E = internal species.
; Use the first animation frame from the project's own party icons.
; Missing custom art uses the original category fallback.
DrawDexEvolutionIcon:
	push hl
	push de
	ld a, [wPokedexNum]
	push af
	farcall FindCustomPartyIconGfx
	ld a, e
	and a
	jr nz, .gfxFound
	pop af
	pop de
	push de
	push af
	farcall GetOriginalPartyIconCategory
	farcall GetFallbackPartyIconGfx
.gfxFound
	ld b, d ; source ROM bank low
	ld c, e
	srl c ; source ROM bank high
	ld d, h
	ld e, l ; source graphics
	pop af
	ld [wPokedexNum], a
	pop hl ; H = slot, L = species
	push hl
	ld a, h
	swap a
	add a
	add a ; slot * 4 tiles * 16 bytes
	ld l, a
	ld h, HIGH(vChars2 tile DEX_EVO_ICON_BASE)
	xor a
	ldh [rVBK], a
	srl c ; carry = source ROM bank bit 8
	ld c, 4
	call CopyVideoData9
	pop de
	pop hl

	; Icons use the same row-major tile order as the party menu.
	push hl
	push de
	ld a, d
	add a
	add a
	add DEX_EVO_ICON_BASE
	ld [hli], a
	inc a
	ld [hl], a
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	inc a
	ld [hli], a
	inc a
	ld [hl], a
	pop de
	pop hl

	; Convert the tilemap coordinate to the static palette grid address.
	ld bc, W2_TilesetPaletteMap - wTileMap
	add hl, bc
	push hl
	ld a, d
	add DEX_EVO_ICON_PALETTE_BASE
	push af
	ld a, [wPokedexNum]
	push af
	ld a, e
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	ld d, a ; dex number for the color loader
	pop af
	ld [wPokedexNum], a
	pop af
	ld e, a ; palette slot
	pop hl

	; No values are pushed in bank 1 and popped in bank 2. The far
	; palette loader's call stack is entirely in bank 2, as in SetPal_Pokedex.
	ld a, 2
	ldh [rWBK], a
	ld a, e
	ld [hli], a
	ld [hl], a
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	ld [hli], a
	ld [hl], a
	farcall LoadPokemonPalette
	xor a
	ldh [rWBK], a
	ret

; HL = screen coordinate and DE = edge pointer. All number/item names
; come from the actual evolution fields. Print optional minimum levels.
DrawDexEvolutionCondition:
	inc de
	ld a, [de]
	inc de ; requirement
	cp EVOLVE_LEVEL
	jr z, .level
	cp EVOLVE_TRADE
	jr z, .trade

	; Item evolution: DE points to the item ID in the graph.
	push de
	push hl
	ld a, [wPokedexNum]
	push af
	ld a, [de]
	ld [wNamedObjectIndex], a
	call GetItemName
	pop af
	ld [wPokedexNum], a
	pop hl
	call PlaceString
	ld h, b
	ld l, c
	pop de
	inc de ; minimum level
	jr .minimumLevel
.trade
	push de ; minimum level for trade is the requirement byte
	ld de, .tradeText
	call PlaceString
	ld h, b
	ld l, c
	pop de
.minimumLevel
	ld a, [de]
	cp 2
	ret c
	ld a, ' '
	ld [hli], a
	ld a, 'L'
	ld [hli], a
	lb bc, 1, 3
	jp PrintNumber
.level
	push de
	ld de, .levelText
	call PlaceString
	ld h, b
	ld l, c
	pop de
	lb bc, 1, 3
	jp PrintNumber
.levelText: db "LEVEL @"
.tradeText: db "TRADE@"


; TM/HM compatibility from the selected species' actual BaseStats flag array.
; Machine numbers use the same order as TechnicalMachines (TMs then HMs).
DEF DEX_MACHINE_VISIBLE_ROWS EQU 10

DrawPokedexMachinesPage::
	ld a, [wPokedexNum]
	push af
	xor a
	ld [wPokedexLearnsetHasMore], a
	ld [wPokedexVisibleMoves], a
	ldh [hAutoBGTransferEnabled], a

	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call ClearScreenArea
	call PlacePokedexDetailFrame
	call InitDexEvolutionPaletteMap
	call LoadDexEvolutionTextPalettes
	call LoadDexMachineTextPalettes
	hlcoord 2, 1
	ld de, .title
	call PlaceString
	ld a, [wPokedexNum]
	ld [wNamedObjectIndex], a
	call GetMonName
	hlcoord 2, 2
	call PlaceString

	predef IndexToPokedex
	hlcoord 14, 2
	ld [hl], '№'
	hlcoord 16, 2
	ld de, wPokedexNum
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, FLAG_TEST
	ld hl, wPokedexOwned
	predef FlagActionPredef
	ld a, c
	and a
	jp z, .locked

	pop af
	ld [wPokedexNum], a
	ld [wCurSpecies], a
	push af
	call GetMonHeader

	hlcoord 2, 3
	ld de, .columns
	call PlaceString
	ld a, [wPokedexLearnsetOffset]
	ld b, a
	ld c, DEX_MACHINE_VISIBLE_ROWS
	hlcoord 2, 4
.rowLoop
	push bc
	push hl
	ld e, b
	call GetPokedexMachineMove
	ld a, d
	and a
	jp z, .endRows
	ld hl, wPokedexVisibleMoves
	inc [hl]

	pop hl
	push hl
	push de ; D = machine number, E = move ID
	ld a, [wPokedexNum]
	push af
	ld a, d
	cp NUM_TMS + 1
	jr c, .tm
	add HM01 - NUM_TMS - 1
	jr .machineName
.tm
	add TM01 - 1
.machineName
	ld [wNamedObjectIndex], a
	call GetItemName ; existing TMxx/HMxx formatter; preserves HL
	pop af
	ld [wPokedexNum], a
	call PlaceString

	pop de
	pop hl
	; The four-character machine number keeps its own accent.
	push de
	push hl
	ld a, d
	ld b, DEX_LIST_TM_PALETTE
	cp NUM_TMS + 1
	jr c, .machineAccent
	ld b, DEX_LIST_HM_PALETTE
.machineAccent
	ld c, DEX_LIST_MACHINE_WIDTH
	call ColorDexEvolutionTextRange
	pop hl
	pop de
	push hl
	ld bc, 5
	add hl, bc
	push hl
	ld a, [wPokedexNum]
	push af
	ld a, e
	ld [wNamedObjectIndex], a
	call GetMoveName
	pop af
	ld [wPokedexNum], a
	pop hl
	call PlaceString

	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	inc b
	dec c
	jp nz, .rowLoop

	ld e, b
	call GetPokedexMachineMove
	ld a, d
	and a
	jr z, .scrollStatus
	ld a, 1
	ld [wPokedexLearnsetHasMore], a
	jr .scrollStatus
.endRows
	pop hl
	pop bc
	ld a, b
	and a
	jr nz, .scrollStatus
	hlcoord 2, 7
	ld de, .noMachines
	call PlaceString

.scrollStatus
	ld a, [wPokedexLearnsetOffset]
	and a
	jr z, .checkMore
	hlcoord 2, 14
	ld de, .above
	call PlaceString
.checkMore
	ld a, [wPokedexLearnsetHasMore]
	and a
	jr z, .footer
	hlcoord 10, 14
	ld de, .below
	call PlaceString
	jr .footer

.locked
	hlcoord 3, 7
	ld de, .unknown
	call PlaceString
	hlcoord 3, 9
	ld de, .catchFirst
	call PlaceString
.footer
	call DrawPokedexMoveListCursor
	ld a, [wPokedexVisibleMoves]
	and a
	jr z, .browseHint
	hlcoord 2, 15
	ld de, .selectMove
	call PlaceString
.browseHint
	hlcoord 2, 16
	ld de, .browse
	call PlaceString
	pop af
	ld [wPokedexNum], a
	ld [wNamedObjectIndex], a
	call RefreshDexEvolutionPaletteMap
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	jp GBPalNormal

.title:      db "TM/HM 5/5 L/R@"
.columns:    db "NO.  MOVE@"
.noMachines: db "NO TM/HM MOVES@"
.above:      db "UP MORE@"
.below:      db "DOWN MORE@"
.unknown:    db "NO TM/HM DATA@"
.catchFirst: db "CATCH TO UNLOCK@"
.selectMove: db "A MOVE  B BACK@"
.browse:     db "SEL/START MON@"

; E = zero-based logical row among compatible machines.
; Return D = one-based machine number (TM01..HM05), E = move ID.
; D = 0 if the index is out of range. Ignore the final unused bit.
GetPokedexMachineMove:
	ld c, e
	ld hl, wMonHLearnset
	ld d, 1
	ld b, [hl]
.loop
	srl b
	jr nc, .next
	ld a, c
	and a
	jr z, .found
	dec c
.next
	inc d
	ld a, d
	cp NUM_TM_HM + 1
	jr nc, .end
	dec a
	and 7
	jr nz, .loop
	inc hl
	ld b, [hl]
	jr .loop
.found
	push de
	ld a, d
	dec a
	ld e, a
	ld d, 0
	ld hl, TechnicalMachines
	add hl, de
	ld bc, BANK(TechnicalMachines)
	call FarReadByte9
	pop de
	ld e, a
	ret
.end
	ld de, 0
	ret


; Both move lists share the same cursor column and visible row range.
DrawPokedexMoveListCursor:
	ld a, [wPokedexVisibleMoves]
	and a
	ret z
	ld b, a
	ld a, [wPokedexMoveCursor]
	cp b
	jr c, .position
	xor a
	ld [wPokedexMoveCursor], a
.position
	hlcoord 1, 4
	ld bc, SCREEN_WIDTH
	call AddNTimes
	ld [hl], '▶'
	jp ColorDexMoveListSelection


; List-local palettes: 1 is the UI, 6 is the shared selection strip.
; 2 and 3 distinguish unselected TM/HM labels; 4 and 5 use the same
; text colours with the selection background.
DEF DEX_LIST_TM_PALETTE EQU 2
DEF DEX_LIST_HM_PALETTE EQU 3
DEF DEX_LIST_TM_SELECTED_PALETTE EQU 4
DEF DEX_LIST_HM_SELECTED_PALETTE EQU 5
DEF DEX_LIST_MACHINE_WIDTH EQU 4

LoadDexMachineTextPalettes:
	ld a, 2
	ldh [rWBK], a
	ld hl, DexMachineTextPalettes
	ld de, W2_BgPaletteData + DEX_LIST_TM_PALETTE * 8
	ld b, DexMachineTextPalettesEnd - DexMachineTextPalettes
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy

	; Copy the real backgrounds from the UI and shared selection palette.
	ld a, [W2_BgPaletteData + 8]
	ld [W2_BgPaletteData + DEX_LIST_TM_PALETTE * 8], a
	ld [W2_BgPaletteData + DEX_LIST_HM_PALETTE * 8], a
	ld a, [W2_BgPaletteData + 9]
	ld [W2_BgPaletteData + DEX_LIST_TM_PALETTE * 8 + 1], a
	ld [W2_BgPaletteData + DEX_LIST_HM_PALETTE * 8 + 1], a
	ld a, [W2_BgPaletteData + DEX_EVO_SELECTED_PALETTE * 8]
	ld [W2_BgPaletteData + DEX_LIST_TM_SELECTED_PALETTE * 8], a
	ld [W2_BgPaletteData + DEX_LIST_HM_SELECTED_PALETTE * 8], a
	ld a, [W2_BgPaletteData + DEX_EVO_SELECTED_PALETTE * 8 + 1]
	ld [W2_BgPaletteData + DEX_LIST_TM_SELECTED_PALETTE * 8 + 1], a
	ld [W2_BgPaletteData + DEX_LIST_HM_SELECTED_PALETTE * 8 + 1], a
	xor a
	ldh [rWBK], a
	ret

DexMachineTextPalettes:
	REPT 2
		RGB 31, 31, 31 ; background replaced by the loader
		REPT 3
			RGB  3,  9, 23 ; TM blue
		ENDR
		RGB 31, 31, 31
		REPT 3
			RGB 22,  5,  5 ; HM red
		ENDR
	ENDR
DexMachineTextPalettesEnd:
	ASSERT DexMachineTextPalettesEnd - DexMachineTextPalettes == 4 * 8

; HL = cursor coordinate at column 1. Highlight the full interior row.
; If a TM/HM number is present at column 2, keep its distinctive text
; colour and swap only its background to match the selected row.
ColorDexMoveListSelection:
	ld bc, W2_TilesetPaletteMap - wTileMap
	add hl, bc
	ld a, 2
	ldh [rWBK], a
	inc hl
	ld d, [hl] ; previous palette of the number field
	dec hl
	ld a, DEX_EVO_SELECTED_PALETTE
	ld c, SCREEN_WIDTH - 2
.row
	ld [hli], a
	dec c
	jr nz, .row
	ld a, d
	cp DEX_LIST_TM_PALETTE
	jr z, .tm
	cp DEX_LIST_HM_PALETTE
	jr nz, .done
	ld a, DEX_LIST_HM_SELECTED_PALETTE
	jr .machine
.tm
	ld a, DEX_LIST_TM_SELECTED_PALETTE
.machine
	ld bc, 3 - SCREEN_WIDTH ; column 19 back to column 2
	add hl, bc
	ld c, DEX_LIST_MACHINE_WIDTH
.number
	ld [hli], a
	dec c
	jr nz, .number
.done
	xor a
	ldh [rWBK], a
	ret

; Details for the selected learnset/machine entry. This is a nested read-only
; screen, not a sixth species page. B (or A) returns to the same selection.
ShowPokedexSelectedMove::
	ld a, [wPokedexMoveCursor]
	ld b, a
	ld a, [wPokedexVisibleMoves]
	cp b
	ret z
	ret c

	; Re-read the current species' header, and resolve the logical row.
	ld a, [wPokedexNum]
	ld [wCurSpecies], a
	call GetMonHeader
	ld a, [wPokedexMoveCursor]
	ld b, a
	ld a, [wPokedexLearnsetOffset]
	add b
	ld e, a
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_MACHINES
	jr z, .machine
	call GetPokedexLevelMove
	jr .haveMove
.machine
	call GetPokedexMachineMove
.haveMove
	ld a, d
	and a
	ret z
	ld a, e
	and a
	ret z
	jp ShowPokedexMoveByID

; A = move ID. Shared detail viewer for learnsets, machines and Move Dex.
ShowPokedexMoveByID::
	and a
	ret z
	cp NUM_ATTACKS + 1
	ret nc
	ld e, a

	; Keep the actual six-byte move record on the normal stack. Do not
	; overwrite the current battle move or any saved Pokemon data.
	ld a, [wPokedexNum]
	push af ; selected species
	ld a, e
	push af ; move ID
	add sp, -MOVE_LENGTH
	dec a
	ld hl, Moves
	ld bc, MOVE_LENGTH
	call AddNTimes
	push hl
	ld bc, BANK(Moves)
	push bc
	ld hl, sp+4
	ld d, h
	ld e, l
	ld hl, sp+0
	ld bc, MOVE_LENGTH
	call FarCopyData9
	pop bc
	pop bc

	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call ClearScreenArea
	call PlacePokedexDetailFrame
	call InitDexEvolutionPaletteMap

	hlcoord 2, 1
	ld de, .title
	call PlaceString
	ld hl, sp+MOVE_LENGTH+1
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetMoveName
	hlcoord 2, 2
	call PlaceString
	ld hl, sp+MOVE_LENGTH+3
	ld a, [hl]
	ld [wPokedexNum], a

	hlcoord 2, 4
	ld de, .type
	call PlaceString
	; The existing type printer expects a battle scratch byte. Preserve it.
	ld hl, sp+MOVE_TYPE
	ld b, [hl]
	ld a, [wPlayerMoveType]
	push af
	ld a, b
	ld [wPlayerMoveType], a
	hlcoord 11, 4
	predef PrintMoveType
	pop af
	ld [wPlayerMoveType], a
	ld hl, sp+MOVE_TYPE
	ld a, [hl]
	ld b, DEX_TYPE_PALETTE_SECOND
	ld hl, W2_TilesetPaletteMap + 4 * SCREEN_WIDTH + 11
	call ColorDexTypeText

	hlcoord 2, 5
	ld de, .category
	call PlaceString
	ld hl, sp+MOVE_EFFECT
	ld b, [hl]
	ld hl, sp+MOVE_POWER
	ld a, [hl]
	call DexMoveIsVariablePower
	ld de, .variable
	jr c, .printCategory
	ld hl, sp+MOVE_POWER
	ld a, [hl]
	and a
	ld de, .status
	jr z, .printCategory
	ld hl, sp+MOVE_TYPE
	ld a, [hl]
	cp SPECIAL ; match the actual Gen 1 type-based damage calculation
	ld de, .physical
	jr c, .printCategory
	ld de, .special
.printCategory
	hlcoord 11, 5
	call PlaceString

	hlcoord 2, 6
	ld de, .power
	call PlaceString
	ld hl, sp+MOVE_EFFECT
	ld b, [hl]
	ld hl, sp+MOVE_POWER
	ld a, [hl]
	call DexMoveIsVariablePower
	jr c, .variablePower
	ld hl, sp+MOVE_POWER
	ld a, [hl]
	and a
	jr z, .noPower
	ld d, h
	ld e, l
	hlcoord 11, 6
	lb bc, 1, 3
	call PrintNumber
	jr .accuracyField
.variablePower
	ld de, .varPower
	jr .printPowerText
.noPower
	ld de, .noValue
.printPowerText
	hlcoord 11, 6
	call PlaceString

.accuracyField
	hlcoord 2, 7
	ld de, .accuracy
	call PlaceString
	ld hl, sp+MOVE_EFFECT
	ld a, [hl]
	cp SWIFT_EFFECT
	jr z, .alwaysHits
	ld hl, sp+MOVE_ACC
	ld a, [hl]
	call DexMoveAccuracyPercent
	push af
	ld hl, sp+1
	ld d, h
	ld e, l
	hlcoord 11, 7
	lb bc, 1, 3
	call PrintNumber
	pop af
	hlcoord 14, 7
	ld [hl], '%'
	jr .ppField
.alwaysHits
	hlcoord 11, 7
	ld de, .always
	call PlaceString
.ppField
	hlcoord 2, 8
	ld de, .pp
	call PlaceString
	ld hl, sp+MOVE_PP
	ld d, h
	ld e, l
	hlcoord 11, 8
	lb bc, 1, 3
	call PrintNumber

	hlcoord 2, 10
	ld de, .effectLabel
	call PlaceString
	ld hl, sp+MOVE_LENGTH+1
	ld b, [hl]
	ld hl, sp+MOVE_EFFECT
	ld a, [hl]
	call GetDexMoveDescription
	hlcoord 2, 11
	call PlaceString

	hlcoord 2, 16
	ld de, .back
	call PlaceString
	add sp, MOVE_LENGTH
	pop af ; move ID
	pop af ; selected species
	ld [wPokedexNum], a
	ld [wNamedObjectIndex], a
	call RefreshDexEvolutionPaletteMap
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	call GBPalNormal
	call Joypad ; discard the A press that opened the detail screen
.wait
	call DelayFrame
	call Joypad
	ldh a, [hJoyPressed]
	and PAD_A | PAD_B
	jr z, .wait
.release
	call DelayFrame
	call Joypad
	ldh a, [hJoyHeld]
	and PAD_A | PAD_B
	jr nz, .release
	ret

.title:    db "MOVE DATA@"
.type:     db "TYPE@"
.category: db "CATEGORY@"
.physical: db "PHYSICAL@"
.special:  db "SPECIAL@"
.status:   db "STATUS@"
.variable: db "VARIABLE@"
.power:    db "POWER@"
.varPower: db "VAR@"
.noValue:  db "---@"
.accuracy: db "ACCURACY@"
.always:   db "ALWAYS@"
.pp:       db "BASE PP@"
.effectLabel: db "EFFECT@"
.back:     db "A/B BACK@"

; A = power, B = effect. Carry means damage is fixed, variable or an
; OHKO rather than a literal base power. NIGHT_SHADE uses power 0.
DexMoveIsVariablePower:
	cp 1
	jr z, .yes
	ld a, b
	cp SPECIAL_DAMAGE_EFFECT
	jr z, .yes
	cp BIDE_EFFECT
	jr z, .yes
	and a
	ret
.yes
	scf
	ret

; The move table encodes a nominal percent as floor(percent * 255 / 100).
; A = encoded byte. Return ceil(A * 100 / 255) to recover that percent.
DexMoveAccuracyPercent:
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

; A = effect ID, B = move ID. Return the description pointer in DE.
GetDexMoveDescription:
	ld c, a
	ld hl, DexMoveDescriptionOverrides
.loop
	ld a, [hli]
	and a
	jr z, .effect
	cp b
	jr z, .found
	inc hl
	inc hl
	jr .loop
.effect
	ld a, c
	cp NUM_MOVE_EFFECTS + 1
	jr nc, .fallback
	add a
	ld e, a
	ld d, 0
	ld hl, DexMoveEffectDescriptionPointers
	add hl, de
.found
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ret
.fallback
	ld de, DexMoveEffectDesc_NO_ADDITIONAL_EFFECT
	ret

PrintSummaryMoveEffect::
	ld a, [wStatusMoveCursor]
	ld e, a
	ld d, 0
	ld hl, wLoadedMonMoves
	add hl, de
	ld b, [hl]
	ld a, [wStatusMoveRecord + MOVE_EFFECT]
	call GetDexMoveDescription
	hlcoord 1, 12
	jp PlaceString

INCLUDE "data/moves/dex_descriptions.asm"

INCLUDE "engine/menus/move_dex.asm"
