; Most of the functions here are called during vblank, maybe they belong in vblank.asm...

; Copy the visible rectangle into the circular 32x32 background.
; HL = source, DE = first visible BG tile. No stack access: the
; attribute pass runs with WRAM bank 4 selected.
MACRO copy_visible_overworld_rows
    ld b, SCREEN_HEIGHT
.row\@
    ld c, SCREEN_WIDTH
.column\@
    ld a, [hli]
    ld [de], a
    inc e
    ld a, e
    and $1f
    jr nz, .nextColumn\@
    ld a, e
    sub TILEMAP_WIDTH
    ld e, a
.nextColumn\@
    dec c
    jr nz, .column\@

    ; Recover the original X and advance one row, wrapping at $9c00.
    ld a, e
    and $e0
    ld c, a
    ld a, e
    sub SCREEN_WIDTH
    and $1f
    or c
    add TILEMAP_WIDTH
    ld e, a
    jr nc, .nextRow\@
    inc d
    ld a, d
    and $03
    or HIGH(vBGMap0)
    ld d, a
.nextRow\@
    dec b
    jr nz, .row\@
ENDM

; Called with the LCD disabled and normal WRAM selected.
; Restore both VRAM planes at the current scrolling map origin.
LoadMapVramAndColors::
    ldh a, [rIE]
    push af
    xor a
    ldh [rIE], a

    ; A complete redraw supersedes any queued scrolling update.
    ldh [hRedrawRowOrColumnMode], a
    ld a, 2
    ldh [rWBK], a
    xor a
    ld [W2_RedrawAttributesValid], a
    ldh [rWBK], a
    ldh [rVBK], a

    ; Read the origin in normal WRAM, before selecting attribute RAM.
    ld a, [wMapViewVRAMPointer]
    ld e, a
    ld a, [wMapViewVRAMPointer + 1]
    ld d, a
    push de
    hlcoord 0, 0
    copy_visible_overworld_rows
    pop de

    ld a, 4
    ldh [rWBK], a
    ld a, 1
    ldh [rVBK], a
    ld hl, wOverworldAttributes
    copy_visible_overworld_rows

    ; Restore both banks before touching the normal stack.
    xor a
    ldh [rVBK], a
    ldh [rWBK], a
    pop af
    ldh [rIE], a
    ret

PURGE copy_visible_overworld_rows

; Refresh 1/3 of the window each frame. Called during vblank.
RefreshWindow::
	ldh a, [hAutoBGTransferEnabled]
	and a
	ret z

	; The interrupt may arrive late if the main engine or the LCD
	; handler was busy. A full tile/attribute third needs most of
	; VBlank; never start it in visible scanlines or late in VBlank.
	ldh a, [rLY]
	cp LY_VBLANK
	ret c
	cp LY_VBLANK + 2
	ret nc

	; Window tile IDs always belong to VRAM bank 0.
	xor a
	ldh [rVBK], a
	ld a, 2
	ldh [rWBK], a

	; Check that the pre-vblank functions have run already (if not, let it catch up)
	ld hl, W2_UpdatedWindowPortion
	ld a, [hl]
	and a
	jp z, .deferTransfer

	ld hl, sp + 0
	ld a, h
	ldh [hSPTemp], a
	ld a, l
	ldh [hSPTemp + 1], a ; save stack pointer
	ldh a, [hAutoBGTransferPortion]
	and a
	jr z, .transferTopThird
	dec a
	jr z, .transferMiddleThird
.transferBottomThird
	hlcoord 0, 2 * SCREEN_HEIGHT / 3
	ld sp, hl
	ldh a, [hAutoBGTransferDest + 1]
	ld h, a
	ldh a, [hAutoBGTransferDest]
	ld l, a
	ld de, 12 * TILEMAP_WIDTH
	add hl, de
	jr .doTransfer
.transferTopThird
	hlcoord 0, 0
	ld sp, hl
	ldh a, [hAutoBGTransferDest + 1]
	ld h, a
	ldh a, [hAutoBGTransferDest]
	ld l, a
	jr .doTransfer
.transferMiddleThird
	hlcoord 0, SCREEN_HEIGHT / 3
	ld sp, hl
	ldh a, [hAutoBGTransferDest + 1]
	ld h, a
	ldh a, [hAutoBGTransferDest]
	ld l, a
	ld de, 6 * TILEMAP_WIDTH
	add hl, de

; sp now points to map data in wram, hl points to vram destination.
.doTransfer
	ld b, SCREEN_HEIGHT / 3

.drawRow:
; unrolled loop and using pop for speed

REPT SCREEN_WIDTH / 2 - 1
	pop de
	ld [hl], e
	inc l
	ld [hl], d
	inc l
ENDR
	pop de
	ld [hl], e
	inc l
	ld [hl], d
	; Don't inc l this time.
	; Careful here, because credits break due to carry if you inc l and add a
	; with 12 instead of 13.

	ld a, 13
	add l
	ld l, a
	jr nc, .noCarry
	inc h
