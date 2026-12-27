DrawHP:
; Draws the HP bar in the stats screen
	call GetPredefRegisters
	ld a, $1
	jr DrawHP_

DrawHP2:
; Draws the HP bar in the party screen
	call GetPredefRegisters
	ld a, $2

DrawHP_:
	ld [wHPBarType], a
	push hl
	ld a, [wLoadedMonHP]
	ld b, a
	ld a, [wLoadedMonHP + 1]
	ld c, a
	or b
	jr nz, .nonzeroHP
	xor a
	ld c, a
	ld e, a
	ld a, $6
	ld d, a
	jr .drawHPBarAndPrintFraction

.nonzeroHP
	ld a, [wLoadedMonMaxHP]
	ld d, a
	ld a, [wLoadedMonMaxHP + 1]
	ld e, a
	predef HPBarLength
	ld a, $6
	ld d, a
	ld c, a

.drawHPBarAndPrintFraction
	pop hl
	push de
	push hl
	push hl

	; HP numbers on the left, HP bar on the right.
	ldh a, [hUILayoutFlags]
	bit BIT_PARTY_MENU_HP_BAR, a
	jr z, .drawBar
	; Move HP bar seven tiles right.
	ld bc, 7
	add hl, bc
.drawBar
	call DrawHPBar
	pop hl

	ldh a, [hUILayoutFlags]
	bit BIT_PARTY_MENU_HP_BAR, a
	jr z, .printFractionBelowBar

	; Print HP numbers at the original starting position.
	ld bc, 0
	jr .printFraction
.printFractionBelowBar
	ld bc, SCREEN_WIDTH + 1 ; below bar
.printFraction
	add hl, bc
	ld de, wLoadedMonHP
	lb bc, 2, 3
	call PrintNumber
	ld a, '/'
	ld [hli], a
	ld de, wLoadedMonMaxHP
	lb bc, 2, 3
	call PrintNumber
	pop hl
	pop de
	ret

DEF SUMMARY_NUM_PAGES EQU 5
DEF SUMMARY_PAGE_MOVES EQU 2

StatusScreen:
	; Preserve the caller's transfer state, text delay and overworld flag.
	ldh a, [hAutoBGTransferEnabled]
	push af
	ld a, [wStatusFlags5]
	push af
	set BIT_NO_TEXT_DELAY, a
	ld [wStatusFlags5], a
	ld a, [wCheckFor180DegreeTurn]
	push af
	xor a
	ld [wCheckFor180DegreeTurn], a

	; Browsing is read-only: preserve the caller's menu and selected mon.
	ld a, [wCurrentMenuItem]
	push af
	ld a, [wWhichPokemon]
	push af
	call LoadMonData
	ld a, [wMonDataLocation]
	cp BOX_DATA
	jr c, .DontRecalculate
	; Mon is in a box or daycare
	ld a, [wLoadedMonBoxLevel]
	ld [wLoadedMonLevel], a
	ld [wCurEnemyLevel], a
	ld hl, wLoadedMonHPExp - 1
	ld de, wLoadedMonStats
	ld b, $1
	call CalcStats

.DontRecalculate
	ld hl, wStatusFlags2
	set BIT_NO_AUDIO_FADE_OUT, [hl]
	ld a, $33
	ldh [rAUDVOL], a ; Reduce volume
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call UpdateSprites
	call LoadHpBarAndStatusTilePatterns

	; Load HUD and font tile graphics
	call .LoadStatusScreenGraphics

	ldh a, [hTileAnimations]
	push af
	xor a
	ldh [hTileAnimations], a

	xor a
	ld [wStatusScreenPage], a
	ld [wStatusMoveCursor], a
	ld [wStatusMoveDetail], a
	ld [wCurrentMenuItem], a

	; Only a new Pokemon needs the portrait, identity and species palette.
.redrawMon
	farcall ClearSummaryMonCanvas
	call .LoadSummaryPortrait
	xor a
	ldh [hStartTileID], a
	inc a
	ld [wSpriteFlipped], a
	hlcoord 0, 0
	predef CopyUncompressedPicToTilemap
	xor a
	ld [wSpriteFlipped], a
	call .DrawSummaryMonHeader
	farcall DrawSummaryPartyBrowseHint

	hlcoord 0, 7
	ld c, SCREEN_WIDTH
	ld a, $76
