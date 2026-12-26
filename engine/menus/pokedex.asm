; Detail-page IDs. Standalone registration screens keep their legacy controls.
DEF DEX_DETAIL_INFO EQU 0
DEF DEX_DETAIL_STATS EQU 1
DEF DEX_DETAIL_MOVES EQU 2
DEF DEX_DETAIL_EVOS EQU 3
DEF DEX_DETAIL_MACHINES EQU 4
DEF DEX_DETAIL_COUNT EQU 5
DEF DEX_DETAIL_STANDALONE EQU $ff

; Detail graphics in the free gap between the icons and legacy dex tiles.
DEF DEX_FRAME_TOP_LEFT EQU $50
DEF DEX_FRAME_TOP EQU $51
DEF DEX_FRAME_TOP_RIGHT EQU $52
DEF DEX_FRAME_LEFT EQU $53
DEF DEX_FRAME_RIGHT EQU $54
DEF DEX_FRAME_BOT_LEFT EQU $55
DEF DEX_FRAME_BOTTOM EQU $56
DEF DEX_FRAME_BOT_RIGHT EQU $57
DEF DEX_FRAME_DIV_LEFT EQU $58
DEF DEX_FRAME_DIVIDER EQU $59
DEF DEX_FRAME_DIV_RIGHT EQU $5a

ShowPokedexMenu:
    ld a, [wListScrollOffset]
    push af
    xor a

	; Initialise Pokedex preview settings.
	ld [wPokedexShinyView], a
	ld [wPokedexSpritePending], a

	ld [wCurrentMenuItem], a
	ld [wListScrollOffset], a
	ld [wLastMenuItem], a
	inc a
	ld [wPokedexNum], a
	ldh [hJoy7], a
.setUpGraphics
	call GBPalWhiteOut
	call ClearScreen
	call UpdateSprites
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	callfar LoadPokedexTilePatterns
.doPokemonListMenu
	ld hl, wTopMenuItemY
	ld a, 2
	ld [hli], a ; top menu item Y
	ld a, 10
	ld [hli], a ; top menu item X
	inc a
	ld [wMenuWatchMovingOutOfBounds], a
	inc hl
	inc hl
	ld a, 6
	ld [hli], a ; max menu item ID
	ld [hl], PAD_LEFT | PAD_RIGHT | PAD_B | PAD_A | PAD_SELECT | PAD_START
	call HandlePokedexListMenu
	jr c, .openPokemonData ; if the player chose a pokemon from the list
.exitPokedex
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wPokedexShinyView], a
	ld [wPokedexTextControl], a
	ldh [hJoy7], a
	ld [wUnusedOverrideSimulatedJoypadStatesIndex], a
	ld [wOverrideSimulatedJoypadStatesMask], a
	pop af
	ld [wListScrollOffset], a
	call GBPalWhiteOutWithDelay3
	call RunDefaultPaletteCommand
	jp ReloadMapData

.openPokemonData
	call GetSelectedPokedexNum
	push af
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	pop af
	jr z, .doPokemonListMenu ; if not seen, ignore A press and return to list

	call PokedexToIndex
	xor a ; DEX_DETAIL_INFO
	ld [wPokedexDetailPage], a
	ld [wPokedexLearnsetOffset], a
	ld [wPokedexMoveCursor], a
	call ShowPokedexDataInternal ; Call data screen as a subroutine to keep the stack balanced

	; Reload graphics and palettes cleanly upon returning from the data entry
	call GBPalWhiteOut
	call ClearScreen
	call UpdateSprites
	ld b, SET_PAL_POKEDEX
	call RunPaletteCommand
	callfar LoadPokedexTilePatterns
	jp .doPokemonListMenu

; handles the list of pokemon on the left of the pokedex screen
; sets carry flag if player presses A, unsets carry flag if player presses B
HandlePokedexListMenu:
	xor a
	ldh [hAutoBGTransferEnabled], a

; Disable tile animations so overworld water/flowers don't overwrite sprite tiles
	ldh a, [hTileAnimations]
	push af
	xor a
	ldh [hTileAnimations], a

	call DrawPokedexUIBordersAndStats

