PlayDefaultMusic::
	call WaitForSoundToFinish
	xor a
	ld c, a
	ld d, a
	ld [wLastMusicSoundID], a
	jr PlayDefaultMusicCommon

PlayDefaultMusicFadeOutCurrent::
; Fade out the current music and then play the default music.
	ld c, 10
	ld d, 0
	ld a, [wStatusFlags4]
	bit BIT_BATTLE_OVER_OR_BLACKOUT, a
	jr z, PlayDefaultMusicCommon
	xor a
	ld [wLastMusicSoundID], a
	ld c, 8
	ld d, c

PlayDefaultMusicCommon::
	ld a, [wWalkBikeSurfState]
	and a
	jr z, .walking
	cp $2
	jr z, .surfing
	ld a, MUSIC_BIKE_RIDING
	jr .next

.surfing
	ld a, MUSIC_SURFING

.next
	ld b, a
;	ld a, d
;	and a ; should current music be faded out first?
;	ld a, 0 ; BANK(Music_BikeRiding)
;	jr nz, .next2

; Only change the audio ROM bank if the current music isn't going to be faded
; out before the default music begins.
;	ld [wAudioROMBank], a

;.next2
; [wAudioSavedROMBank] will be copied to [wAudioROMBank] after fading out the
; current music (if the current music is faded out).
;	ld [wAudioSavedROMBank], a
	jr .next3

.walking
	ld a, [wMapMusicSoundID]
	ld b, a
;	call CompareMapMusicBankWithCurrentBank
;	jr c, .next4

.next3
	ld a, [wLastMusicSoundID]
	cp b ; is the default music already playing?
	ret z ; if so, do nothing

.next4
	ld a, c
	ld [wMusicFade], a
	ld a, b
	ld [wLastMusicSoundID], a
	ld [wMusicFadeID], a

; if no fade, play immediately
	ld a, [wMusicFade]
	and a
	jr nz, .next5
	ld a, b
	call PlayMusic
.next5

	ret

;UpdateMusic6Times::
;CompareMapMusicBankWithCurrentBank:
;	ret

; plays music or SFX specified by a. If value is $ff, music is stopped
PlaySound::
	push de
	cp $ff
	jr nz, .notff
	xor a
	call PlayMusic
	pop de
	ret
.notff
	ld e, a
	xor a
	ld d, a
	call PlaySFX
	pop de
	ret

;InitSound::
;	push hl
;	push de
;	push bc
;	push af
;
;	ldh a, [hLoadedROMBank]
;	push af
;	ld a, BANK(_InitSound)
;	ldh [hLoadedROMBank], a
;	ld [rROMB], a
;
;	call _InitSound
;
;	pop af
;	ldh [hLoadedROMBank], a
;	ld [rROMB], a
;
;	pop af
;	pop bc
;	pop de
;	pop hl
;	ret

UpdateSound::
;	push hl
;	push de
;	push bc
;	push af

	mbc5_push_bank
	ASSERT BANK(_UpdateSound) < $100, "Audio requires a low ROM bank"
	ld a, BANK(_UpdateSound)
	call SetRomBank

	call _UpdateSound

	mbc5_pop_bank

;	pop af
;	pop bc
;	pop de
;	pop hl
	ret

_LoadMusicByte::
; [wCurMusicByte] = [a:de]
; Internal hot path: audio entry points select a low engine bank.
; A is an eight-bit source bank ID. Bit 8 must already be clear.
; Keep the fast low-byte switch for each byte. The interrupt wrapper
; synchronizes the hardware from the shadow on entry.
	ASSERT BANK(LoadMusicByte) < $100, "Audio byte reader requires a low engine bank"
	ldh [hLoadedROMBank], a
	ld [rROMB0], a

	ld a, [de]
	ld [wCurMusicByte], a
	ld a, BANK(LoadMusicByte)

	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	ret

PlayMusic::
	ld e, a
	xor a
	ld d, a
; Play music de.

	push hl
	push de
	push bc
	push af

	mbc5_push_bank
	ASSERT BANK(_InitSound) == BANK(_PlayMusic), "Audio init and playback must share a bank"
	ASSERT BANK(_PlayMusic) < $100, "Audio requires a low ROM bank"
	ld a, BANK(_PlayMusic) ; aka BANK(_InitSound)
	call SetRomBank

	ld a, e
	and a
	jr z, .nomusic

	call _PlayMusic
	jr .end

.nomusic
	call _InitSound

.end
	mbc5_pop_bank
	pop af
	pop bc
	pop de
	pop hl
	ret

