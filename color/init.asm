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

    ld d, 7
.clearBank
    ld a, d
    ldh [rWBK], a
    ld hl, $d000
    ld b, $0f ; 15 pages: $d000-$deff, leave $df00-$dfff alone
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
    cp 1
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