.noCarry
	dec b
	jr nz, .drawRow

	; Restore sp and set hl to point to destination again
	ld b, h
	ld c, l

	ldh a, [hSPTemp]
	ld h, a
	ldh a, [hSPTemp + 1]
	ld l, a
	ld sp, hl

	ld h, b
	ld l, c
	ld bc, -$c0
	add hl, bc

; BEGIN loading palette maps

	ld a, 1
	ldh [rVBK], a

	; Always update if using tile-based palettes
	ld a, [W2_TileBasedPalettes]
	and a
	jr nz, .continue

	; If using static palettes, we can check whether that's been updated
	ld a, [W2_StaticPaletteMapChanged_vbl]
	and a
	jr z, .completeTransfer

.continue
	; GDMA during mode 3 can corrupt unrelated tiles in *both* VRAM
	; banks. A 192-byte transfer takes less than two scanlines.
	; Keep the pending portion and palette buffer intact if too late.
	ldh a, [rLY]
	cp LY_VBLANK
	jr c, .deferTransfer
	cp LY_VBLANK + 7
	jr nc, .deferTransfer

	; DMA from W2_ScreenPalettesBuffer to hl (window attribute map)
	ld c, $51
	ld a, W2_ScreenPalettesBuffer >> 8
	ld [$ff00+c], a
	inc c
	ld a, W2_ScreenPalettesBuffer & $ff
	ld [$ff00+c], a
	inc c
	ld a, h
	ld [$ff00+c], a
	inc c
	ld a, l
	ld [$ff00+c], a
	inc c

	ld a, 6 * 32 / $10 - 1
	ld [$ff00+c], a ; Start DMA transfer
	xor a
	ld [W2_StaticPaletteMapChanged_vbl], a

.completeTransfer
	; Advance only after both planes have been transferred.
	xor a
	ld [W2_UpdatedWindowPortion], a
	ldh a, [hAutoBGTransferPortion]
	inc a
	cp 3
	jr c, .storePortion
	xor a
.storePortion
	ldh [hAutoBGTransferPortion], a
.deferTransfer
	xor a
	ldh [rVBK], a
	ldh [rWBK], a
	ret


; Replaces the "TransferBgRows" function. Called when menus first appear on top of bg
; layer. (called 3 times to fully draw it)
; b = # rows to copy
; hl = destination
; sp = source (need to restore sp after this)
WindowTransferBgRowsAndColors::
	; Store # of rows to copy
	ld a, $02
	ldh [rWBK], a
	ld a, b
	ld [W2_VBCOPYBGNUMROWS], a
	xor a
	ldh [rWBK], a

.nextRow
	ld c, l
; Copy tilemap
REPT SCREEN_WIDTH / 2 - 1
	pop de
	ld [hl], e
	inc l
	ld [hl], d
	inc l
ENDR
	pop de
	ld [hl], e
	inc l
	ld [hl], d

	; Go back to start of row to do palettes
	ld l, c
	add sp, -SCREEN_WIDTH
	ld a, $01
	ldh [rVBK], a
	ld a, $02
	ldh [rWBK], a

	ld d, W2_TilesetPaletteMap >> 8
REPT SCREEN_WIDTH / 2
	pop bc
	ld e, c
	ld a, [de]
	ld [hli], a
	ld e, b
	ld a, [de]
	ld [hli], a
ENDR

	; Advance through "unused" tiles
	ld a, $0c
	add l
	ld l, a
	jr nc, .noCarry
	inc h
.noCarry
	ld a, [W2_VBCOPYBGNUMROWS]
	dec a
	ld [W2_VBCOPYBGNUMROWS], a

	ld a, $00 ; Don't xor so we don't change the flags
	ldh [rVBK], a
	ldh [rWBK], a

	; Jump if W2_VBCOPYBGNUMROWS is nonzero
	jp nz, .nextRow

	ldh a, [hSPTemp]
	ld h, a
	ldh a, [hSPTemp + 1]
	ld l, a
	ld sp, hl

	; The original stack is restored. Restore both hardware bank bytes.
	jp RestoreRomBank9


; Called when scrolling the screen vertically (at vblank)
DrawMapRow::
	ld a, 2
	ldh [rWBK], a

	ld a, 1
	ld [W2_DrewRowOrColumn], a

	ld hl, wRedrawRowOrColumnSrcTiles ; This is wram bank 0
	ldh a, [hRedrawRowOrColumnDest]
	ld e, a
	ldh a, [hRedrawRowOrColumnDest + 1]
	ld d, a
	push de
	call .drawHalf ; draw upper half
	pop de
	ld a, TILEMAP_WIDTH
	add e
	ld e, a
	call .drawHalf ; draw lower half

    ; Start drawing attributes.
    ld a, 1
    ldh [rVBK], a

    ; Check for prepared overworld attributes.
    ld a, [W2_RedrawAttributesValid]
    and a
    jr nz, .drawPreparedAttributes

    ; Fall back to the original palette lookup.
    ld hl, wRedrawRowOrColumnSrcTiles
	ldh a, [hRedrawRowOrColumnDest]
	ld e, a
	ldh a, [hRedrawRowOrColumnDest + 1]
	ld d, a

	push de
	call .drawHalfPalette ; draw upper half
	pop de
	ld a, TILEMAP_WIDTH
	add e
	ld e, a
    call .drawHalfPalette ; draw lower half
    jp .finish

