; Standalone Move Dex. All moves are browsable, without unlocking a
; species first. Uses existing transient dex cursor, not save data.
DEF MOVE_DEX_ROWS EQU 10

; Carry = ask the caller to show the selected species' habitat.
; Clear carry = return to the species list.
ShowPokedexTools::
	ld a, [wPokedexMoveCursor]
	push af
	ld a, [wNamedObjectIndex]
	push af
	xor a
	ld [wPokedexMoveCursor], a
	call DrawPokedexDetailFrame
.draw
	call BeginMoveDexScreen
	hlcoord 2, 1
	ld de, .title
	call PlaceString
	hlcoord 3, 5
	ld de, .habitat
	call PlaceString
	hlcoord 3, 8
	ld de, .moves
	call PlaceString
	hlcoord 2, 15
	ld de, .controls
	call PlaceString
	hlcoord 2, 5
	ld a, [wPokedexMoveCursor]
	and a
	jr z, .cursor
	hlcoord 2, 8
.cursor
	ld [hl], '▶'
	call FinishMoveDexScreen
	call MoveDexWaitRelease
.input
	call DelayFrame
	call Joypad
	ldh a, [hJoyPressed]
	bit B_PAD_B, a
	jr nz, .cancel
	bit B_PAD_A, a
	jr nz, .select
	and PAD_UP | PAD_DOWN
	jr z, .input
	ld a, [wPokedexMoveCursor]
	xor 1
	ld [wPokedexMoveCursor], a
	jp .draw
.select
	ld a, [wPokedexMoveCursor]
	and a
	jr z, .area
	call MoveDexWaitRelease
	call ShowMoveDex
	ld a, 1
	ld [wPokedexMoveCursor], a
	jp .draw
.area
	call MoveDexWaitRelease
	ld d, 1
	jr .finish
.cancel
	call MoveDexWaitRelease
	ld d, 0
.finish
	pop af
	ld [wNamedObjectIndex], a
	pop af
	ld [wPokedexMoveCursor], a
	ld a, d
	and a
	ret z
	scf
	ret

.title: db "DEX TOOLS@"
.habitat: db "HABITAT@"
.moves: db "MOVE DEX@"
.controls: db "A OPEN  B BACK@"

ShowMoveDex:
	ld a, 1
	ld [wPokedexMoveCursor], a ; 1-based move ID
.draw
	call DrawMoveDexList
.input
	call JoypadLowSensitivity
	ldh a, [hJoy5]
	bit B_PAD_B, a
	jp nz, MoveDexWaitRelease
	bit B_PAD_A, a
	jr nz, .detail
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr nz, .down
	bit B_PAD_LEFT, a
	jr nz, .left
	bit B_PAD_RIGHT, a
	jr z, .input
.right
	ld a, [wPokedexMoveCursor]
	add MOVE_DEX_ROWS
	jr c, .last
	cp NUM_ATTACKS + 1
	jr c, .set
.last
	ld a, NUM_ATTACKS
	jr .set
.left
	ld a, [wPokedexMoveCursor]
	sub MOVE_DEX_ROWS
	jr c, .first
	jr nz, .set
.first
	ld a, 1
	jr .set
.up
	ld a, [wPokedexMoveCursor]
	cp 1
	jr z, .input
	dec a
	jr .set
.down
	ld a, [wPokedexMoveCursor]
	cp NUM_ATTACKS
	jr z, .input
	inc a
.set
	ld [wPokedexMoveCursor], a
	jp .draw
.detail
	ld a, [wPokedexMoveCursor]
	call ShowPokedexMoveByID
	jp .draw

DrawMoveDexList:
	call BeginMoveDexScreen
	call LoadDexEvolutionTextPalettes
	hlcoord 2, 1
	ld de, .title
	call PlaceString
	hlcoord 12, 1
	ld de, wPokedexMoveCursor
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	hlcoord 15, 1
	ld [hl], '/'
	; PrintNumber reads RAM; use a stack byte for the total.
	ld a, NUM_ATTACKS
	push af
	ld hl, sp+1
	ld d, h
	ld e, l
	hlcoord 16, 1
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	pop af

	; Find the first ID on the ten-entry page containing the cursor.
	ld a, [wPokedexMoveCursor]
	dec a
	ld b, a
.remainder
	cp MOVE_DEX_ROWS
	jr c, .page
	sub MOVE_DEX_ROWS
	jr .remainder
.page
	ld c, a
	ld a, b
	sub c
	inc a
	ld d, a
	ld e, MOVE_DEX_ROWS
	hlcoord 1, 3
.row
	ld a, d
	cp NUM_ATTACKS + 1
	jr nc, .footer
	push de
	push hl
	ld a, [wPokedexMoveCursor]
	cp d
	jr nz, .noCursor
	ld [hl], '▶'
	push de
	push hl
	call ColorDexMoveListSelection
	pop hl
	pop de
.noCursor
	ld a, d
	ld [wNamedObjectIndex], a
	inc hl
	ld de, wNamedObjectIndex
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	pop hl
	push hl
	ld bc, 6
	add hl, bc ; name starts at column 7
	call GetMoveName
	call PlaceString
	pop hl
	pop de
	ld bc, SCREEN_WIDTH
	add hl, bc
	inc d
	dec e
	jr nz, .row
.footer
	hlcoord 2, 14
	ld de, .pageKeys
	call PlaceString
	hlcoord 2, 15
	ld de, .controls
	call PlaceString
	jp FinishMoveDexScreen

.title: db "MOVE DEX@"
.pageKeys: db "L/R PAGE@"
.controls: db "A DATA  B BACK@"

BeginMoveDexScreen:
	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call ClearScreenArea
	call PlacePokedexDetailFrame
	jp InitDexEvolutionPaletteMap

FinishMoveDexScreen:
	call RefreshDexEvolutionPaletteMap
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	jp GBPalNormal

MoveDexWaitRelease:
	call DelayFrame
	call Joypad
	ldh a, [hJoyHeld]
	and PAD_A | PAD_B | PAD_START | PAD_SELECT
	jr nz, MoveDexWaitRelease
	ret
