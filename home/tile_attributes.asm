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

    ; Attribute pointers currently use an eight-bit bank table.
    ; Explicitly clear MBC5 bank bit 8 instead of inheriting its old value.
    ; Preserve the source bank byte in B for the surrounding copy logic.
    push bc
    ld a, b
    ld b, 0
    call SetRomBank9
    pop bc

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
    ; Copy VRAM bank 0 graphics using both MBC5 ROM bank bytes.
    ; Input: A = low bank byte; wTilesetBankHigh = bit 8.
    ; Preserve BC (copy length) while selecting the ROM bank.
    ldh [hROMBankTemp], a
    ldh a, [hLoadedROMBankHigh]
    push af
    ldh a, [hLoadedROMBank]
    push af
    push bc
    ld a, [wTilesetBankHigh]
    ld b, a
    ldh a, [hROMBankTemp]
    call SetRomBank9
    pop bc
    rst _CopyData
    pop af
    ld c, a
    pop af
    ld b, a
    ld a, c
    call SetRomBank9

    ; Load optional VRAM bank 1 graphics.
    farjp LoadTilesetBank1Graphics
