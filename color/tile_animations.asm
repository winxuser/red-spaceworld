UpdateMovingBgTiles::
; Animate water and flowers from the colour VBlank bank.
; Keep all three source frames here rather than consuming ROM0 space.

	ldh a, [hTileAnimations]
	and a
	ret z

	; Do not touch tile VRAM after a long VBlank transfer has overrun.
	ldh a, [rLY]
	cp $90
	ret c
	cp $99
	ret nc

	ldh a, [hMovingBGTilesCounter1]
	inc a
	ldh [hMovingBGTilesCounter1], a
	cp 20
	ret c
	cp 21
	jr z, .flower

; water

	ld hl, vTileset tile $14
	ld c, TILE_SIZE

	ld a, [wMovingBGTilesCounter2]
	inc a
	and 7
	ld [wMovingBGTilesCounter2], a

	and 4
	jr nz, .left
.right
	ld a, [hl]
	rrca
	ld [hli], a
	dec c
	jr nz, .right
	jr .done
.left
	ld a, [hl]
	rlca
	ld [hli], a
	dec c
	jr nz, .left
.done
	ldh a, [hTileAnimations]
	rrca
	ret nc

	xor a
	ldh [hMovingBGTilesCounter1], a
	ret

.flower
	xor a
	ldh [hMovingBGTilesCounter1], a
	; Only tilesets with flower animation enabled may write tile $03.
	ldh a, [hTileAnimations]
	cp TILEANIM_WATER_FLOWER
	ret nz

	; Four phases select frames 1, 1, 2, 3. The existing water
	; counter drives the phase, so no new WRAM is required.
	ld a, [wMovingBGTilesCounter2]
	and 3
	jr z, .indexReady
	dec a
.indexReady
	swap a ; tile offset = phase index * 16
	ld e, a
	ld d, 0
	ld hl, FlowerTile1
	add hl, de
	ld de, vTileset tile $03
	ld c, TILE_SIZE
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	ret

FlowerTile1: INCBIN "gfx/tilesets/flower/flower1.2bpp"
FlowerTile2: INCBIN "gfx/tilesets/flower/flower2.2bpp"
FlowerTile3: INCBIN "gfx/tilesets/flower/flower3.2bpp"
ASSERT FlowerTile2 - FlowerTile1 == TILE_SIZE
ASSERT FlowerTile3 - FlowerTile2 == TILE_SIZE
ASSERT @ - FlowerTile3 == TILE_SIZE
ASSERT BANK(UpdateMovingBgTiles) == BANK(GbcVBlankHook)