.drawRow7LineLoop
	ld [hli], a
	dec c
	jr nz, .drawRow7LineLoop

	; Cache the portrait palette and fixed header attributes for this mon.
	ld b, SET_PAL_STATUS_SCREEN
	call RunPaletteCommand

.pageLoop
	; Build the new page offscreen. Keep rows 1..7 and the 7x7 portrait.
	; Clear only the title field and the ten rows below the divider.
	farcall ClearSummaryPageCanvas
	call .DrawSummaryPageTitle

	ld a, [wStatusScreenPage]
	and a
	jr z, .drawProfile
	dec a
	jp z, .drawStats
	dec a
	jp z, .drawMoves
	dec a
	jp z, .drawTraining
	jp .drawTrainer

.drawProfile
	; The party menu can leave its horizontal HP layout enabled.
	ldh a, [hUILayoutFlags]
	push af
	res BIT_PARTY_MENU_HP_BAR, a
	ldh [hUILayoutFlags], a
	hlcoord 0, 9
	predef DrawHP
	pop af
	ldh [hUILayoutFlags], a
	ld hl, wStatusScreenHPBarColor
	call GetHealthBarColor

	hlcoord 10, 9
	ld de, .TypeLabel
	call PlaceString
	hlcoord 10, 11
	predef PrintMonType
	call DrawVerticalDivider

	hlcoord 1, 13
	ld de, StatusText
	call PlaceString
	hlcoord 1, 15
	ld de, wLoadedMonStatus
	call PrintStatusCondition
	jp nz, .waitForInput
	hlcoord 1, 15
	ld de, OKText
	call PlaceString
	jp .waitForInput

.drawStats
	call .DrawStatLabels
	hlcoord 14, 8
	ld de, .ValueLabel
	call PlaceString
	FOR row, NUM_STATS
		hlcoord 16, 9 + row
		ld de, wLoadedMonStats + row * 2
		lb bc, 2, 3
		call PrintNumber
	ENDR
	farcall DrawSummaryStatBars
	hlcoord 1, 15
	ld de, .BarScaleLabel
	call PlaceString
	jp .waitForInput

.drawTraining
	call .DrawStatLabels
	hlcoord 1, 8
	ld de, .StatLabel
	call PlaceString
	hlcoord 9, 8
	ld de, .DVLabel
	call PlaceString
	hlcoord 12, 8
	ld de, .EXLabel
	call PlaceString
	call .DecodeDVs
	FOR row, NUM_STATS
		hlcoord 9, 9 + row
		ld de, wStatusScreenDVs + row
		lb bc, 1, 2
		call PrintNumber
		hlcoord 12, 9 + row
		ld de, wLoadedMonHPExp + row * 2
		lb bc, 2, 5
		call PrintNumber
	ENDR
	farcall DrawSummaryTrainingBars
	hlcoord 1, 15
	ld de, .TrainingScale
	call PlaceString
	hlcoord 1, 16
	ld de, .DVScale
	call PlaceString
	jp .waitForInput

.drawMoves
	farcall DrawSummaryMovesPage
	jp .waitForInput

.drawTrainer
	hlcoord 1, 8
	ld de, .TrainerOTLabel
	call PlaceString
	ld hl, OTPointers
	call .GetStringPointer
	ld d, h
	ld e, l
	hlcoord 5, 8
	call PlaceString
	hlcoord 1, 9
	ld de, .TrainerIDLabel
	call PlaceString
	hlcoord 9, 9
	ld de, wLoadedMonOTID
	lb bc, LEADING_ZEROES | 2, 5
	call PrintNumber
	farcall DrawSummaryTrainerExperience
	jp .waitForInput

.waitForInput
	hlcoord 0, 17
	ld de, .FooterText
	ld a, [wStatusScreenPage]
	cp SUMMARY_PAGE_MOVES
	jr nz, .drawFooter
	ld de, .MoveFooterText
	ld a, [wStatusMoveDetail]
	and a
	jr z, .drawFooter
	ld de, .MoveDetailFooterText
