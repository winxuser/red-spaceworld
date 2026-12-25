SECTION "Tile Attribute Home", ROM0

; Copy one 4x4 metatile's attributes from ROM
; into the surrounding attribute buffer in WRAM4.
;
; INPUT:
;   a  = source ROM bank
;   hl = source attribute data
;   de = destination in WRAM4
;
; Clobbers af, bc, de and hl.
; Requires WRAM bank 1 on entry.

CopyMetatileAttributes::
    ld b, a

    ; Preserve the current ROM bank.
    ldh a, [hLoadedROMBank]
    push af

    ; Preserve and temporarily disable interrupts.
    ldh a, [rIE]
    push af
    xor a
    ldh [rIE], a

    ; Select the low attribute ROM bank without changing the shadows.
    ld a, b
    ld [rROMB0], a
    xor a
    ld [rROMB1], a

    ; Select attribute WRAM bank.
    ld a, 4
    ldh [rWBK], a

    ; Each metatile contains four rows.
    ld b, 4

.row
    REPT 4
        ld a, [hli]
        ld [de], a
        inc de
    ENDR

    ; Advance to the next surrounding tile row.
    ld a, e
    add SURROUNDING_WIDTH - 4
    ld e, a
    jr nc, .noCarry
    inc d

.noCarry
    dec b
    jr nz, .row

    ; Restore WRAM bank 1 before accessing
    ; the stack.
    xor a
    ldh [rWBK], a

    ; Recover the interrupt mask.
    pop af
    ld c, a

    ; Restore both ROM bank registers from the unchanged shadows.
    pop af
    call RestoreRomBank9

    ; Restore interrupts.
    ld a, c
    ldh [rIE], a
    ret

; Generate the map attributes without modifying
; the registers returned by LoadCurrentMapView.

GenerateMapAttributesHome::
    push af
    push bc
    push de
    push hl

    farcall GenerateSurroundingAttributes

    pop hl
    pop de
    pop bc
    pop af
    ret

; Load both banks of overworld tileset graphics.

LoadTilesetGraphicsHome::
    ; Load the original VRAM bank 0 graphics.
    call FarCopyData2

    ; Load optional VRAM bank 1 graphics.
    farjp LoadTilesetBank1Graphics
