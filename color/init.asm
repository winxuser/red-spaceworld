PUSHS
SECTION "Extended WRAM Initialization", ROMX

InitGbcMode:: ; Sets double speed & clears extra memory
	ld a, $01
	; Set double speed mode
	ldh [rSPD], a
	stop

    ; Clear the usable portion of all six extended WRAM banks.
ClearGbcMemory::
    ; Entry and return use normal WRAM (bank 1). Prevent interrupts
    ; from switching banks or using the wrong stack while clearing.
    ldh a, [rIE]
    push af
    xor a
    ldh [rIE], a

    ld d, EXT_WRAM_LAST_BANK
.clearBank
    ld a, d
    ldh [rWBK], a
    ld hl, EXT_WRAM_START
    ld b, (EXT_WRAM_END - EXT_WRAM_START) / $100
    ld c, 0
    xor a
.clearPage
    ld [hli], a
    dec c
    jr nz, .clearPage
    dec b
    jr nz, .clearPage

    dec d
    ld a, d
    cp EXT_WRAM_FIRST_BANK - 1
    jr nz, .clearBank

    ; No calls or stack operations were made while another bank was
    ; selected. Restore the normal stack before restoring interrupts.
    xor a
    ldh [rWBK], a
    pop af
    ldh [rIE], a
    xor a
    ret

POPS