.drawPreparedAttributes
    ; Consume the prepared attribute data.
    xor a
    ld [W2_RedrawAttributesValid], a

    ld hl, W2_RedrawRowOrColumnSrcAttributes

    ldh a, [hRedrawRowOrColumnDest]
    ld e, a
    ldh a, [hRedrawRowOrColumnDest + 1]
    ld d, a

    ; Draw the upper row.
    push de
    call .drawHalf
    pop de

    ; Advance to the lower row.
    ld a, TILEMAP_WIDTH
    add e
    ld e, a
    jr nc, .drawLowerAttributeRow
    inc d

.drawLowerAttributeRow
    ; Wrap around the VRAM background map.
    ld a, d
    and HIGH(TILEMAP_AREA - 1)
    or HIGH(vBGMap0)
    ld d, a

    ; Draw the lower row.
    call .drawHalf

.finish
    xor a
    ldh [rWBK], a
    ldh [rVBK], a
    ret

.drawHalf
	ld c, SCREEN_WIDTH / 2
.loop2
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld a, e
	inc a
; the following 6 lines wrap us from the right edge to the left edge if necessary
	and %11111
	ld b, a
	ld a, e
	and %11100000
	or b
	ld e, a
	dec c
	jr nz, .loop2
	ret

.drawHalfPalette
	ld b, W2_TilesetPaletteMap >> 8
REPT 10
	ld a, [hli]
	ld c, a
	ld a, [bc]
	ld [de], a
	inc de
	ld a, [hli]
	ld c, a
	ld a, [bc]
	ld [de], a
	ld a, e
	inc a
; the following 6 lines wrap us from the right edge to the left edge if necessary
	and %11111
	ld c, a
	ld a, e
	and %11100000
	or c
	ld e, a
ENDR
	ret


; Called when scrolling the screen horizontally (at vblank)
DrawMapColumn::
	ld a, 2
	ldh [rWBK], a

	ld a, 1
	ld [W2_DrewRowOrColumn], a

	; Draw tiles
	ld hl, wRedrawRowOrColumnSrcTiles
	ldh a, [hRedrawRowOrColumnDest]
	ld e, a
	ldh a, [hRedrawRowOrColumnDest + 1]
	ld d, a
	ld c, SCREEN_HEIGHT
.loop1
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld a, TILEMAP_WIDTH - 1
	add e
	ld e, a
	jr nc, .noCarry
	inc d
.noCarry
; the following 4 lines wrap us from bottom to top if necessary
	ld a, d
	and HIGH(TILEMAP_AREA - 1)
	or $98
	ld d, a
	dec c
	jr nz, .loop1

    ; Draw attributes.
    ld a, 1
    ldh [rVBK], a

    ; Check for prepared overworld attributes.
    ld a, [W2_RedrawAttributesValid]
    and a
    jp nz, .drawPreparedAttributes

    ; Fall back to the original palette lookup.
    ld hl, wRedrawRowOrColumnSrcTiles
	ldh a, [hRedrawRowOrColumnDest]
	ld e, a
	ldh a, [hRedrawRowOrColumnDest + 1]
	ld d, a
	ld b, W2_TilesetPaletteMap >> 8
REPT SCREEN_HEIGHT
	ld a, [hli]
	ld c, a
	ld a, [bc]
	ld [de], a
	inc de
	ld a, [hli]
	ld c, a
	ld a, [bc]
	ld [de], a
	ld a, TILEMAP_WIDTH - 1
	add e
	ld e, a
	jr nc, .noCarry\@
	inc d
.noCarry\@
; the following 4 lines wrap us from bottom to top if necessary
	ld a, d
	and HIGH(TILEMAP_AREA - 1)
	or HIGH(vBGMap0)
	ld d, a
ENDR

    jr .finish

.drawPreparedAttributes
    ; Consume the prepared attribute data.
    xor a
    ld [W2_RedrawAttributesValid], a

    ld hl, W2_RedrawRowOrColumnSrcAttributes

    ldh a, [hRedrawRowOrColumnDest]
    ld e, a
    ldh a, [hRedrawRowOrColumnDest + 1]
    ld d, a

    ld c, SCREEN_HEIGHT

.attributeLoop
    ; Copy the two adjacent attributes.
    ld a, [hli]
    ld [de], a
    inc de

    ld a, [hli]
    ld [de], a

    ; Advance to the next VRAM row.
    ld a, TILEMAP_WIDTH - 1
    add e
    ld e, a
    jr nc, .attributeNoCarry
    inc d

.attributeNoCarry
    ; Wrap from the bottom of the BG map
    ; back to the top.
    ld a, d
    and HIGH(TILEMAP_AREA - 1)
    or HIGH(vBGMap0)
    ld d, a

    dec c
    jr nz, .attributeLoop

.finish
    xor a
    ldh [hRedrawRowOrColumnMode], a
    ldh [rVBK], a
    ldh [rWBK], a
    ret