; find the highest pokedex number among the pokemon the player has seen
	ld hl, wPokedexSeenEnd - 1
	ld bc, (wPokedexSeenEnd - wPokedexSeen) * 8 + 1
	; Ignore unused high bits in the final byte (251 species = 3 valid bits).
	ld a, [hld]
IF NUM_POKEMON & 7
	and (1 << (NUM_POKEMON & 7)) - 1
ENDC
	jr .scanSeenByte
.maxSeenPokemonLoop
	ld a, [hld]
.scanSeenByte
	ld d, 8
.maxSeenPokemonInnerLoop
    dec bc
    sla a
    jr c, .storeMaxSeenPokemon
    dec d
    jr nz, .maxSeenPokemonInnerLoop

    ; Stop before reading beyond wPokedexSeen.
    ; BC = 1 means all valid bits have been checked.
    ld a, b
    and a
    jr nz, .maxSeenPokemonLoop

    ld a, c
    cp 1
    jr z, .noSeenPokemon

    jr .maxSeenPokemonLoop

.noSeenPokemon
	xor a
	jr .saveMaxSeenPokemon
.storeMaxSeenPokemon
	ld a, c
.saveMaxSeenPokemon
	ld [wDexMaxSeenMon], a
	; Clamp the carried menu state to the last valid seven-row window.
	and a
	jr z, .emptyList
	cp 7
	jr nc, .fullList
	ld b, a
	xor a
	ld [wListScrollOffset], a
	ld a, b
	dec a
	jr .clampCursor
.fullList
	sub 7
	ld b, a
	ld a, [wListScrollOffset]
	cp b
	jr c, .fullCursor
	ld a, b
	ld [wListScrollOffset], a
.fullCursor
	ld a, 6
.clampCursor
	ld b, a
	ld a, [wCurrentMenuItem]
	cp b
	jr c, .loop
	ld a, b
	ld [wCurrentMenuItem], a
	jr .loop
.emptyList
	xor a
	ld [wListScrollOffset], a
	ld [wCurrentMenuItem], a
.loop
    xor a
    ldh [hAutoBGTransferEnabled], a

    ; Check whether the player is holding a direction.
    ldh a, [hJoyHeld]
    and PAD_UP | PAD_DOWN | PAD_LEFT | PAD_RIGHT
    jr z, .loadSelectedSprite

    ; Scrolling: skip expensive sprite decompression.
    ld a, [wPokedexSpritePending]
    and a
    jp nz, .drawPokedexList

    ; Clear the previous sprite only once.
    ld a, 1
    ld [wPokedexSpritePending], a

    hlcoord 1, 1
    lb bc, 7, 7
    call ClearScreenArea

    jp .drawPokedexList

.loadSelectedSprite
    ; If the sprite is pending, its area was
    ; already cleared during cursor movement.
    ld a, [wPokedexSpritePending]
    and a
    jr nz, .spriteAlreadyCleared

    ; Clear the sprite area if it wasn't
    ; previously cleared.
    hlcoord 1, 1
    lb bc, 7, 7
    call ClearScreenArea

.spriteAlreadyCleared
    ; Direction released: allow sprite loading.
    xor a
    ld [wPokedexSpritePending], a

    call GetSelectedPokedexNum
	push hl
	push de
	push bc
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	jr z, .skipSpriteLoading

	xor a
	ldh [hAutoBGTransferPortion], a

	ld a, 1
	ldh [hAutoBGTransferEnabled], a

    ; Transfer the top and middle thirds.
;	call DelayFrame
;	call DelayFrame

	xor a
	ldh [hAutoBGTransferEnabled], a

	ld a, [wPokedexNum]
	push af

	call PokedexToIndex
	ld a, [wPokedexNum]
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a

	call GetMonHeader

	hlcoord 1, 1
	call LoadFlippedFrontSpriteByMonIndex

	ld b, SET_PAL_POKEDEX
	call RunPaletteCommand
	call GBPalNormal

	pop af
	ld [wPokedexNum], a

.skipSpriteLoading
    pop bc
    pop de
    pop hl

