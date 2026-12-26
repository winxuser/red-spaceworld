; Lost Horizons Pokédex detail pages.
; The overview entry stays in its original module. New pages share its
; navigation and read the existing gameplay data rather than duplicating it.

DEF DEX_STAT_BAR_CELLS EQU 5
DEF DEX_STAT_BAR_TILE_COUNT EQU 9

DrawPokedexDetailFrame::
	hlcoord 0, 0
	ld de, 1
	lb bc, $64, SCREEN_WIDTH
	call DrawPokedexDetailTileLine

	hlcoord 0, 17
	ld b, $6f
	call DrawPokedexDetailTileLine

	hlcoord 0, 1
	ld de, 20
	lb bc, $66, $10
	call DrawPokedexDetailTileLine

	hlcoord 19, 1
	ld b, $67
	call DrawPokedexDetailTileLine

	ld a, $63
	ldcoord_a 0, 0
	ld a, $65
	ldcoord_a 19, 0
	ld a, $6c
	ldcoord_a 0, 17
	ld a, $6e
	ldcoord_a 19, 17
	ret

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
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	jp GBPalNormal

.title:        db "STATS 2/3 L/R@"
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


; Starting moves and the real level-up learnset, without a duplicate table.
DEF DEX_LEARNSET_VISIBLE_ROWS EQU 10

DrawPokedexMovesPage::
	ld a, [wPokedexNum]
	push af
	xor a
	ld [wPokedexLearnsetHasMore], a
	ldh [hAutoBGTransferEnabled], a

	; Clear just the frame interior so scrolling does not fade the screen.
	hlcoord 1, 1
	lb bc, 16, 18
	call ClearScreenArea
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
	ld bc, 4
	add hl, bc ; move name begins at column 6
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
	hlcoord 2, 15
	ld de, .scroll
	call PlaceString
	hlcoord 2, 16
	ld de, .browse
	call PlaceString
	pop af
	ld [wPokedexNum], a
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	jp GBPalNormal

.title:      db "MOVES 3/3 L/R@"
.columns:    db "LV   MOVE@"
.noMoves:    db "NO MOVES LISTED@"
.above:      db "UP MORE@"
.below:      db "MORE ▼@"
.unknown:    db "NO MOVES YET@"
.catchFirst: db "CATCH TO UNLOCK@"
.scroll:     db "UP/DOWN SCROLL@"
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