.drawFooter
	call PlaceString
	farcall ApplySummaryPagePalettes
	; Publish the finished tilemap/attributes in the normal three portions.
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	call GBPalNormal
	ld a, [wCheckFor180DegreeTurn]
	and a
	jr nz, .skipCry
	ld a, [wCurPartySpecies]
	call PlayCry
	ld a, 1
	ld [wCheckFor180DegreeTurn], a

.skipCry
.inputLoop
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	bit B_PAD_SELECT, a
	jp nz, .browsePrevious
	bit B_PAD_START, a
	jp nz, .browseNext
	ld a, [wStatusScreenPage]
	cp SUMMARY_PAGE_MOVES
	jr z, .moveInput
	ldh a, [hJoy5]
	bit B_PAD_A, a
	jp nz, .exitStatus
	bit B_PAD_B, a
	jp nz, .exitStatus
	bit B_PAD_RIGHT, a
	jr nz, .pressedRight
	bit B_PAD_LEFT, a
	jr nz, .pressedLeft
	jr .inputLoop

.moveInput
	ldh a, [hJoy5]
	bit B_PAD_RIGHT, a
	jr nz, .pressedRight
	bit B_PAD_LEFT, a
	jr nz, .pressedLeft
	ldh a, [hJoyPressed]
	bit B_PAD_B, a
	jr nz, .moveBack
	bit B_PAD_A, a
	jr nz, .moveToggle
	ld a, [wStatusMoveDetail]
	and a
	jr nz, .inputLoop
	ldh a, [hJoy5]
	bit B_PAD_UP, a
	jr nz, .moveUp
	bit B_PAD_DOWN, a
	jr nz, .moveDown
	jr .inputLoop
.moveUp
	farcall SummaryMovePrevious
	jp .inputLoop
.moveDown
	farcall SummaryMoveNext
	jp .inputLoop
.moveToggle
	farcall SummaryToggleMoveDetail
	jp nc, .inputLoop
	jp .pageLoop
.moveBack
	ld a, [wStatusMoveDetail]
	and a
	jp nz, .moveToggle
	jp .exitStatus

.pressedRight
	ld hl, wStatusScreenPage
	ld a, [hl]
	inc a
	cp SUMMARY_NUM_PAGES
	jr c, .savePage
	xor a
	jr .savePage

.pressedLeft
	ld hl, wStatusScreenPage
	ld a, [hl]
	dec a
	cp -1
	jr nz, .savePage
	ld a, SUMMARY_NUM_PAGES - 1

.savePage
	ld [hl], a
	xor a
	ld [wStatusMoveDetail], a
	jp .pageLoop

.browsePrevious
	farcall SummaryPartyPrevious
	jr .browseResult
.browseNext
	farcall SummaryPartyNext
.browseResult
	jp nc, .inputLoop
	call GBPalWhiteOutWithDelay3
	call LoadMonData
	xor a
	ld [wStatusMoveCursor], a
	ld [wStatusMoveDetail], a
	ld [wCheckFor180DegreeTurn], a
	; Keep wStatusScreenPage unchanged but update the entire identity.
	jp .redrawMon

.exitStatus
	pop af
	ldh [hTileAnimations], a
	pop af ; original Pokemon selected by the caller
	ld b, a
	ld a, [wWhichPokemon]
	cp b
	jr z, .restoreMenuItem
	ld a, b
	ld [wWhichPokemon], a
	call LoadMonData ; restore original cached stats and species for the PC
.restoreMenuItem
	pop af
	ld [wCurrentMenuItem], a
	pop af
	ld [wCheckFor180DegreeTurn], a
	pop af ; original no-text-delay flag
	ld hl, wStatusFlags5
	bit BIT_NO_TEXT_DELAY, a
	jr z, .restoreTextDelay
	set BIT_NO_TEXT_DELAY, [hl]
	jr .textDelayRestored
.restoreTextDelay
	res BIT_NO_TEXT_DELAY, [hl]