.drawPokedexList
    hlcoord 10, 1
    lb bc, 15, 9
    call ClearScreenArea
	hlcoord 10, 3
	ld a, [wListScrollOffset]
	ld [wPokedexNum], a
    ld d, 7
    ld a, [wDexMaxSeenMon]
    and a
    jr z, .noSeenEntries

    cp 7
    jr nc, .printPokemonLoop

    ld d, a
    dec a
    ld [wMaxMenuItem], a
    jr .printPokemonLoop

.noSeenEntries
    xor a
    ld [wMaxMenuItem], a
    jp .drawPokedexCursor
; loop to print pokemon pokedex numbers and names inside the right box
.printPokemonLoop
	ld a, [wPokedexNum]
	inc a
	ld [wPokedexNum], a
	push af
	push de
	push hl
	push hl
	ld hl, wPokedexOwned
	call IsPokemonBitSet
	pop hl
	ld de, -SCREEN_WIDTH
	add hl, de
	inc hl
	jr z, .writeTile
	ld a, $72 ; pokeball tile
.writeTile
	ld [hl], a
	push hl
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	jr nz, .getPokedexPokemonName
	ld de, .dashedLine
	jr .skipGettingName
.dashedLine
	db "------<LF>@"
.getPokedexPokemonName
	ld a, [wPokedexNum]
	push af
	call PokedexToIndex
	call GetPokedexMonName
	pop af
	ld [wPokedexNum], a
.skipGettingName
	pop hl
	inc hl
	call PlaceString
	pop hl
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop de
	pop af
	ld [wPokedexNum], a
    dec d
    jr nz, .printPokemonLoop

.drawPokedexCursor
	; A zero-entry list has no selected row.
	ld a, [wDexMaxSeenMon]
	and a
	jr z, .displayList
    ; Draw the menu cursor at its current position.
    hlcoord 10, 2
	ld a, [wCurrentMenuItem]
	ld bc, 2 * SCREEN_WIDTH
	call AddNTimes
	ld [hl], '▶'

.displayList
	ld a, 01
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	call GBPalNormal

.waitForInput
    call JoypadLowSensitivity
	; Do not discard a button press just because a portrait is pending.
	ldh a, [hJoy5]
	and PAD_A | PAD_B | PAD_SELECT | PAD_START
	jr nz, .checkInput
	; If scrolling has stopped, load the selected sprite.
    ldh a, [hJoyHeld]
    and PAD_UP | PAD_DOWN | PAD_LEFT | PAD_RIGHT
    jr nz, .checkSpriteInput

    ld a, [wPokedexSpritePending]
    and a
    jp nz, .loop

.checkSpriteInput

    ; Faster initial repeat when holding UP or DOWN.
    ; The normal menu delay is 30 frames.
    ; Reduce it to 10 frames for Pokedex navigation.
    ldh a, [hJoyPressed]
    and PAD_UP | PAD_DOWN
    jr z, .checkInput

    ld a, 10
    ldh [hFrameCounter], a

.checkInput
    ldh a, [hJoy5]
    and PAD_UP | PAD_DOWN | PAD_LEFT | PAD_RIGHT | PAD_A | PAD_B | PAD_SELECT | PAD_START
    jr z, .waitForInput

	; Clear current cursor arrow before moving
	push af
	hlcoord 10, 2
	ld a, [wCurrentMenuItem]
	ld bc, 2 * SCREEN_WIDTH
	call AddNTimes
	ld [hl], ' '
	pop af

	bit B_PAD_B, a
	jp nz, .buttonBPressed
	bit B_PAD_A, a
	jp nz, .buttonAPressed
	bit B_PAD_UP, a
	jr nz, .pressedUp
	bit B_PAD_DOWN, a
	jr nz, .pressedDown
	bit B_PAD_LEFT, a
	jr nz, .pressedLeft
	bit B_PAD_RIGHT, a
	jr nz, .pressedRight
	bit B_PAD_SELECT, a
	jp nz, .checkIfSelectPressed
	bit B_PAD_START, a
	jp nz, .checkIfStartPressed
	jp .loop

