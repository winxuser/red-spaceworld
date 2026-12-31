SECTION "Tile Attribute Home", ROM0

; Copy one 4x4 metatile's attributes from ROM
; into the surrounding attribute buffer in WRAM4.
;
; INPUT:
;   bc = source ROM bank ($001-$1ff)
;   hl = source attribute data
;   de = destination in WRAM4
;
; Clobbers af, bc, de and hl.
; Requires WRAM bank 1 on entry.

CopyMetatileAttributes::
    ; Preserve and temporarily disable interrupts.
    ; The caller's full ROM bank remains in the unchanged HRAM shadows.
    ldh a, [rIE]
    push af
    xor a
    ldh [rIE], a

    ; Select both attribute ROM bank registers without changing the shadows.
    ld a, c
    ld [rROMB0], a
    ld a, b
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
    ; HL is the four-byte far pointer; DE and BC are destination and size.
    ; Load the original VRAM bank 0 graphics.
    xor a
    ldh [rVBK], a
    call FarCopyData9

    ; Load optional VRAM bank 1 graphics.
    farjp LoadTilesetBank1Graphics