.textDelayRestored
	ld hl, wStatusFlags2
	res BIT_NO_AUDIO_FADE_OUT, [hl]
	ld a, $77
	ldh [rAUDVOL], a
	call GBPalWhiteOut
	call ClearScreen
	pop af ; caller's automatic BG transfer state
	ldh [hAutoBGTransferEnabled], a
	ret

.LoadSummaryPortrait
	hlcoord 0, 0
	call LoadFlippedFrontSpriteByMonIndex
	farcall LoadSummaryStatBarGraphics
	ret

; Only the page title changes when paging through a single Pokemon.
.DrawSummaryPageTitle
	ld a, [wStatusScreenPage]
	add a
	ld c, a
	ld b, 0
	ld hl, .PageTitles
	add hl, bc
	ld a, [hli]
	ld e, a
	ld d, [hl]
	hlcoord 8, 0
	jp PlaceString

; Optional nickname, species and compact metadata.
; The nickname row is not reserved when the names are identical.
.DrawSummaryMonHeader
	ld a, [wLoadedMonSpecies]
	ld [wNamedObjectIndex], a
	call GetMonName
	ld hl, NamePointers2
	call .GetStringPointer
	push hl
	ld a, [hl]
	cp '@'
	jr z, .sameName
	ld de, wNameBuffer
	ld b, NAME_LENGTH
.compareName
	ld a, [de]
	cp [hl]
	jr nz, .differentName
	cp '@'
	jr z, .sameName
	inc hl
	inc de
	dec b
	jr nz, .compareName
.sameName
	pop hl
	hlcoord 9, 1
	ld de, wNameBuffer
	call PlaceString
	hlcoord 9, 2
	jr .metadata
.differentName
	pop de
	hlcoord 9, 1
	call PlaceString
	hlcoord 9, 2
	ld de, wNameBuffer
	call PlaceString
	hlcoord 9, 3
.metadata
	push hl
	ld a, [wMonHIndex]
	ld [wPokedexNum], a
	ld [wCurSpecies], a
	predef IndexToPokedex
	pop hl
	push hl
	ld a, '№'
	ld [hli], a
	ld a, '<DOT>'
	ld [hli], a
	ld de, wPokedexNum
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	push hl
	call PrintLevelFull
	pop hl
	ld de, 9
	add hl, de
	push hl
	ld a, [wLoadedMonSpecies]
	ld [wGenderTemp], a
	call PrintGenderStatusScreen
	pop hl
	inc hl
	push hl
	ld de, wLoadedMonDVs
	callfar CheckShininess
	pop hl
	ret nc
	ld [hl], '[SHINY]'
	ret

.DrawStatLabels
	hlcoord 1, 9
	ld de, .HPText
	call PlaceString
	hlcoord 1, 10
	ld de, .AttackText
	call PlaceString
	hlcoord 1, 11
	ld de, .DefenseText
	call PlaceString
	hlcoord 1, 12
	ld de, .SpeedText
	call PlaceString
	hlcoord 1, 13
	ld de, .SpecialText
	jp PlaceString

; Gen 1 stores four DVs; HP is assembled from their low bits.
.DecodeDVs
	ld a, [wLoadedMonDVs]
	swap a
	and $f
	ld [wStatusScreenDVs + 1], a
	ld a, [wLoadedMonDVs]
	and $f
	ld [wStatusScreenDVs + 2], a
	ld a, [wLoadedMonDVs + 1]
	swap a
	and $f
	ld [wStatusScreenDVs + 3], a
	ld a, [wLoadedMonDVs + 1]
	and $f
	ld [wStatusScreenDVs + 4], a
	ld hl, wStatusScreenDVs + 1
	ld b, 4
	xor a
.hpDVLoop
	add a
	ld c, a
	ld a, [hli]
	and 1
	or c
	dec b
	jr nz, .hpDVLoop
	ld [wStatusScreenDVs], a
	ret

.PageTitles
	dw .ProfileTitle, .StatsTitle, .MovesTitle, .TrainingTitle, .TrainerTitle
	ASSERT @ - .PageTitles == SUMMARY_NUM_PAGES * 2