.pressedUp
    ld a, [wCurrentMenuItem]
    and a
    jr z, .scrollUpPage

    dec a
    ld [wCurrentMenuItem], a

    ; List has not scrolled.
    ; Update only the cursor.
    jp .cursorOnlyMove
.scrollUpPage
	ld a, [wListScrollOffset]
	and a
	jp z, .drawPokedexCursor
	dec a
	ld [wListScrollOffset], a
	jp .loop
.pressedDown
	ld a, [wCurrentMenuItem]
	cp 6
	jr z, .scrollDownPage
	ld b, a
	ld a, [wListScrollOffset]
	add b
	inc a
	ld hl, wDexMaxSeenMon
	cp [hl]
	jp nc, .drawPokedexCursor
	ld a, b
    inc a
    ld [wCurrentMenuItem], a

    ; List has not scrolled.
    ; Update only the cursor.
    jp .cursorOnlyMove

.scrollDownPage
	ld a, [wDexMaxSeenMon]
	cp 7
	jp c, .drawPokedexCursor
	sub 7
	ld b, a
	ld a, [wListScrollOffset]
	cp b
	jp nc, .drawPokedexCursor
	inc a
	ld [wListScrollOffset], a
	jp .loop
.pressedLeft
	ld a, [wListScrollOffset]
	and a
	jp z, .drawPokedexCursor
	sub 7
	ld [wListScrollOffset], a
	jp nc, .loop
	xor a
	ld [wListScrollOffset], a
	jp .loop
.pressedRight
	ld a, [wDexMaxSeenMon]
	cp 7
	jp c, .drawPokedexCursor
	sub 7
	ld b, a
	ld a, [wListScrollOffset]
	cp b
	jp nc, .drawPokedexCursor
	add 7
	cp b
	jr c, .storeRightPage
	ld a, b
.storeRightPage
	ld [wListScrollOffset], a
	jp .loop

.cursorOnlyMove
    ; Disable automatic background transfers while editing tiles.
    xor a
    ldh [hAutoBGTransferEnabled], a

    ; If the sprite is already pending, don't clear it again.
    ld a, [wPokedexSpritePending]
    and a
    jr nz, .cursorOnlyDraw

    ; Mark the Pokemon sprite for loading when movement stops.
    ld a, 1
    ld [wPokedexSpritePending], a

    ; Clear the old Pokemon sprite once.
    hlcoord 1, 1
    lb bc, 7, 7
    call ClearScreenArea

.cursorOnlyDraw
    ; The old cursor was cleared by the input handler.
    ; Draw the new cursor without rebuilding the Pokemon list.
    jp .drawPokedexCursor

.checkIfSelectPressed
	ld a, [wDexMaxSeenMon]
	and a
	jp z, .waitForInput
    ; Switch between normal and shiny colours.
    call TogglePokedexShinyPreview

    ; Restore the cursor that the input handler erased.
    hlcoord 10, 2
    ld a, [wCurrentMenuItem]
    ld bc, 2 * SCREEN_WIDTH
    call AddNTimes
    ld [hl], '▶'

    ; No need to redraw the Pokemon, list, or borders.
    jp .waitForInput

.checkIfStartPressed
	; START now opens the dex tools chooser; carry requests habitat.
	farcall ShowPokedexTools
	jr nc, .reloadAfterTools
	call GetSelectedPokedexNum
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	jr z, .reloadAfterTools
	call PokedexToIndex
	predef LoadTownMap_Nest
.reloadAfterTools
	call GBPalWhiteOut
	call ClearScreen
	call UpdateSprites
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	callfar LoadPokedexTilePatterns
	call DrawPokedexUIBordersAndStats
	ld a, 1
	ld [wPokedexSpritePending], a
	jp .loop

.buttonAPressed
	pop af
	ldh [hTileAnimations], a
	scf
	ret

.buttonBPressed
	pop af
	ldh [hTileAnimations], a
	and a
	ret

