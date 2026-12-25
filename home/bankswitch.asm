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
	ldh [hLoadedROMBankHigh], a
	ld [rROMB1], a
	pop af
	ret

; The debug build has only 15 bytes free at this location.
ASSERT @ - SetRomBank9 == $0e

POPS
