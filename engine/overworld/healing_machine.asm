; This function does the flashing pokeballs when healing pokemon
; HAXed to look better in color
AnimateHealingMachine:
	ld de, PokeCenterFlashingMonitorAndHealBall
	ld hl, vChars0 tile $7c
	load_vram_bank9 PokeCenterFlashingMonitorAndHealBall, 3 ; should be 2
	call CopyVideoData9
	ld hl, wUpdateSpritesEnabled
	ld a, [hl]
	push af
	ld [hl], $ff
	push hl
	ldh a, [rOBP1]
	push af
	ld a, $e0
	;ldh [rOBP1], a
	nop
	nop
	ld hl, wShadowOAMSprite33
	ld de, PokeCenterOAMData
	call CopyHealingMachineOAM

	ld a, 4
	ld [wMusicFade], a
	xor a
	ld [wMusicFadeID], a
.waitLoop
	ld a, [wMusicFade]
	and a ; is fade-out finished?
	jr nz, .waitLoop ; if not, check again

	ld a, [wPartyCount]
	ld b, a
.partyLoop
	call CopyHealingMachineOAM
	ld a, SFX_HEALING_MACHINE
	rst _PlaySound
	ld c, 30
	rst _DelayFrames
	dec b
	jr nz, .partyLoop
;	ld a, [wAudioROMBank]
;	cp BANK("Audio Engine 3")
;	ld [wAudioSavedROMBank], a
;	jr nz, .next
;	ld a, SFX_STOP_ALL_MUSIC
;	ld [wNewSoundID], a
;	rst _PlaySound
;	ld a, 0 ; BANK(Music_PkmnHealed)
;	ld [wAudioROMBank], a
;.next
	ld a, MUSIC_PKMN_HEALED
;	ld [wNewSoundID], a
	call PlayMusic
	ld d, %01110100
	call FlashSprite8Times
.waitLoop2
	ld a, [wChannel1MusicID]
	and a
	jr nz, .waitLoop2
;	ld a, [wChannelSoundIDs]
;	cp MUSIC_PKMN_HEALED ; is the healed music still playing?
;	jr z, .waitLoop2 ; if so, check gain

	ld c, 32
	rst _DelayFrames
	pop af
	ldh [rOBP1], a
	pop hl
	pop af
	ld [hl], a
	jp UpdateSprites

PokeCenterFlashingMonitorAndHealBall:
	INCBIN "gfx/overworld/heal_machine.2bpp"

; Pokeball sprites for the pokecenter
; HAXed to use palette 4
PokeCenterOAMData:
	; heal machine monitor
	dbsprite  4,  4,  4,  0, $7c, OAM_PAL1 | 4

	; poke balls 1-6
	; Row 1
	dbsprite  4,  5,  0,  0, $7d, OAM_PAL1 | 4          ; Top-Left
	dbsprite  5,  5,  0,  0, $7d, OAM_PAL1 | OAM_XFLIP | 4; Top-Right

	; Row 2
	dbsprite  4,  5,  0,  5, $7d, OAM_PAL1 | 4          ; Mid-Left
	dbsprite  5,  5,  0,  5, $7d, OAM_PAL1 | OAM_XFLIP | 4; Mid-Right

	; Row 3
	dbsprite  4,  5,  0,  10, $7d, OAM_PAL1 | 4          ; Bot-Left
	dbsprite  5,  5,  0,  10, $7d, OAM_PAL1 | OAM_XFLIP | 4; Bot-Right

; d = value to xor with palette
FlashSprite8Times:
	ld b, 8
.loop
	ldh a, [rOBP1]
	xor d
	ldh [rOBP1], a
	ld c, 10
	rst _DelayFrames
	dec b
	jr nz, .loop
	ret

CopyHealingMachineOAM:
; copy one OAM entry and advance the pointers
REPT 4
	ld a, [de]
	inc de
	ld [hli], a
ENDR
	ret