TogglePokedexShinyPreview:
    ; Save the current Pokemon's internal index.
    ld a, [wPokedexNum]
    push af

    ; Toggle normal / shiny preview.
    ld a, [wPokedexShinyView]
    xor 1
    ld [wPokedexShinyView], a

    ; Refresh the Pokemon's palette.
    ld b, SET_PAL_POKEDEX
    call RunPaletteCommand
    call GBPalNormal

    ; Restore the current Pokemon's internal index.
    pop af
    ld [wPokedexNum], a
    ret

GetSelectedPokedexNum:
	ld a, [wListScrollOffset]
	ld b, a
	ld a, [wCurrentMenuItem]
	add b
	inc a
	ld [wPokedexNum], a
	ret

DrawPokedexUIBordersAndStats:
	hlcoord 0, 0
	lb bc, 7, 7
	call TextBoxBorder

	hlcoord 0, 9
	lb bc, 7, 7
	call TextBoxBorder

	hlcoord 9, 0
	lb bc, 16, 9
	call TextBoxBorder

	hlcoord 1, 10
	ld de, PokedexSeenText
	call PlaceString
	farcall CountPokedexSeenBits
	ld de, wNumSetBits
	hlcoord 3, 11
	lb bc, 1, 3
	call PrintNumber

	hlcoord 1, 12
	ld de, PokedexOwnText
	call PlaceString
	farcall CountPokedexOwnedBits
	ld de, wNumSetBits
	hlcoord 3, 13
	lb bc, 1, 3
	call PrintNumber

	hlcoord 1, 15
	ld de, PokedexToolsHint
	call PlaceString
	ret

PokedexToolsHint:
	db "START<LF>TOOLS@"

PokedexSeenText:
	db "SEEN@"

PokedexOwnText:
	db "OWN@"

IsPokemonBitSet:
	ld a, [wPokedexNum]
	and a
	jr z, .invalid
	cp NUM_POKEMON + 1
	jr nc, .invalid
	dec a
	ld c, a
	ld b, FLAG_TEST
	predef FlagActionPredef
	ld a, c
	and a
	ret
.invalid
	ld c, 0
	xor a
	ret

ShowPokedexData:
	ld a, [wPokedexNum]
	push af
	xor a
	ld [wPokedexShinyView], a
	ld a, DEX_DETAIL_STANDALONE
	ld [wPokedexDetailPage], a
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call UpdateSprites
	callfar LoadPokedexTilePatterns
	pop af
	ld [wPokedexNum], a

ShowPokedexDataInternal:
	xor a
	ld [wPokedexTextControl], a
	ld hl, wStatusFlags2
	set BIT_NO_AUDIO_FADE_OUT, [hl]
	ld a, $33
	ldh [rAUDVOL], a
	call GBPalWhiteOut
	call ClearScreen
	ld a, [wPokedexNum]
	ld [wCurPartySpecies], a
	push af
	ld b, SET_PAL_POKEDEX
	call RunPaletteCommand
	pop af
	ld [wPokedexNum], a
	ldh a, [hTileAnimations]
	push af
	xor a
	ldh [hTileAnimations], a

	farcall DrawPokedexDetailFrame
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STATS
	jp z, .drawStatsPage
	cp DEX_DETAIL_MOVES
	jp z, .drawMovesPage
	cp DEX_DETAIL_EVOS
	jp z, .drawEvosPage
	cp DEX_DETAIL_MACHINES
	jp z, .drawMachinesPage
	cp DEX_DETAIL_STANDALONE
	jr z, .drawOverview
	farcall ApplyDexInfoPaletteMap
	hlcoord 9, 1
	ld de, PokedexInfoPageTitle
	call PlaceString
	hlcoord 9, 3
	ld de, PokedexInfoClassLabel
	call PlaceString
.drawOverview

	; These are raw tile IDs ($58-$5a), not text characters. In the
	; text engine $58 prompts for A/B and $59/$5a expand battle names.
	ld hl, PokedexDataDividerLine
	decoord 0, 9
	ld bc, SCREEN_WIDTH
	rst _CopyData

	hlcoord 9, 6
	ld de, HeightWeightText
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STANDALONE
	jr z, .printMeasurements
	ld de, PokedexInfoMeasurements
