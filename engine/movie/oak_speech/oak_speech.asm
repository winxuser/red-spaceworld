PrepareOakSpeech:
	ld a, [wLetterPrintingDelayFlags]
	push af
	ld a, [wOptions]
	push af
	; Retrieve BIT_DEBUG_MODE set in DebugMenu for StartNewGameDebug.
	; BUG: StartNewGame carries over BIT_ALWAYS_ON_BIKE from previous save files,
	; which causes CheckForceBikeOrSurf to not return.
	; To fix this in debug builds, reset BIT_ALWAYS_ON_BIKE here or in StartNewGame.
	; In non-debug builds, the instructions can be removed.
	ld a, [wStatusFlags6]
	push af
	ld hl, wPlayerName
	ld bc, wBoxDataEnd - wPlayerName
	xor a
	call FillMemory
	ld hl, wSpriteDataStart
	ld bc, wSpriteDataEnd - wSpriteDataStart
	xor a
	call FillMemory
	pop af
	ld [wStatusFlags6], a
	pop af
	ld [wOptions], a
	pop af
	ld [wLetterPrintingDelayFlags], a
	ld a, [wOptionsInitialized]
	and a
	call z, InitOptions
	; These debug names are used for StartNewGameDebug.
	; TestBattle uses the debug names from DebugMenu.
	; A variant of this process is performed in PrepareTitleScreen.
	ld hl, DebugNewGamePlayerName
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	rst _CopyData
	ld hl, DebugNewGameRivalName
	ld de, wRivalName
	ld bc, NAME_LENGTH
	jp CopyData

OakSpeech:
	ld a, SFX_STOP_ALL_MUSIC
	rst _PlaySound
	ld a, 0 ; BANK(Music_Routes2)
	ld c, a
	ld a, MUSIC_ROUTES2
	call PlayMusic
	call ClearScreen
	call LoadTextBoxTilePatterns
	call PrepareOakSpeech
	predef InitPlayerData2
	ld hl, wNumBoxItems
	ld a, POTION
	ld [wCurItem], a
	ld a, 1
	ld [wItemQuantity], a
	call AddItemToInventory
	ld a, [wDefaultMap]
	ld [wDestinationMap], a
	call PrepareForSpecialWarp
	xor a
	ldh [hTileAnimations], a
	call GetOakPalID
	nop
	nop
	nop
	;ld a, [wStatusFlags6]
	;bit BIT_DEBUG_MODE, a
	;jp nz, .skipSpeech
	ld hl, BoyGirlText  ; added to the same file as the other oak text
	rst _PrintText     ; show this text
	call BoyGirlChoice ; added routine at the end of this file
	ld a, [wCurrentMenuItem]
	ld [wPlayerGender], a ; store player's gender. 00 for boy, 01 for girl
	call ClearScreen ; clear the screen before resuming normal intro
	ld de, ProfOakPic
	lb bc, LOW(BANK(ProfOakPic)), ($00 | (HIGH(BANK(ProfOakPic)) << 7))
	call IntroDisplayPicCenteredOrUpperRight
	call FadeInIntroPic
	ld hl, OakSpeechText1
	rst _PrintText
	call GBFadeOutToWhite
	;call ClearScreen
	call GetNidorinoPalID ; HAX
	ld a, NIDORINO
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	call GetMonHeader
	hlcoord 6, 4
	call LoadFlippedFrontSpriteByMonIndex
	call MovePicLeft
	ld hl, OakSpeechText2
	rst _PrintText
	call GBFadeOutToWhite
	call GetRedPalID ; HAX
	ld de, RedPicFront
	lb bc, LOW(BANK(RedPicFront)), ($00 | (HIGH(BANK(RedPicFront)) << 7))
	ld a, [wPlayerGender] 	; check gender
	and a      				; check gender
	jr z, .NotGreen1
	ld de, GreenPicFront
	lb bc, LOW(BANK(GreenPicFront)), ($00 | (HIGH(BANK(GreenPicFront)) << 7))
.NotGreen1:
	call IntroDisplayPicCenteredOrUpperRight
	call MovePicLeft
	ld hl, IntroducePlayerText
	rst _PrintText
	call ChoosePlayerName
	call GBFadeOutToWhite
	call GetRivalPalID ; HAX
	ld de, Rival1Pic
	lb bc, LOW(BANK(Rival1Pic)), ($00 | (HIGH(BANK(Rival1Pic)) << 7))
	call IntroDisplayPicCenteredOrUpperRight
	call FadeInIntroPic
	ld hl, IntroduceRivalText
	rst _PrintText
	call ChooseRivalName
.skipSpeech
	call GBFadeOutToWhite
	call GetRedPalID ; HAX
	ld de, RedPicFront
	lb bc, LOW(BANK(RedPicFront)), ($00 | (HIGH(BANK(RedPicFront)) << 7))
	ld a, [wPlayerGender] ; check gender
	and a      ; check gender
	jr z, .NotGreen2
	ld de, GreenPicFront
	lb bc, LOW(BANK(GreenPicFront)), ($00 | (HIGH(BANK(GreenPicFront)) << 7))
.NotGreen2:
	call IntroDisplayPicCenteredOrUpperRight
	call GBFadeInFromWhite
	ld a, [wStatusFlags3]
	and a ; ???
	jr nz, .next
	ld hl, OakSpeechText3
	rst _PrintText
.next
	ldh a, [hLoadedROMBank]
	push af
	ld a, SFX_SHRINK
	rst _PlaySound
	pop af
; PlaySound already restores the complete caller bank.
	ld c, 4
	rst _DelayFrames
	ld de, RedSprite
	ld hl, vSprites
	ld bc, BANK(RedSprite)
	ld a, [wPlayerGender] ; check gender
	and a
	jr z, .NotGreen3
	ld de,GreenSprite
	ld bc, BANK(GreenSprite)
