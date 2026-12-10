; Retrieve the attribute data pointer for a tileset.
;
; INPUT:
;   a = tileset ID
;
; OUTPUT:
;   a = attribute ROM bank
;   hl = attribute data address
;   carry set on success
;   carry clear on invalid tileset
;
; Preserves BC and DE.

GetTilesetAttributePointer::
    cp NUM_TILESETS
    jr nc, .invalid

    push bc
    push de

    ; Calculate tileset ID * 3 using 16-bit arithmetic.
    ld c, a
    ld b, 0
    ld h, b
    ld l, c
    add hl, hl
    add hl, bc

    ld de, TilesetAttributePointers
    add hl, de

    ; Read the ROM bank and address.
    ld a, [hli]
    ld e, [hl]
    inc hl
    ld d, [hl]

    ld h, d
    ld l, e

    pop de
    pop bc

    scf
    ret

.invalid
    xor a
    ld hl, 0
    ret

; Read one attribute byte from WRAM bank 4.
;
; INPUT:
;   hl = attribute address
;
; OUTPUT:
;   a = attribute byte
;
; Requires WRAM bank 1 on entry.
; Preserves BC, DE and HL.

ReadAttributeRAMByte::
    push bc

    ; Preserve the interrupt enable mask.
    ldh a, [rIE]
    ld b, a

    ; Temporarily mask interrupts.
    xor a
    ldh [rIE], a

    ; Select attribute WRAM.
    ld a, 4
    ldh [rWBK], a

    ; Read attribute.
    ld c, [hl]

    ; Restore normal WRAM.
    xor a
    ldh [rWBK], a

    ; Restore interrupts.
    ld a, b
    ldh [rIE], a

    ld a, c
    pop bc
    ret


; Write one attribute byte to WRAM bank 4.
;
; INPUT:
;   hl = attribute address
;   a = attribute byte
;
; Requires WRAM bank 1 on entry.
; Preserves AF, BC, DE and HL.

WriteAttributeRAMByte::
    push af
    push bc

    ld c, a

    ; Preserve the interrupt enable mask.
    ldh a, [rIE]
    ld b, a

    ; Temporarily mask interrupts.
    xor a
    ldh [rIE], a

    ; Select attribute WRAM.
    ld a, 4
    ldh [rWBK], a

    ; Write attribute.
    ld [hl], c

    ; Restore normal WRAM.
    xor a
    ldh [rWBK], a

    ; Restore interrupts.
    ld a, b
    ldh [rIE], a

    pop bc
    pop af
    ret

; Initialise the attribute source for the current tileset.
;
; Requires WRAM bank 1 on entry.
; Preserves BC, DE and HL.
;
; Carry set on success.

LoadTilesetAttributes::
    push bc
    push de
    push hl

    ld a, [wCurMapTileset]
    call GetTilesetAttributePointer
    jr nc, .failure

    ; Preserve the attribute bank and pointer.
    ld d, h
    ld e, l
    ld c, a

    ; Store the attribute ROM bank.
    ld hl, wTilesetAttributeBank
    call WriteAttributeRAMByte

    ; Store the low byte of the pointer.
    ld hl, wTilesetAttributePointer
    ld a, e
    call WriteAttributeRAMByte

    ; Store the high byte of the pointer.
    inc hl
    ld a, d
    call WriteAttributeRAMByte

    scf
    jr .done

.failure
    xor a

.done
    pop hl
    pop de
    pop bc
    ret

; Generate the surrounding 24x20 tile attribute map.
;
; Uses the same 6x5 metatile area as LoadCurrentMapView.
;
; Requires WRAM bank 1 on entry.

GenerateSurroundingAttributes::
    ld a, [wCurrentTileBlockMapViewPointer]
    ld e, a
    ld a, [wCurrentTileBlockMapViewPointer + 1]
    ld d, a

    ld hl, wSurroundingAttributes
    ld b, SCREEN_BLOCK_HEIGHT

.rowLoop
    push hl
    push de

    ld c, SCREEN_BLOCK_WIDTH

.blockLoop
    push bc
    push de
    push hl

    ; Read the current metatile ID.
    ld a, [de]
    ld c, a

    ; Draw its attributes into the surrounding buffer.
    call DrawAttributeBlock

    pop hl
    pop de
    pop bc

    ; Advance horizontally by one metatile.
    ld a, BLOCK_WIDTH
    add l
    ld l, a
    jr nc, .nextBlock
    inc h

.nextBlock
    inc de
    dec c
    jr nz, .blockLoop

    ; Advance to the next row of map blocks.
    pop de

    ld a, [wCurMapWidth]
    add MAP_BORDER * 2
    add e
    ld e, a
    jr nc, .nextRow
    inc d

.nextRow
    ; Advance four rows in the attribute buffer.
    pop hl

    ld a, SURROUNDING_WIDTH * BLOCK_HEIGHT
    add l
    ld l, a
    jr nc, .continue
    inc h

