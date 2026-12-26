_DisplayPokedex::
	ld hl, wStatusFlags5
	set BIT_NO_TEXT_DELAY, [hl]
	predef ShowPokedexData
	ld hl, wStatusFlags5
	res BIT_NO_TEXT_DELAY, [hl]
	; Reloading map data can reuse the shared name/species scratch byte.
	ld a, [wPokedexNum]
	push af
	call ReloadMapData
	ld c, 10
	rst _DelayFrames
	pop af
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	and a
	jr z, .done
	cp NUM_POKEMON + 1
	jr nc, .done
	dec a
	ld c, a
	ld b, FLAG_SET
	ld hl, wPokedexSeen
	predef FlagActionPredef
.done
	ld a, $1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	ret
