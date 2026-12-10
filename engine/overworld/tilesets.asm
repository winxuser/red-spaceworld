LoadTilesetHeader:
	call GetPredefRegisters
	push hl
	ld d, 0
	ld a, [wCurMapTileset]
	ld e, a
	ld h, d
	ld l, e
	add hl, hl
	add hl, de
	add hl, hl
	add hl, hl
	ld de, Tilesets
	add hl, de
	ld de, wTilesetBank
	ld c, $b
.copyTilesetHeaderLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copyTilesetHeaderLoop
	ld a, [hl]
	ldh [hTileAnimations], a
	xor a
	ldh [hMovingBGTilesCounter1], a
	; The tileset header and high-bank lookup share the selected ROM bank.
	; Store the upper bank bit separately without changing the 12-byte header.
	call GetTilesetGraphicsBankHigh
	ld [wTilesetBankHigh], a
	pop hl
	ld a, [wCurMapTileset]
	push hl
	push de
	ld hl, DungeonTilesets
	ld de, $1
	call IsInArray
	pop de
	pop hl
	jr c, .dungeon
	ld a, [wCurMapTileset]
	ld b, a
	ldh a, [hPreviousTileset]
	cp b
	jr z, .done
.dungeon
	ld a, [wDestinationWarpID]
	cp $ff
	jr z, .done
	call LoadDestinationWarpPosition
	ld a, [wYCoord]
	and $1
	ld [wYBlockCoord], a
	ld a, [wXCoord]
	and $1
	ld [wXBlockCoord], a
.done
    push af
    push bc
    push de
    push hl

    farcall LoadTilesetAttributes

    pop hl
    pop de
    pop bc
    pop af
    ret

; Return the upper byte of the current tileset's graphics ROM bank.
; This reads the parallel lookup without allocating additional WRAM.
; The caller must have the bank containing Tilesets selected, just as
; LoadTilesetHeader does. A = bank high byte; HL and DE are preserved.
; Integration with the nine-bit graphics loader needs to be tested.
GetTilesetGraphicsBankHigh::
	push hl
	ld a, [wCurMapTileset]
	ld l, a
	ld h, 0
	push de
	ld de, TilesetGraphicsBankHighBytes
	add hl, de
	ld a, [hl]
	pop de
	pop hl
	ret

INCLUDE "data/tilesets/dungeon_tilesets.asm"

INCLUDE "data/tilesets/tileset_headers.asm"