.continue
    dec b
    jr nz, .rowLoop

    jp GenerateVisibleAttributes

; Draw one metatile's 16 attribute bytes.
;
; INPUT:
;   c  = metatile ID
;   hl = destination in WRAM4
;
; Clobbers AF, BC, DE and HL.

DrawAttributeBlock::
    ; Preserve the destination address.
    push hl

    ; Retrieve the current attribute data source.
    ld a, [wCurMapTileset]
    call GetTilesetAttributePointer
    jr nc, .invalid

    ; Preserve the source ROM bank.
    push af

    ; Calculate metatile ID * 16.
    ld a, c
    swap a
    ld b, a
    and $f0
    ld c, a
    ld a, b
    and $0f
    ld b, a

    ; Point to the selected metatile's attributes.
    add hl, bc

    ; Restore ROM bank and destination.
    pop af
    pop de

    ; Copy the 4x4 attribute block into WRAM4.
    jp CopyMetatileAttributes

.invalid
    pop hl
    ret

; Extract the visible 20x18 attribute map from
; the surrounding 24x20 attribute buffer.
;
; Requires WRAM bank 1 on entry.
; Clobbers AF, BC, DE and HL.

GenerateVisibleAttributes::
    ld hl, wSurroundingAttributes

    ; Adjust for the vertical position
    ; within the current metatile.
    ld a, [wYBlockCoord]
    and a
    jr z, .adjustX

    ld bc, SURROUNDING_WIDTH * 2
    add hl, bc

.adjustX
    ; Adjust for the horizontal position
    ; within the current metatile.
    ld a, [wXBlockCoord]
    and a
    jr z, .copyAttributes

    ld bc, BLOCK_WIDTH / 2
    add hl, bc

.copyAttributes
    ld de, wOverworldAttributes

    ; Preserve the interrupt enable mask.
    ldh a, [rIE]
    push af

    ; Disable interrupts temporarily.
    xor a
    ldh [rIE], a

    ; Select attribute WRAM.
    ld a, 4
    ldh [rWBK], a

    ld b, SCREEN_HEIGHT

.rowLoop
    ld c, SCREEN_WIDTH

.columnLoop
    ld a, [hli]
    ld [de], a
    inc de

    dec c
    jr nz, .columnLoop

    ; Skip the unused surrounding tiles.
    ld a, SURROUNDING_WIDTH - SCREEN_WIDTH
    add l
    ld l, a
    jr nc, .nextRow
    inc h

.nextRow
    dec b
    jr nz, .rowLoop

    ; Restore WRAM bank 1 before using
    ; the stack.
    xor a
    ldh [rWBK], a

    ; Restore interrupts.
    pop af
    ldh [rIE], a

    ret

; Copy two attributes directly from WRAM4 into WRAM2.
;
; INPUT:
;   hl = source in WRAM4
;   de = destination in WRAM2
;
; Advances HL and DE by two bytes.
; Preserves BC.
; Requires WRAM bank 1 on entry.

CopyRedrawAttributePair::
    push bc

    ; Preserve and temporarily mask interrupts.
    ldh a, [rIE]
    push af
    xor a
    ldh [rIE], a

    ; Read two attributes from WRAM4.
    ld a, 4
    ldh [rWBK], a

    ld b, [hl]
    inc hl
    ld c, [hl]
    inc hl

    ; Write both attributes into WRAM2.
    ld a, 2
    ldh [rWBK], a

    ld a, b
    ld [de], a
    inc de

    ld a, c
    ld [de], a
    inc de

    ; Restore normal WRAM before accessing the stack.
    xor a
    ldh [rWBK], a

    ; Allow interrupts between pairs.
    pop af
    ldh [rIE], a

    pop bc
    ret


; Prepare two newly exposed rows.

PrepareRedrawRowAttributes::
    ld de, W2_RedrawRowOrColumnSrcAttributes
    ld b, SCREEN_WIDTH

.copyLoop
    call CopyRedrawAttributePair
    dec b
    jr nz, .copyLoop
    ret


; Prepare two newly exposed columns.

PrepareRedrawColumnAttributes::
    ld de, W2_RedrawRowOrColumnSrcAttributes
    ld b, SCREEN_HEIGHT

.copyLoop
    call CopyRedrawAttributePair

    ; Advance to the next screen row.
    ld a, SCREEN_WIDTH - 2
    add l
    ld l, a
    jr nc, .nextRow
    inc h

.nextRow
    dec b
    jr nz, .copyLoop
    ret


; Prepare scrolling attributes and schedule
; the corresponding tile redraw.

ScheduleOverworldAttributeRedraw::
    ld a, [wSpritePlayerStateData1YStepVector]
    cp $01
    jr z, .south

    cp $ff
    jr z, .north

    ld a, [wSpritePlayerStateData1XStepVector]
    cp $01
    jr z, .east

    cp $ff
    jr z, .west

    ret

