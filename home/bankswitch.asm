PUSHS
SECTION "MBC5 Banking", ROM0

BankswitchHome::
; Switch to low bank A from ROM0. Preserve the full caller bank.
; Single saved slot, as before: do not nest BankswitchHome calls.
	push bc
	ld b, a
	ldh a, [hLoadedROMBank]
	ld [wBankswitchHomeSavedROMBank], a
	ldh a, [hLoadedROMBankHigh]
	ld [wBankswitchHomeSavedROMBankHigh], a
	ld a, b
	pop bc
	jp SetRomBank

BankswitchBack::
; Return from BankswitchHome without changing BC or flags.
	push bc
	ld a, [wBankswitchHomeSavedROMBankHigh]
	ld b, a
	ld a, [wBankswitchHomeSavedROMBank]
	call SetRomBank9
	pop bc
	ret

Bankswitch::
; Legacy target bank in B, destination in HL.
; Restore the complete calling bank, keeping the callee's flags.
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
	pop bc
	ld a, b
	pop bc
	call SetRomBank9
	ld b, a
	ret

_LoadMapVramAndColors:
	mbc5_push_bank
	ASSERT BANK(LoadMapVramAndColors) < $100, "Legacy map VRAM routine needs a low bank"
	ld a, BANK(LoadMapVramAndColors)
	call SetRomBank
	call LoadMapVramAndColors
	mbc5_pop_bank
	ret

SetRomBank::
	; Legacy target bank in A. Keep the common low-bank path short.
	push af
	ldh a, [hLoadedROMBankHigh]
	and a
	jr nz, .clearHigh
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	ret
.clearHigh
	pop af
	push bc
	ld b, 0
	call SetRomBank9
	pop bc
	ret

; A = low bank byte, B = bit 8 (0 or 1).
; Mask interrupt sources while updating both bank registers and shadows.
; Preserve A, flags, and all other registers. Do not use DI/EI because
; IME may already be disabled. Requires a normal stack in ROM0.
SetRomBank9::
	; If bit 8 is unchanged, only update the low register. This also
	; accelerates upper-to-upper switches. The interrupt wrapper
	; resynchronizes the hardware from both shadows on entry.
	push af
	ldh a, [hLoadedROMBankHigh]
	xor b
	and 1
	jr nz, .fullSwitch
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	ret
.fullSwitch
	pop af
	push af
	push de
	ld d, a
	ldh a, [rIE]
	ld e, a
	xor a
	ldh [rIE], a
	ld a, d
	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	ld a, b
	and 1
	ldh [hLoadedROMBankHigh], a
	ld [rROMB1], a
	ld a, e
	ldh [rIE], a
	pop de
	pop af
	ret

; Restore a temporary hardware-only bank switch in an interrupt.
; Both bank shadows remain unchanged. Does not push onto the stack.
RestoreRomBank9::
	ldh a, [hLoadedROMBankHigh]
	ld [rROMB1], a
	ldh a, [hLoadedROMBank]
	ld [rROMB0], a
	ret

; Called by mbc5_pop_bank. After saving HL and BC the low AF word is
; at SP+6 and the high AF word at SP+8. The caller drops both words.
RestoreStackedROMBank::
	push hl
	push bc
	ld hl, sp + 9
	ld b, [hl] ; saved high bit
	dec hl
	dec hl
	ld a, [hld] ; saved low byte
	ld l, [hl] ; saved flags
	ld h, a
	push hl
	pop af
	call SetRomBank9
	pop bc
	pop hl
	ret

; Flag-preserving companion to RestoreStackedROMBank for homecall_sf.
; At SP+4 are the callee's flags; SP+8/9 hold the saved low AF,
; SP+10/11 the saved high AF. The caller drops the bank words.
RestoreStackedROMBankSF::
	push af
	push hl
	push de
	ld hl, sp + 11
	ld b, [hl] ; bank high bit
	dec hl
	dec hl
	ld a, [hld] ; bank low byte
	ld c, [hl] ; legacy saved flags returned in C
	ld hl, sp + 4
	ld l, [hl] ; callee flags
	ld h, a
	push hl
	pop af
	call SetRomBank9
	ld b, a ; legacy B = previous low bank
	pop de
	pop hl
	inc sp
	inc sp ; discard saved callee AF
	ret

