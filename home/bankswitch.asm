BankswitchHome::
; Switch to the 8-bit bank in a from ROM0.
; Preserve both halves of the previous MBC5 bank for BankswitchBack.
	ld [wBankswitchHomeTemp], a
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	ld [wBankswitchHomeSavedROMBank], a
	ld a, [wBankswitchHomeTemp]
	jp SetRomBank

BankswitchBack::
; Return to the complete bank saved by BankswitchHome.
	ld a, [wBankswitchHomeSavedROMBank]
	ld c, a
	pop af
	ld b, a
	ld a, c
	jp SetRomBank9

Bankswitch::
; self-contained legacy 8-bit far call.
; Preserve the complete calling bank, including MBC5 bit 8.
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	push af
	ld a, b
	call SetRomBank
	ld bc, .Return
	push bc
	jp hl
.Return
	pop af
	ld c, a
	pop af
	ld b, a
	ld a, c
	jp SetRomBank9

_LoadMapVramAndColors:
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(LoadMapVramAndColors)
	call SetRomBank
	call LoadMapVramAndColors
	pop af
	jp SetRomBank

SetRomBank::
	; Legacy 8-bit bank interface: always clear MBC5's ninth ROM bank bit.
	; Use SetRomBank9 for banks $100-$1ff.
	ldh [hLoadedROMBank], a
	ld [$2000], a
	push af
	xor a
	ld [$3000], a
	ldh [hLoadedROMBankHigh], a
	pop af
	ret


; MBC5 9-bit ROM bank interface for new code.
; Input: A = low eight bits, B = bit eight (0 or 1).
; Existing SetRomBank callers remain limited to banks $000-$0ff.
; The caller must preserve its own bank state when using this routine.
SetRomBank9::
	ldh [hLoadedROMBank], a
	ld [$2000], a
	push af
	ld a, b
	and 1
	ld [$3000], a
	ldh [hLoadedROMBankHigh], a
	pop af
	ret

; Restore the complete bank currently recorded in HRAM.
RestoreRomBank9::
	ldh a, [hLoadedROMBank]
	ld [$2000], a
	ldh a, [hLoadedROMBankHigh]
	ld [$3000], a
	ret

; Far call to any MBC5 ROM bank, including $100-$1ff.
; Input: BC = 9-bit bank number, HL = destination.
; Saves both bank bytes on the stack, so nested calls restore correctly.
Bankswitch9::
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	push af
	ld a, c
	call SetRomBank9
	ld bc, .Return
	push bc
	jp hl
.Return
	pop af
	ld c, a
	pop af
	ld b, a
	ld a, c
	jp SetRomBank9
