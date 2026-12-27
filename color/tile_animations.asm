UpdateMovingBgTiles::
; Animate water and flowers from the colour VBlank bank.
; Water uses four cached frames generated from the current tileset.
; Flowers retain their independent 21-tick cadence.

	ldh a, [hTileAnimations]
	and a
	ret z

	; Do not touch tile VRAM after a long VBlank transfer has overrun.
	ldh a, [rLY]
	cp $90
	ret c
	cp $99
	ret nc

	; Full-screen palette modes may use these tile IDs for other graphics.
	ld a, 2
	ldh [rWBK], a
	ld a, [W2_TileBasedPalettes]
	cp 1
	ld a, 0 ; preserve the comparison flags
	ldh [rWBK], a
	ret nz

	ldh a, [hMovingBGTilesCounter1]
	inc a
	ldh [hMovingBGTilesCounter1], a

	; Water advances every 14 ticks, flowers every 21 ticks.
	; Offset water by one tick to avoid two VRAM writes in one VBlank.
	cp 13
	jr z, .water
	cp 27
	jr z, .water
	cp 41
	jr z, .water
	cp 21
	jr z, .flower
	cp 42
	ret c

	xor a
	ldh [hMovingBGTilesCounter1], a
.flower
	ldh a, [hTileAnimations]
	cp TILEANIM_WATER_FLOWER
	ret nz

	; Four flower phases select frames 1, 1, 2, 3.
	ld a, [wMovingBGTilesCounter2]
	inc a
	and 3
	ld [wMovingBGTilesCounter2], a
	jr z, .flowerIndexReady
	dec a
.flowerIndexReady
	swap a
	ld e, a
	ld d, 0
	ld hl, FlowerTile1
	add hl, de
	ld de, vTileset tile $03
	jr .copyTile

.water
	; No calls or stack operations while the colour RAM bank is selected.
	ld a, 2
	ldh [rWBK], a
	ld a, [wWaterAnimationValid]
	and a
	jr z, .restoreWRAM
	ld a, [wWaterAnimationPhase]
	inc a
	and 3
	ld [wWaterAnimationPhase], a
	swap a
	ld e, a
	ld d, 0
	ld hl, wWaterAnimationFrames
	add hl, de
	ld de, vTileset tile $14

.copyTile
	xor a
	ldh [rVBK], a
	ld c, TILE_SIZE
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
.restoreWRAM
	xor a
	ldh [rWBK], a
	ret

FlowerTile1: INCBIN "gfx/tilesets/flower/flower1.2bpp"
FlowerTile2: INCBIN "gfx/tilesets/flower/flower2.2bpp"
FlowerTile3: INCBIN "gfx/tilesets/flower/flower3.2bpp"
ASSERT FlowerTile2 - FlowerTile1 == TILE_SIZE
ASSERT FlowerTile3 - FlowerTile2 == TILE_SIZE
ASSERT @ - FlowerTile3 == TILE_SIZE
ASSERT BANK(UpdateMovingBgTiles) == BANK(GbcVBlankHook)


; The preparation routine is outside the tightly timed colour VBlank bank.
PUSHS
SECTION "Water Animation Preparation", ROMX

; Build the next frame from the previous one by rotating each row's
; two bitplanes together. One direction bit per row, low bit first.
; HL = source frame, DE = destination frame. No stack access.
MACRO make_water_ripple
	ld b, \1
	ld c, 8
.row\@
	rrc b
	jr c, .right\@
REPT 2
	ld a, [hli]
	rlca
	ld [de], a
	inc de
ENDR
	jr .next\@
.right\@
REPT 2
	ld a, [hli]
	rrca
	ld [de], a
	inc de
ENDR
.next\@
	dec c
	jr nz, .row\@
ENDM

; Called immediately after loading bank-0 tileset graphics.
; Cache the untouched source tile and generate three original ripple
; phases. Reloading a map always resets the animation to its base frame.
PrepareWaterAnimation::
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
	ld a, 2
	ldh [rWBK], a
	xor a
	ld [wWaterAnimationValid], a
	ld [wWaterAnimationPhase], a

	; Direct VRAM reads are safe during map graphics loading with LCD off.
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jp nz, .done
	xor a
	ldh [rVBK], a
	ld hl, vTileset tile $14
	ld de, wWaterAnimationFrames
	ld c, TILE_SIZE
.copyBase
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copyBase

	; Four states: base, broad wave, split wave, return wave.
	; The conceptual fourth transform is the inverse of the second,
	; so a full cycle returns exactly to the unmodified source tile.
	ld hl, wWaterAnimationFrames
	make_water_ripple $0f
	make_water_ripple $33
	make_water_ripple $f0

	ld a, 1
	ld [wWaterAnimationValid], a
.done
	xor a
	ldh [rWBK], a
	pop af
	ldh [rIE], a
	ret

PURGE make_water_ripple
POPS
