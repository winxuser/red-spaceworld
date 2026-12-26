LoadTilesetHeader:
	call GetPredefRegisters
	push hl
	ld d, 0
	ld a, [wCurMapTileset]
	ld e, a
	ld h, d
	ld l, e
	; 13 bytes per tileset header.
	add hl, hl
	add hl, de
	add hl, hl
	add hl, hl
	add hl, de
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
	ld a, [hli]
	ldh [hTileAnimations], a
	; The extra high bank byte follows the original header.
	ld a, [hl]
	ld [wTilesetGfxFarPtr + 1], a
	ld a, [wTilesetBank]
	ld [wTilesetGfxFarPtr], a
	ld a, [wTilesetGfxPtr]
	ld [wTilesetGfxFarPtr + 2], a
	ld a, [wTilesetGfxPtr + 1]
	ld [wTilesetGfxFarPtr + 3], a
	xor a
	ldh [hMovingBGTilesCounter1], a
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

INCLUDE "data/tilesets/dungeon_tilesets.asm"

INCLUDE "data/tilesets/tileset_headers.asm"