.printMeasurements
	call PlaceString

	call GetMonName
	hlcoord 9, 2
	call PlaceString

	ld hl, PokedexEntryPointers
	ld a, [wPokedexNum]
	dec a
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]

	hlcoord 9, 4
	call PlaceString

	ld h, b
	ld l, c
	push de
	ld a, [wPokedexNum]
	push af
	call IndexToPokedex

	hlcoord 2, 8
	ld a, '№'
	ld [hli], a
	ld a, '<DOT>'
	ld [hli], a
	ld de, wPokedexNum
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber

	ld hl, wPokedexOwned
	call IsPokemonBitSet
	pop af
	ld [wPokedexNum], a
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	pop de

	push af
	push bc
	push de
	push hl

	; Show the existing caught flag on the interactive page only.
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STANDALONE
	jr z, .showPortrait
	ld a, c
	and a
	ld de, PokedexInfoSeen
	jr z, .printRegistration
	ld de, PokedexInfoCaught
.printRegistration
	hlcoord 9, 8
	call PlaceString
.showPortrait
	call Delay3
	call GBPalNormal
	call GetMonHeader
	hlcoord 1, 1
	call LoadFlippedFrontSpriteByMonIndex

	ld a, [wPokedexNum]
	push af
	ld a, [wCurPartySpecies]
	call PlayCry
	pop af
	ld [wPokedexNum], a

	pop hl
	pop de
	pop bc
	pop af

	ld a, c
	and a
	jp z, .waitForButtonPress
	inc de
	ld a, [de]
	hlcoord 12, 6
	lb bc, 1, 2
	call PrintNumber
	ld a, '′'
	ld [hl], a
	inc de
	inc de
	hlcoord 15, 6
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	ld a, '″'
	ld [hl], a

	inc de
	inc de
	inc de
	push de
	ld hl, hDexWeight
	ld a, [hl]
	push af
	ld a, [de]
	ld [hli], a
	ld a, [hl]
	push af
	dec de
	ld a, [de]
	ld [hl], a
	ld de, hDexWeight
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STANDALONE
	hlcoord 11, 8
	jr z, .printWeight
	hlcoord 11, 7
.printWeight
	lb bc, 2, 5
	call PrintNumber
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STANDALONE
	hlcoord 14, 8
	jr z, .weightDecimal
	hlcoord 14, 7
.weightDecimal
	ldh a, [hDexWeight + 1]
	sub 10
	ldh a, [hDexWeight]
	sbc 0
	jr nc, .next
	ld [hl], '0'
.next
	inc hl
	ld a, [hli]
	ld [hld], a
	ld [hl], '<DOT>'
	pop af
	ldh [hDexWeight + 1], a
	pop af
	ldh [hDexWeight], a
	pop hl
	inc hl
	; Only the interactive detail screen permits page changes during text.
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STANDALONE
	jr z, .startDescription
	; Refresh the edge state so a direction held from the preceding page
	; cannot immediately trigger another switch.
	push hl
	call Joypad
	pop hl
	ld a, $80
	ld [wPokedexTextControl], a
.startDescription
	bccoord 1, 11
	ld a, %10
	ldh [hClearLetterPrintingDelayFlags], a
	call TextCommandProcessor
	xor a
	ldh [hClearLetterPrintingDelayFlags], a
	ld a, [wPokedexTextControl]
	ld b, a
	xor a
	ld [wPokedexTextControl], a
	ld a, b
	and PAD_LEFT | PAD_RIGHT
	jp nz, .applyPageDirection
	jp .waitForButtonPress
.drawStatsPage
	farcall DrawPokedexStatsPage
	jp .waitForButtonPress
.drawMovesPage
	farcall DrawPokedexMovesPage
	jp .waitForButtonPress
.drawEvosPage
	farcall DrawPokedexEvolutionPage
	jr .waitForButtonPress
.drawMachinesPage
	farcall DrawPokedexMachinesPage
.waitForButtonPress
	call JoypadLowSensitivity
	ldh a, [hJoy5]
	and PAD_A | PAD_B | PAD_SELECT | PAD_START | PAD_UP | PAD_DOWN | PAD_LEFT | PAD_RIGHT
	jr z, .waitForButtonPress
	ld b, a
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STANDALONE
	jr nz, .interactiveInput
	; Registration must not browse or change the species being registered.
	ld a, b
	and PAD_A | PAD_B
	jp nz, .exitDataScreen
	jr .waitForButtonPress
