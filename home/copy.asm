FarCopyData::
; Copy bc bytes from a:hl to de.
	ld [wBuffer], a
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	push af
	ld a, [wBuffer]
	call SetRomBank
	rst _CopyData
	pop af
	ld c, a
	pop af
	ld b, a
	ld a, c
	jp SetRomBank9

CopyData::
; Copy bc bytes from hl to de.
	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	ld a, c
	or b
	jr nz, CopyData
	ret
