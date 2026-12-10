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

    ; Preserve both bytes of the current MBC5 ROM bank.
    ldh a, [hLoadedROMBankHigh]
    push af
    ldh a, [hLoadedROMBank]
    push af

    ; Preserve and temporarily disable interrupts.
    ldh a, [rIE]
    push af
    xor a
    ldh [rIE], a

    ; Select the attribute ROM bank.
    ld a, b
    call SetRomBank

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

    ; Restore WRAM bank 1 before returning to the caller.
    ; On CGB, writing 0 to rWBK also selects bank 1.
    ld a, 1
    ldh [rWBK], a

    ; Recover the interrupt mask.
    pop af
    ld c, a

    ; Restore the original 9-bit ROM bank, including bank $100-$1ff.
    pop af
    ld d, a
    pop af
    ld b, a
    ld a, d
    call SetRomBank9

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