;PlayMusic2::
;	ld e, a
;	xor a
;	ld d, a
; Stop playing music, then play music de.
;
;	push hl
;	push de
;	push bc
;	push af
;
;	ldh a, [hLoadedROMBank]
;	push af
;	ld a, BANK(_PlayMusic)
;	ldh [hLoadedROMBank], a
;	ld [rROMB], a
;
;	push de
;	ld de, MUSIC_NONE
;	call _PlayMusic
;	call DelayFrame
;	pop de
;	call _PlayMusic
;
;	pop af
;	ldh [hLoadedROMBank], a
;	ld [rROMB], a
;
;	pop af
;	pop bc
;	pop de
;	pop hl
;	ret

PlayCry::
; Play monster a's cry.

	push hl
	push de
	push bc
	push af

	ld [wPokedexNum], a
	mbc5_push_bank
	; The predef dispatcher still requires a low caller bank. Preserve
	; the real caller above and enter a low bank only when necessary.
	ldh a, [hLoadedROMBankHigh]
	and a
	jr z, .predefReady
	ASSERT BANK(_PlayCry) < $100, "Audio requires a low ROM bank"
	ld a, BANK(_PlayCry)
	call SetRomBank
.predefReady
	predef IndexToPokedex
	ld a, [wPokedexNum]
	dec a
	ld e, a
	ld d, 0

	; Cries are stuck in one bank.
	ASSERT BANK(PokemonCries) < $100, "Audio requires a low ROM bank"
	ld a, BANK(PokemonCries)
	call SetRomBank

	ld hl, PokemonCries
rept 6 ; MON_CRY_LENGTH
	add hl, de
endr

	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl

	ld a, [hli]
	ld [wCryPitch], a
	ld a, [hli]
	ld [wCryPitch + 1], a
	ld a, [hli]
	ld [wCryLength], a
	ld a, [hl]
	ld [wCryLength + 1], a

	ASSERT BANK(_PlayCry) < $100, "Audio requires a low ROM bank"
	ld a, BANK(_PlayCry)
	call SetRomBank

	call _PlayCry

	mbc5_pop_bank
	
	call WaitForSoundToFinish

	pop af
	pop bc
	pop de
	pop hl
	ret

PlayBattleSound::
	push hl
	push de
	push bc
	push af

	push af
	ld a, c
	ld [wCryPitch], a
	ld a, b
	ld [wCryPitch + 1], a
	ld a, e
	ld [wCryLength], a
	ld a, d
	ld [wCryLength + 1], a
	pop af

	ld e, a
	xor a
	ld d, a

	mbc5_push_bank

	ASSERT BANK(_PlayBattleSound) < $100, "Audio requires a low ROM bank"
	ld a, BANK(_PlayBattleSound)
	call SetRomBank

	ld a, e
	ld [wCurSFX], a
	call _PlayBattleSound

	mbc5_pop_bank

	pop af
	pop bc
	pop de
	pop hl
	ret

PlaySFX::
; Play sound effect de.
; Sound effects are ordered by priority (highest to lowest)

	push hl
	push de
	push bc
	push af

	; Is something already playing?
;	call CheckSFX
;	jr nc, .play

	; Does it have priority?
;	ld a, [wCurSFX]
;	cp e
;	jr c, .done

.play
	mbc5_push_bank
	ASSERT BANK(_PlaySFX) < $100, "Audio requires a low ROM bank"
	ld a, BANK(_PlaySFX)
	call SetRomBank

	ld a, e
	ld [wCurSFX], a
	call _PlaySFX

	mbc5_pop_bank

.done
	pop af
	pop bc
	pop de
	pop hl
	ret

PlaySoundWaitForCurrent::
WaitPlaySFX::
	push af
	call WaitForSoundToFinish
	pop af
	jp PlaySound

; Wait for sound to finish playing
WaitForSoundToFinish::
WaitSFX::
	ld a, [wLowHealthAlarm]
	and a
	ret nz
	ld a, [wSFXDontWait]
	and a
	ret nz

; infinite loop until sfx is done playing

	push hl

.wait
	ld hl, wChannel5Flags1
	bit 0, [hl]
	jr nz, .wait
	ld hl, wChannel6Flags1
	bit 0, [hl]
	jr nz, .wait
	ld hl, wChannel7Flags1
	bit 0, [hl]
	jr nz, .wait
	ld hl, wChannel8Flags1
	bit 0, [hl]
	jr nz, .wait

	pop hl
	ret

WaitForSongToFinish::
.loop
	call IsSongPlaying
	jr c, .loop
	ret

IsSongPlaying::
; Return carry if any song channels are active.
	ld a, [wChannel1Flags1]
	bit 0, a
	jr nz, .playing
	ld a, [wChannel2Flags1]
	bit 0, a
	jr nz, .playing
	ld a, [wChannel3Flags1]
	bit 0, a
	jr nz, .playing
	ld a, [wChannel4Flags1]
	bit 0, a
	jr nz, .playing
	and a
	ret
.playing
	scf
	ret
