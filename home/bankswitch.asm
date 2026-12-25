BankswitchHome::
; switches to bank # in a
; Only use this when in the home bank!
	ld [wBankswitchHomeTemp], a
	ldh a, [hLoadedROMBank]
	ld [wBankswitchHomeSavedROMBank], a
	ld a, [wBankswitchHomeTemp]
	jp SetRomBank

BankswitchBack::
; returns from BankswitchHome
	ld a, [wBankswitchHomeSavedROMBank]
	jp SetRomBank

Bankswitch::
; self-contained bankswitch, use this when not in the home bank
; switches to the bank in b
	ldh a, [hLoadedROMBank]
	push af
	ld a, b
	call SetRomBank
	ld bc, .Return
	push bc
	jp hl
.Return
	pop bc
	ld a, b
	jp SetRomBank

_LoadMapVramAndColors:
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(LoadMapVramAndColors)
	call SetRomBank
	call LoadMapVramAndColors
	pop af
	jp SetRomBank

SetRomBank::
	; MBC5 low byte. Bank bit 8 remains zero in this initial migration.
	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	ret

PUSHS
SECTION "MBC5 Banking", ROM0

; A = low eight bits, B = bit 8 (0 or 1).
; Preserves A, all flags and the other registers.
; For now, the caller MUST mask interrupts and execute from ROM0.
; The legacy interrupt handlers are not yet nine-bit aware.
SetRomBank9::
	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	push af
	ld a, b
	and 1
	ldh [hLoadedROMBankHigh], a
	ld [rROMB1], a
	pop af
	ret

; BC = ROM bank ($000-$1ff), HL = routine address.
; Intended for short, isolated routines until interrupts and legacy
; bank users are migrated. The callee must not enable interrupts,
; wait for VBlank or use legacy banking; nested masked calls are OK.
; Preserve the interrupt mask, both bank bytes, and callee result flags.
Bankswitch9NoIRQ::
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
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
	pop bc ; previous low byte in B, leave callee flags intact
	ld a, b
	pop bc ; previous high bit in B
	call SetRomBank9
	pop bc ; original interrupt mask in B
	ld a, b
	ldh [rIE], a
	ldh a, [hLoadedROMBank]
	ld b, a
	ret

POPS