; Keep the larger FarCopyData body out of the fixed High Home area.
FarCopyDataImpl:
	mbc5_push_bank
	ld a, [wBuffer]
	call SetRomBank
	jp FarCopyDataRestore

; Read one byte from a nine-bit ROM bank.
; BC = bank ($000-$1ff), HL = source address ($4000-$7fff).
; Returns A = byte; preserves BC, DE, HL, flags and the caller's bank.
FarReadByte9::
	push de
	mbc5_push_bank
	ld a, c
	call SetRomBank9
	ld e, [hl]
	mbc5_pop_bank
	ld a, e
	pop de
	ret

; Copy from a nine-bit far pointer without using shared scratch RAM.
; HL = pointer to [bank word, source address word] in the current bank or RAM.
; DE = writable destination, BC = byte count (zero is a no-op).
; Source must stay within its single ROMX bank; destination must be writable
; with the current WRAM/VRAM configuration. Does not switch WRAM or VRAM.
; Returns HL = end of source, DE = end of destination, BC = 0 for nonzero
; copies. Zero copies leave HL and DE alone. AF is unspecified.
; Restores the full caller bank, including when called from an upper bank.
FarCopyData9::
	ld a, b
	or c
	ret z
	mbc5_push_bank
	push bc
	ld a, [hli] ; bank low
	ld b, [hl] ; bank high
	inc hl
	push af
	ld a, [hli] ; source low
	ld h, [hl] ; source high
	ld l, a
	pop af
	call SetRomBank9
	pop bc
	jp FarCopyDataRestore

; Relocate the expanded far-text handler out of the fixed
; LoadMonFrontSprite ROM0 range (ends immediately before $1DD9).
TextCommand_FAR_UPPER::
	; TX_FAR_UPPER encodes bit 8. The legacy CP TX_FAR leaves carry clear.
	scf
	jr TextCommand_FAR
TextCommand_FAR::
; Both commands have a 16-bit pointer and one low bank byte.
; Carry on entry selects the upper half; preserve the full caller bank.
	pop hl
	mbc5_push_bank

	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]

	; Loads and mbc5_push_bank leave carry untouched.
	push bc
	ld b, 0
	rl b
	call SetRomBank9
	pop bc

	push hl
	ld l, e
	ld h, d
	call TextCommandProcessor
	pop hl

	mbc5_pop_bank
	jp NextTextCommand

; Sprite color wrapper relocated from fixed ColorizationHome to make
; room for the full bank save/restore without moving the header.
ColorOverworldSpriteBanked:
	ldh [hColorHackTmp], a ; Need to preserve value of 'a'

	mbc5_push_bank

	ASSERT BANK(ColorOverworldSprite) < $100, "Legacy color routine needs a low bank"
	ld a, BANK(ColorOverworldSprite)
	call SetRomBank

	ldh a, [hColorHackTmp]
	call ColorOverworldSprite

	ldh [hColorHackTmp], a
	mbc5_pop_bank
	ldh a, [hColorHackTmp]
	ret

; VBlank copy: carry = bank bit 8, B = bank low, C = tiles.
; DE = source address, HL = VRAM destination. Share the legacy copy loop
; and restore the complete caller bank when it finishes.
CopyVideoData9::
	ldh a, [hAutoBGTransferEnabled]
	push af
	ld a, 0 ; preserve incoming carry
	ldh [hAutoBGTransferEnabled], a
	mbc5_push_bank
	ldh [hROMBankTemp], a
	ld a, b
	ld b, 0
	rl b
	call SetRomBank9
	ld b, a
	jp CopyVideoDataBankReady

; Nonzero iff an interactive Pokédex description requested Left/Right.
; Only A and flags are changed. The latch survives nested far-text calls,
; letting each text processor return normally and restore its ROM bank.
PokedexTextPageInput::
	ld a, [wPokedexTextControl]
	and a
	ret z
	and PAD_LEFT | PAD_RIGHT
	ret nz
	ldh a, [hJoyPressed]
	and PAD_LEFT | PAD_RIGHT
	ret z
	or $80
	ld [wPokedexTextControl], a
	ret

POPS
