; Reload map graphics and both visible background planes at the current scroll position.
ReloadMapData::
	mbc5_push_bank
	; All three loaders select their own data bank.
	call DisableLCD
	; Menu graphics may have selected the attribute/pattern bank.
	xor a
	ldh [rVBK], a
	call LoadTextBoxTilePatterns
	call LoadCurrentMapView
	call LoadTilesetTilePatternData
	call _LoadMapVramAndColors
	call EnableLCD
	mbc5_pop_bank
	ret

; reloads tileset tile patterns
ReloadTilesetTilePatterns::
	mbc5_push_bank
	ld a, [wCurMap]
	call SwitchToMapRomBank
	call DisableLCD
	call LoadTilesetTilePatternData
	call EnableLCD
	mbc5_pop_bank
	ret

; shows the town map and lets the player choose a destination to fly to
ChooseFlyDestination::
	ld hl, wStatusFlags4
	res BIT_NO_BATTLES, [hl]
	farjp LoadTownMap_Fly

; causes the text box to close without waiting for a button press after displaying text
DisableWaitingAfterTextDisplay::
	ld a, $01
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	ret