.interactiveInput
	cp DEX_DETAIL_MOVES
	jr z, .scrollableInput
	cp DEX_DETAIL_EVOS
	jr z, .scrollableInput
	cp DEX_DETAIL_MACHINES
.scrollableInput
	ld a, b
	jr z, .movesInput

	bit B_PAD_SELECT, a
	jp nz, .toggleShinyPreview
	bit B_PAD_UP, a
	jp nz, .previousPokedexEntry
	bit B_PAD_DOWN, a
	jp nz, .nextPokedexEntry
	bit B_PAD_START, a
	jr nz, .waitForButtonPress
	and PAD_LEFT | PAD_RIGHT
	jp nz, .switchDetailPage
	jp .exitDataScreen

.movesInput
	bit B_PAD_B, a
	jp nz, .exitDataScreen
	bit B_PAD_A, a
	jp nz, .openSelectedMove
	bit B_PAD_SELECT, a
	jp nz, .previousPokedexEntry
	bit B_PAD_START, a
	jp nz, .nextPokedexEntry
	bit B_PAD_UP, a
	jp nz, .moveSelectionUp
	bit B_PAD_DOWN, a
	jp nz, .moveSelectionDown
	jp .switchDetailPage

.openSelectedMove
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_EVOS
	jp z, .exitDataScreen
	ld a, [wPokedexVisibleMoves]
	and a
	jp z, .waitForButtonPress
	farcall ShowPokedexSelectedMove
	jp .redrawScrollablePage

.moveSelectionUp
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_EVOS
	jr z, .scrollMovesUp
	ld hl, wPokedexMoveCursor
	ld a, [hl]
	and a
	jr z, .scrollMovesUp
	dec [hl]
	jr .redrawScrollablePage
.moveSelectionDown
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_EVOS
	jr z, .scrollMovesDown
	ld a, [wPokedexVisibleMoves]
	and a
	jp z, .waitForButtonPress
	dec a
	ld hl, wPokedexMoveCursor
	cp [hl]
	jr z, .scrollMovesDown
	jp c, .waitForButtonPress
	inc [hl]
	jr .redrawScrollablePage

.scrollMovesUp
	ld a, [wPokedexLearnsetOffset]
	and a
	jp z, .waitForButtonPress
	dec a
	jr .setMovesOffset
.scrollMovesDown
	ld a, [wPokedexLearnsetHasMore]
	and a
	jp z, .waitForButtonPress
	ld a, [wPokedexLearnsetOffset]
	inc a
.setMovesOffset
	ld [wPokedexLearnsetOffset], a
.redrawScrollablePage
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_EVOS
	jp z, .drawEvosPage
	cp DEX_DETAIL_MACHINES
	jp z, .drawMachinesPage
	jp .drawMovesPage

.switchDetailPage
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STANDALONE
	jp z, .waitForButtonPress
	; A held direction must not flip pages repeatedly during redraw.
	ldh a, [hJoyPressed]
	and PAD_LEFT | PAD_RIGHT
	jp z, .waitForButtonPress
.applyPageDirection
	; A = newly pressed or latched direction.
	bit B_PAD_LEFT, a
	ld a, [wPokedexDetailPage]
	jr nz, .previousPage
	inc a
	cp DEX_DETAIL_COUNT
	jr c, .setPage
	xor a
	jr .setPage
.previousPage
	and a
	jr nz, .decrementPage
	ld a, DEX_DETAIL_COUNT
.decrementPage
	dec a
.setPage
	ld [wPokedexDetailPage], a
	xor a
	ld [wPokedexLearnsetOffset], a
	ld [wPokedexMoveCursor], a
	jp .reloadDetailPage

.toggleShinyPreview
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_STATS
	jp z, .waitForButtonPress
	call TogglePokedexShinyPreview
	ld a, [wPokedexDetailPage]
	cp DEX_DETAIL_INFO
	jp nz, .waitForButtonPress
	; The portrait palette command resets the static map; restore accents.
	farcall ApplyDexInfoPaletteMap
	jp .waitForButtonPress