.ProfileTitle: db "PROFILE 1/5@"
.StatsTitle: db "STATS 2/5@"
.MovesTitle: db "MOVES 3/5@"
.TrainingTitle: db "TRAINING 4/5@"
.TrainerTitle: db "TRAINER 5/5@"
.TypeLabel: db "TYPE@"
.ValueLabel: db "VALUE@"
.BarScaleLabel: db "BAR SCALE: 400@"
.StatLabel: db "STAT@"
.DVLabel: db "DV@"
.EXLabel: db "STATEXP@"
.TrainingScale: db "STAT EXP MAX 65535@"
.DVScale: db "DV MAX 15@"
.TrainerOTLabel: db "OT:@"
.TrainerIDLabel: db "ID NO.@"
.HPText: db "HP@"
.AttackText: db "ATTACK@"
.DefenseText: db "DEFENSE@"
.SpeedText: db "SPEED@"
.SpecialText: db "SPECIAL@"
.FooterText: db "L/R PAGE    A/B BACK@"
.MoveFooterText: db "U/D A INFO  B BACK@"
.MoveDetailFooterText: db "A/B LIST    L/R PAGE@"

.GetStringPointer
	ld a, [wMonDataLocation]
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wMonDataLocation]
	cp DAYCARE_DATA
	ret z
	ld a, [wWhichPokemon]
	jp SkipFixedLengthTextEntries

.LoadStatusScreenGraphics:
	ld de, BattleHudTiles1
	ld hl, vChars2 tile $6d
	load_vram_bank9 BattleHudTiles1, 3
	call CopyVideoDataDouble9
	ld de, BattleHudTiles2
	ld hl, vChars2 tile $78
	load_vram_bank9 BattleHudTiles2, 1
	call CopyVideoDataDouble9
	ld de, BattleHudTiles3
	ld hl, vChars2 tile $76
	load_vram_bank9 BattleHudTiles3, 2
	call CopyVideoDataDouble9
	ld de, PTile
	ld hl, vChars2 tile $72
	load_vram_bank9 PTile, 1
	jp CopyVideoDataDouble9

PrintStatsBox:
	ld a, d
	ASSERT STATUS_SCREEN_STATS_BOX == 0
	and a
	jr nz, .LevelUpStatsBox

	hlcoord 11, 9
	ld de, .StatsText
	call PlaceString
	hlcoord 16, 10
	jr .printStatValues

.LevelUpStatsBox
	push de
	hlcoord 9, 2
	ld b, 8
	ld c, 9
	call TextBoxBorder
	pop de

	hlcoord 11, 3
	ld de, .StatsText
	call PlaceString
	hlcoord 16, 4

.printStatValues
	ld de, wLoadedMonAttack
	lb bc, 2, 3
	call .PrintStat
	ld de, wLoadedMonDefense
	call .PrintStat
	ld de, wLoadedMonSpeed
	call .PrintStat
	ld de, wLoadedMonSpecial
	jp PrintNumber

.PrintStat:
	push hl
	call PrintNumber
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	ret

.StatsText:
	db   "ATTACK"
	next "DEFENSE"
	next "SPEED"
	next "SPECIAL@"

DrawVerticalDivider:
	hlcoord 9, 8
	ld de, SCREEN_WIDTH
	ld b, 9

.loop
	ld [hl], $7C
	add hl, de
	dec b
	jr nz, .loop
	ret

PrintGenderStatusScreen:
	push hl
	ld de, wLoadedMonDVs
	callfar GetMonGender
	ld a, [wGenderTemp]
	and a
	jr z, .noGender
	dec a
	jr z, .male
	ld a, '♀'
	jr .printSymbol

.male
	ld a, '♂'
	jr .printSymbol

.noGender
	ld a, ' '

.printSymbol
	pop hl
	ld [hl], a
	ret

OTPointers:
	dw wPartyMonOT
	dw wEnemyMonOT
	dw wBoxMonOT
	dw wDayCareMonOT

NamePointers2:
	dw wPartyMonNicks
	dw wEnemyMonNicks
	dw wBoxMonNicks
	dw wDayCareMonName

StatusText:
	db "STATUS/@"

OKText:
	db "OK@"

PTile: INCBIN "gfx/font/P.1bpp"