.NotGreen3:
	ld a, b ; bank high
	rra
	ld b, c ; bank low
	ld c, $0c
	ld hl, vSprites
	call CopyVideoData9
	ld de,ShrinkPic1
	lb bc, LOW(BANK(ShrinkPic1)), ($00 | (HIGH(BANK(ShrinkPic1)) << 7))
	call IntroDisplayPicCenteredOrUpperRight
	ld c, 4
	rst _DelayFrames
	ld de, ShrinkPic2
	lb bc, LOW(BANK(ShrinkPic2)), ($00 | (HIGH(BANK(ShrinkPic2)) << 7))
	call IntroDisplayPicCenteredOrUpperRight
	call ResetPlayerSpriteData
	ldh a, [hLoadedROMBank]
	push af
;	ld a, 0 ; BANK(Music_PalletTown)
;	ld [wAudioROMBank], a
;	ld [wAudioSavedROMBank], a

	ld a, 10
	ld [wMusicFade], a
	xor a
	ld [wMusicFadeID], a

	pop af
; The code above does not require a ROM bank change.
	ld c, 20
	rst _DelayFrames
	hlcoord 6, 5
	ld b, 7
	ld c, 7
	call ClearScreenArea
	call LoadTextBoxTilePatterns
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	ld c, 50
	rst _DelayFrames
	call GBFadeOutToWhite
	jp ClearScreen

OakSpeechText1:
	text_far _OakSpeechText1
	text_end

OakSpeechText2:
	text_far _OakSpeechText2A
	; BUG: The cry played does not match the sprite displayed.
	sound_cry_nidorina
	text_far _OakSpeechText2B
	text_end

IntroducePlayerText:
	text_far _IntroducePlayerText
	text_end

IntroduceRivalText:
	text_far _IntroduceRivalText
	text_end

OakSpeechText3:
	text_far _OakSpeechText3
	text_end

BoyGirlText:
    text_far _BoyGirlText
    text_end

FadeInIntroPic:
	ld hl, IntroFadePalettes
	ld b, 6
.next
	ld a, [hli]
	ldh [rBGP], a
	ld c, 10
	rst _DelayFrames
	dec b
	jr nz, .next
	ret

IntroFadePalettes:
	dc 1, 1, 1, 0
	dc 2, 2, 2, 0
	dc 3, 3, 3, 0
	dc 3, 3, 2, 0
	dc 3, 3, 1, 0
	dc 3, 2, 1, 0

MovePicLeft:
	ld a, 119
	ldh [rWX], a
	call DelayFrame

	ld a, %11100100
	ldh [rBGP], a
.next
	call DelayFrame
	ldh a, [rWX]
	sub 8
	cp $FF
	ret z
	ldh [rWX], a
	jr .next

DisplayPicCenteredOrUpperRight:
	call GetPredefRegisters
IntroDisplayPicCenteredOrUpperRight:
; B = low bank, C bit 7 = bank bit 8
; DE = address of compressed pic
; C bits 0-6: 0 = centred, non-zero = upper-right
	push bc
	ld a, c
	rlca
	and 1
	ld c, b
	ld b, a
	call UncompressSpriteFromDE9
	ld hl, sSpriteBuffer1
	ld de, sSpriteBuffer0
	ld bc, 2 * SPRITEBUFFERSIZE
	rst _CopyData
	ld de, vFrontPic
	call InterlaceMergeSpriteBuffers
	pop bc
	ld a, c
	and $7f ; ignore bank bit 8 when choosing placement
	hlcoord 15, 1
	jr nz, .next
	hlcoord 6, 4
.next
	xor a
	ldh [hStartTileID], a
	predef_jump CopyUncompressedPicToTilemap

BoyGirlChoice::
	call SaveScreenTilesToBuffer1

	; Draw the gender selection box.
	hlcoord 13, 7
	lb bc, 3, 5
	call TextBoxBorder

	hlcoord 15, 8
	ld de, .genderOptions
	call PlaceString

	; Initialise menu variables.
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wMenuWatchMovingOutOfBounds], a
	ld [wMenuWrappingEnabled], a

	ld a, 8
	ld [wTopMenuItemY], a
	ld a, 14
	ld [wTopMenuItemX], a

	ld a, 1
	ld [wMaxMenuItem], a

	; Return control when moving the cursor or confirming.
	ld a, PAD_A | PAD_UP | PAD_DOWN
	ld [wMenuWatchedKeys], a

	farcall LoadGenderPreviewGraphics
	farcall LoadGenderPreviewPalettes
	call DrawGenderPreview

.inputLoop
	call HandleMenuInput
	bit B_PAD_A, a
	jr nz, .confirmed

	; Only redraw when the selection changes.
	ld a, [wLastMenuItem]
	ld b, a
	ld a, [wCurrentMenuItem]
	cp b
	jr z, .inputLoop

	call PlaceMenuCursor
	call DrawGenderPreview
	jr .inputLoop

.confirmed
	call LoadScreenTilesFromBuffer1

	; Restore the normal introduction palette mapping.
	ld b, SET_PAL_OAK_INTRO
	call RunPaletteCommand

	; Restore Oak's independent trainer palette.
	jp GetOakPalID

.genderOptions
	db   "BOY"
	next "GIRL@"

DrawGenderPreview::
	ld a, [wCurrentMenuItem]
	and a
	jr z, .draw

	ld a, PIC_SIZE

.draw
	hlcoord 3, 3
	ldh [hStartTileID], a
	predef_jump CopyUncompressedPicToTilemap