.exitDataScreen
	pop af
	ldh [hTileAnimations], a
	ld a, [wPokedexNum]
	push af
	call GBPalWhiteOut
	call ClearScreen
	call RunDefaultPaletteCommand
	call LoadTextBoxTilePatterns
	call GBPalNormal
	ld hl, wStatusFlags2
	res BIT_NO_AUDIO_FADE_OUT, [hl]
	ld a, $77
	ldh [rAUDVOL], a
	pop af
	ld [wPokedexNum], a
	ret

.previousPokedexEntry
	; Save current internal Pokemon index.
	ld a, [wPokedexNum]
	push af

	; Convert the internal index to Pokedex number.
	call IndexToPokedex

.searchPrevious
	ld a, [wPokedexNum]
	dec a
	jr z, .noEntryChange

	ld [wPokedexNum], a
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	jr z, .searchPrevious

	jp .changePokedexEntry

.nextPokedexEntry
	; Save current internal Pokemon index.
	ld a, [wPokedexNum]
	push af

	; Convert the internal index to Pokedex number.
	call IndexToPokedex

.searchNext
	ld a, [wPokedexNum]
	ld b, a
	ld a, [wDexMaxSeenMon]
	cp b
	jr z, .noEntryChange
	jr c, .noEntryChange

	ld a, b
	inc a
	ld [wPokedexNum], a

	ld hl, wPokedexSeen
	call IsPokemonBitSet
	jr z, .searchNext

.changePokedexEntry
	; Convert the selected Pokedex number back
	; into the Pokemon's internal species index.
	call PokedexToIndex

	; Discard the previous internal species index.
	pop af
	xor a
	ld [wPokedexLearnsetOffset], a
	ld [wPokedexMoveCursor], a

	; Restore tile animation state before reopening.
.reloadDetailPage
	pop af
	ldh [hTileAnimations], a

	; Display the newly selected Pokemon.
	jp ShowPokedexDataInternal

.noEntryChange
	; Restore the original internal species index.
	pop af
	ld [wPokedexNum], a
	jp .waitForButtonPress

PokedexInfoPageTitle:
	db "INFO 1/5@"

PokedexInfoClassLabel: db "CLASS@"
PokedexInfoSeen: db "SEEN@"
PokedexInfoCaught: db "CAUGHT@"
PokedexInfoMeasurements:
	db "HT  ?′??″<LF>WT   ???lb@"

HeightWeightText:
	db   "HT  ?′??″"
	next "WT   ???lb@"

PokedexDataDividerLine:
	db DEX_FRAME_DIV_LEFT
	REPT SCREEN_WIDTH - 2
		db DEX_FRAME_DIVIDER
	ENDR
	db DEX_FRAME_DIV_RIGHT
PokedexDataDividerLineEnd:
	ASSERT PokedexDataDividerLineEnd - PokedexDataDividerLine == SCREEN_WIDTH

INCLUDE "data/pokemon/dex_entries.asm"

PokedexToIndex:
    push bc
    push hl

    ld a, [wPokedexNum]
    and a
    jr z, .done
    cp NUM_POKEMON + 1
    jr c, .valid
    xor a
    jr .done
.valid
    dec a
    ld c, a
    ld b, 0

    ld hl, PokedexReverseOrder
    add hl, bc

    ld a, [hl]
.done
    ld [wPokedexNum], a

    pop hl
    pop bc
    ret

IndexToPokedex:
	push bc
	push hl
	ld a, [wPokedexNum]
	and a
	jr z, .playerback
	cp NUM_POKEMON_INDEXES + 1
	jr c, .valid
	xor a
	jr .playerback
.valid
	dec a
	ld hl, PokedexOrder
	ld b, 0
	ld c, a
	add hl, bc
	ld a, [hl]
.playerback
	ld [wPokedexNum], a
	pop hl
	pop bc
	ret

INCLUDE "data/pokemon/dex_order.asm"
INCLUDE "data/pokemon/dex_reverse.asm"
