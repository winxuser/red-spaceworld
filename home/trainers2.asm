GetTrainerInformation::
	call GetTrainerName
	ld a, [wLinkState]
	and a
	jr nz, .linkBattle
	; Save both halves on the stack so nested bank switches cannot overwrite them.
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(TrainerPicAndMoneyPointers)
	call SetRomBank
	ld a, [wTrainerClass]
	dec a
	ld hl, TrainerPicAndMoneyPointers
	ld bc, $5
	call AddNTimes
	ld de, wTrainerPicPointer
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld de, wTrainerBaseMoney
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	pop af
	ld c, a
	pop af
	ld b, a
	ld a, c
	jp SetRomBank9
.linkBattle
	ld hl, wTrainerPicPointer
	ld de, RedPicFront
	ld [hl], e
	inc hl
	ld [hl], d
	ret

GetTrainerName::
	farjp GetTrainerName_