.north
    ld hl, wOverworldAttributes
    call PrepareRedrawRowAttributes
    call MarkRedrawAttributesValid
    jp ScheduleNorthRowRedraw

.south
    ld hl, wOverworldAttributes + SCREEN_WIDTH * 16
    call PrepareRedrawRowAttributes
    call MarkRedrawAttributesValid
    jp ScheduleSouthRowRedraw

.east
    ld hl, wOverworldAttributes + SCREEN_WIDTH - 2
    call PrepareRedrawColumnAttributes
    call MarkRedrawAttributesValid
    jp ScheduleEastColumnRedraw

.west
    ld hl, wOverworldAttributes
    call PrepareRedrawColumnAttributes
    call MarkRedrawAttributesValid
    jp ScheduleWestColumnRedraw


; Mark the prepared attribute buffer as ready.

MarkRedrawAttributesValid::
    ldh a, [rIE]
    push af

    xor a
    ldh [rIE], a

    ld a, 2
    ldh [rWBK], a

    ld a, 1
    ld [W2_RedrawAttributesValid], a

    xor a
    ldh [rWBK], a

    pop af
    ldh [rIE], a
    ret

; Load optional extended tileset graphics into VRAM bank 1.
;
; Requires LCD disabled and WRAM bank 1 selected.

LoadTilesetBank1Graphics::
    ld a, [wCurMapTileset]
    cp NUM_TILESETS
    ret nc

    ; Look up the upper MBC5 bank bit without changing the 3-byte pointer table.
    ld c, a
    ld b, 0
    ld hl, TilesetBank1GraphicsBankHighBytes
    add hl, bc
    ld a, [hl]
    push af

    ; Get the low ROM bank byte and graphics address.
    ld hl, TilesetBank1GraphicsPointers
    add hl, bc
    add hl, bc
    add hl, bc
    ld a, [hli]
    ld c, a
    ld a, [hli]
    ld h, [hl]
    ld l, a
    pop af
    ld b, a

    ; A zero 9-bit bank means no additional graphics.
    or c
    ret z

    ; Preserve both bytes of the caller's ROM bank and the interrupt mask.
    ldh a, [hLoadedROMBankHigh]
    push af
    ldh a, [hLoadedROMBank]
    push af
    ldh a, [rIE]
    push af
    xor a
    ldh [rIE], a

    ; HL = source pointer, B = bank high, C = bank low.
    ld a, c
    call SetRomBank9
    ld a, 1
    ldh [rVBK], a
    ld de, vTileset
    ld bc, MAP_TILESET_BANK1_SIZE tiles
    rst _CopyData

    xor a
    ldh [rVBK], a

    ; Restore the original ROM bank before re-enabling interrupts.
    pop af
    ld d, a
    pop af
    ld c, a
    pop af
    ld b, a
    ld a, c
    call SetRomBank9
    ld a, d
    ldh [rIE], a
    ret

; Optional VRAM bank 1 graphics for each tileset.
; Each entry contains a ROM bank and a 16-bit pointer.
; A zero bank indicates no additional graphics.

INCLUDE "data/tilesets/bank1_graphics.asm"

ASSERT TilesetBank1GraphicsPointersEnd - TilesetBank1GraphicsPointers == NUM_TILESETS * 3

; Save the current overworld tile IDs and attributes
; before drawing a menu or dialogue box.
;
; Requires WRAM bank 1 on entry.

SaveOverworldAttributeSnapshot::
    push af
    push bc
    push de
    push hl

    ; Invalidate the snapshot while preparing it.
    ldh a, [rIE]
    push af

    xor a
    ldh [rIE], a

    ld a, 2
    ldh [rWBK], a

    xor a
    ld [W2_OverworldAttributesValid], a

    ; Save the original screen tile IDs.
    ld hl, wTileMap
    ld de, W2_OverworldTiles
    ld bc, SCREEN_AREA

.copyTiles
    ld a, [hli]
    ld [de], a
    inc de

    dec bc
    ld a, b
    or c
    jr nz, .copyTiles

    ; Restore normal WRAM.
    xor a
    ldh [rWBK], a

    pop af
    ldh [rIE], a

    ; Copy the corresponding attributes from WRAM4
    ; into WRAM2 using our existing pair-copy helper.
    ld hl, wOverworldAttributes
    ld de, W2_OverworldAttributes
    ld b, SCREEN_AREA / 2

.copyAttributes
    call CopyRedrawAttributePair
    dec b
    jr nz, .copyAttributes

    ; Mark the completed snapshot as valid.
    ldh a, [rIE]
    push af

    xor a
    ldh [rIE], a

    ld a, 2
    ldh [rWBK], a

    ld a, 1
    ld [W2_OverworldAttributesValid], a

    xor a
    ldh [rWBK], a

    pop af
    ldh [rIE], a

    pop hl
    pop de
    pop bc
    pop af
    ret
