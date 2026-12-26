UpdateSprites::
	ld a, [wUpdateSpritesEnabled]
	dec a
	ret nz
	ld hl, hSkipOAMUpdates
	set 0, [hl]
	ASSERT BANK(_UpdateSprites) < $100, "Legacy helper requires a low bank"
	mbc5_push_bank
	ld a, BANK(_UpdateSprites)
	call SetRomBank
	call _UpdateSprites
	mbc5_pop_bank
	ld hl, hSkipOAMUpdates
	res 0, [hl]
	ret
