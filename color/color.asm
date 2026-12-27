; Extending bank 1C, same bank as engine/palettes.asm (for "SetPal" functions)
SECTION "bank1C_extension", ROMX

; Set all palettes to black at beginning of battle
SetPal_BattleBlack:
	ld a, $02
	ldh [rWBK], a

	ld d, PAL_BLACK
	ld e, 7
.palLoop ; Set all bg and sprite palettes to SGB Palette $1e
	push de
	farcall LoadSGBPalette
	pop de
	push de
	farcall LoadSGBPalette_Sprite
	pop de
	dec e
	ld a, e
	inc a
	jr nz, .palLoop

	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld [W2_ForceOBPUpdate], a

	xor a
	ldh [rWBK], a
	ret


; This is almost identical to SetPal_Battle, but it's specifically called after the player
; and enemy scroll in, not at other times. The only difference is the timing of when it
; requests a palette update.
SetPal_BattleAfterBlack:
    call SetPal_Battle_Common

    ; During the battle introduction, palette slot 0 is used
    ; by the player's trainer sprite and the text box.
    ; Use the trainer palette instead of the active Pokemon's palette.
    ld a, 2
    ldh [rWBK], a
	call GetPlayerPaletteID
	ld d, a
    ld e, 0
    farcall LoadSGBPalette

    xor a
    ldh [rWBK], a

    ; Wait 3 frames (if LCD is on) to allow tilemap updates to apply.

	; Wait 3 frames (if LCD is on) to allow tilemap updates to apply. Prevents garbage
	; from appearing on player/enemy silhouettes.
	ldh a, [rLCDC]
	and LCDC_ON
	jr z, .doneDelay
	ld c, 3
	rst _DelayFrames
.doneDelay

	; Update palettes (AFTER frame delay, so the tilemap is updated after player/enemy
	; scroll in)
	ld a, 2
	ldh [rWBK], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld [W2_ForceOBPUpdate], a
	ldh [rWBK], a
	ret

; Set proper palettes for pokemon/trainers. Called a lot during battle, like when the
; active pokemon changes.
SetPal_Battle:
	call SetPal_Battle_Common

	; Update palettes (BEFORE frame delay, so lifebars get updated snappily)
	ld a, 2
	ldh [rWBK], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld [W2_ForceOBPUpdate], a
	ldh [rWBK], a

	; Wait 3 frames (if LCD is on) to allow tilemap updates to apply. Prevents garbage
	; from appearing after closing pokemon menu.
	ldh a, [rLCDC]
	and LCDC_ON
	jr z, .doneDelay
	ld c, 3
	rst _DelayFrames
.doneDelay
	ret

SetPal_Battle_Common:
	call LoadPlayerBattlePalette
	call LoadEnemyBattlePalette

	; Select palette WRAM bank for the remaining palettes.
	ld a, 2
	ldh [rWBK], a

	; Player lifebar
	ld a, [wPlayerHPBarColor]
	add PAL_GREENBAR
	ld d, a
	ld e, 2
	farcall LoadSGBPalette

	; Enemy lifebar
	ld a, [wEnemyHPBarColor]
	add PAL_GREENBAR
	ld d, a
	ld e, 3
	farcall LoadSGBPalette

IF GEN_2_GRAPHICS
	; Player exp bar
	ld d, PAL_EXP
ELSE
	; Black palette
	ld d, PAL_BLACK
ENDC
	ld e, 4
	farcall LoadSGBPalette


	; Now set the tilemap

	; Top half; enemy lifebar
	ld hl, W2_TilesetPaletteMap
	ld a, 3
	ld b, 4
	ld c, 11
	call FillBox

IF GEN_2_GRAPHICS
	; Bottom half; player lifebar
	ld hl, W2_TilesetPaletteMap + 7 * 20 + 9
	ld a, 2
	ld b, 4
	ld c, 11
	call FillBox

	; Player exp bar
	ld hl, W2_TilesetPaletteMap + 9 + 11 * 20
	ld a, 4
	ld b, 1
	ld c, 11
	call FillBox
ENDC

IF !GEN_2_GRAPHICS
	; Bottom half; player lifebar
	ld hl, W2_TilesetPaletteMap + 7 * 20 + 9
	ld a, 2
	ld b, 5
	ld c, 11
	call FillBox
ENDC

	; Player pokemon
	ld hl, W2_TilesetPaletteMap + 4 * 20
	ld a, 0
	ld b, 8
	ld c, 9
	call FillBox

	; Enemy pokemon
	ld hl, W2_TilesetPaletteMap + 11
	ld a, 1
	ld b, 7
	ld c, 9
	call FillBox

	; text box
	ld hl, W2_TilesetPaletteMap + 12 * 20
	ld a, 0
	ld b, 6
	ld c, 20
	call FillBox

	xor a
	ld [W2_TileBasedPalettes], a ; Use a direct color map instead of assigning colors to tiles
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	xor a
	ldh [rWBK], a

	ld a, SET_PAL_BATTLE
	ld [wDefaultPaletteCommand], a

	ret

LoadPlayerBattlePalette:
	; Convert the current species to a Pokedex number.
	ld a, [wBattleMonSpecies]
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	and a
	jr z, .trainer

	ld d, a
	ld e, 0

	; Select normal or shiny Pokemon colours.
	ld a, [wBattleMonShiny]
	jr LoadBattleSpeciesPalette

.trainer
	; Preserve the player's gender-specific palette.
	call GetPlayerPaletteID
	ld d, a
	ld e, 0
	jr LoadBattleGenericPalette


LoadEnemyBattlePalette:
	; Convert the current species to a Pokedex number.
	ld a, [wEnemyMonSpecies2]
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	and a
	jr z, .trainer

	ld d, a
	ld e, 1

	; Select normal or shiny Pokemon colours.
	ld a, [wEnemyMonShiny]
	jr LoadBattleSpeciesPalette

.trainer
	; Preserve the existing link battle palette.
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	jr z, .linkTrainer

	; Load the independent trainer class palette.
	ld a, [wTrainerClass]
	ld d, a
	ld e, 1

	ld a, 2
	ldh [rWBK], a

	farcall LoadTrainerPortraitPalette
	jr RestoreBattlePaletteBank

.linkTrainer
	ld d, PAL_HERO
	ld e, 1
	jr LoadBattleGenericPalette

; d = Pokedex number
; e = destination palette slot
; a = shiny flag
LoadBattleSpeciesPalette:
	ld b, a

	ld a, 2
	ldh [rWBK], a

	ld a, b
	and a
	jr z, .normal

	farcall LoadShinyPokemonPalette
	jr RestoreBattlePaletteBank

.normal
	farcall LoadPokemonPalette
	jr RestoreBattlePaletteBank


; d = generic palette ID
; e = destination palette slot
LoadBattleGenericPalette:
	ld a, 2
	ldh [rWBK], a

	farcall LoadSGBPalette

RestoreBattlePaletteBank:
	xor a
	ldh [rWBK], a
	ret

; hl: starting address
; a: pal number
; b: number of rows
; c: number of columns
FillBox:
	push af
	ld a, SCREEN_WIDTH
	sub c
	ld e, a
	ld d, 0
	pop af
	push bc
.loop
	ld [hli], a
	dec c
	jr nz, .loop
	add hl, de
	pop bc
	dec b
	push bc
	jr nz, .loop
	pop bc
	ret

; Load town map
SetPal_TownMap:
	ld a, 2
	ldh [rWBK], a

	ld d, PAL_TOWNMAP
	ld e, 0
	farcall LoadSGBPalette

	ld d, PAL_TOWNMAP2
	ld e, 1
	farcall LoadSGBPalette

	; Tile-based, but never reuse the saved overworld's bank/palette bits.
	ld a, 2
	ld [W2_TileBasedPalettes], a

	ld hl, W2_TilesetPaletteMap
	ld bc, $100
	xor a
	call FillMemory

	; Give tile $65 a different color
	ld hl, W2_TilesetPaletteMap + $65
	ld [hl], 1

	xor a
	ldh [rWBK], a
	ret

; Status screen
SetPal_StatusScreen:
	; Capture the page before mapping palette WRAM bank 2.
	ld a, [wStatusScreenPage]
	push af
	ld a, [wCurPartySpecies]
	cp NUM_POKEMON_INDEXES + 1
	jr c, .pokemon
	ld a, $1 ; not pokemon
.pokemon
	; Convert internal species ID to Pokedex number.
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	ld b, a
	ld a, 2
	ldh [rWBK], a

	push bc

	; Neutral menu text palette, independent of the HP bar color.
IF DEF(_BLUE)
	ld d, PAL_BLUEMON
ELSE
	ld d, PAL_REDMON
ENDC
	ld e, 2
	farcall LoadSGBPalette

	; Load Lifebar palette
	ld a, [wStatusScreenHPBarColor]
	add PAL_GREENBAR
	ld d, a
	ld e, 1
	farcall LoadSGBPalette

IF GEN_2_GRAPHICS
	ld d, PAL_EXP
	ld e, 4
	farcall LoadSGBPalette
ENDC

	; Load Pokemon palette.
	pop af
	ld d, a
	ld e, 0

	; Preserve the normal palette ID.
	push de

	; Check the selected Pokemon's actual DVs.
	ld de, wLoadedMonDVs
	farcall CheckShininess

	; Restore the palette ID without losing carry.
	pop de
	jr nc, .normalPokemonPalette

	; Shiny Pokemon: load Spaceworld shiny colours.
	farcall LoadShinyPokemonPalette
	jr .pokemonPaletteDone

.normalPokemonPalette
	farcall LoadPokemonPalette

.pokemonPaletteDone

	; Set palette map
	xor a
	ld [W2_TileBasedPalettes], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	; Default to the neutral menu palette
	ld hl, W2_TilesetPaletteMap
	ld bc, 18 * 20
	ld d, 2
.fillLoop
	ld [hl], d
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .fillLoop

	; Set upper-left to pokemon's palette
	ld hl, W2_TilesetPaletteMap
	ld de, SCREEN_WIDTH - 7
	ld b, 7
	xor a
.drawRow
	ld c, 7
.palLoop
	ld [hli], a
	dec c
	jr nz, .palLoop
	add hl, de
	dec b
	jr nz, .drawRow

	; Only the profile health bar receives the HP palette.
	pop af
	ld c, a
	and a
	jr nz, .notProfile
	ld hl, W2_TilesetPaletteMap + 9 * SCREEN_WIDTH
	ld b, 9
	ld a, 1
.hpLoop
	ld [hli], a
	dec b
	jr nz, .hpLoop
.notProfile
IF GEN_2_GRAPHICS
	ld a, c
	cp 4
	jr nz, .notTrainer
	; Trainer page experience bar.
	ld hl, W2_TilesetPaletteMap + 9 + 16 * SCREEN_WIDTH
	ld b, 10
	ld a, 4
.expLoop
	ld [hli], a
	dec b
	jr nz, .expLoop
.notTrainer
ENDC

	xor a
	ldh [rWBK], a
	ret

SetPal_Pokedex:
	; Convert the internal species ID to a Pokedex number.
	ld a, [wCurPartySpecies]
	ld [wPokedexNum], a
	predef IndexToPokedex

	; Use the Pokedex number directly as the palette index.
	ld a, [wPokedexNum]
	ld d, a
	ld e, 0

	; Select palette WRAM bank.
	ld a, 2
	ldh [rWBK], a

	; Check the Pokedex preview mode.
	ld a, [wPokedexShinyView]
	and a
	jr z, .normalPokedexPalette

	farcall LoadShinyPokemonPalette
	jr .pokedexPaletteDone

.normalPokedexPalette
	farcall LoadPokemonPalette

.pokedexPaletteDone
IF DEF(_BLUE)
	ld d, PAL_BLUEMON
ELSE
	ld d, PAL_REDMON
ENDC
	ld e, 1
	farcall LoadSGBPalette

	ld bc, 20 * 18
	ld hl, W2_TilesetPaletteMap
	ld d, 1
.palLoop
	ld [hl], d
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .palLoop

	ld hl, W2_TilesetPaletteMap + 21
	ld de, 20 - 8
	ld b, 7
	xor a
.pokeLoop
	ld c, 8
.pokeInnerLoop
	ld [hli], a
	dec c
	jr nz, .pokeInnerLoop
	add hl, de
	dec b
	jr nz, .pokeLoop

	CALL_INDIRECT ClearSpritePaletteMap

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	xor a
	ld [W2_TileBasedPalettes], a

	; Force the new Pokémon background palette to refresh.
	ld a, 1
	ld [W2_ForceBGPUpdate], a

	; Restore WRAM bank 0.
	xor a
	ldh [rWBK], a
	ret

; Slots
SetPal_Slots:
	ld a, 2
	ldh [rWBK], a

	ld d, PAL_SLOTS1
	ld e, 0
	farcall LoadSGBPalette
	ld d, PAL_SLOTS2
	ld e, 1
	farcall LoadSGBPalette
	ld d, PAL_SLOTS3
	ld e, 2
	farcall LoadSGBPalette
	ld d, PAL_SLOTS4
	ld e, 3
	farcall LoadSGBPalette
	ld d, PAL_SLOTS5
	ld e, 4
	farcall LoadSGBPalette

	ld hl, SlotPaletteMap
	ld a, BANK(SlotPaletteMap)
	ld de, W2_TilesetPaletteMap
	ld bc, 20 * 18
	call FarCopyData

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	xor a
	ld [W2_TileBasedPalettes], a

	; Manage sprites

	CALL_INDIRECT LoadAttackSpritePalettes

	xor a
	ld [W2_UseOBP1], a

	ld hl, SlotSpritePaletteMap
	ld a, BANK(SlotSpritePaletteMap)
	ld de, W2_SpritePaletteMap
	ld bc, $18
	call FarCopyData

	xor a
	ldh [rWBK], a
	
	; Wait 3 frames to allow tilemap updates to apply.
	; Prevents garbage from appearing when the slots machine open.
	jp Delay3

; Titlescreen with cycling pokemon
SetPal_TitleScreen:
	; Convert the displayed species to a Pokedex number.
	ld a, [wWhichTrade]
	ld [wPokedexNum], a
	predef IndexToPokedex

	ld a, [wPokedexNum]
	ld d, a
	ld e, 0

	; Load the independent Pokemon palette.
	ld a, 2
	ldh [rWBK], a

	farcall LoadPokemonPalette

	ld d, PAL_LOGO2 ; Title logo
	ld e, 1
	farcall LoadSGBPalette

	ld d, PAL_LOGO1
	ld e, 2
	farcall LoadSGBPalette

	ld d, PAL_BLACK
	ld e, 3
	farcall LoadSGBPalette

IF GEN_2_GRAPHICS
	ld d, PAL_HERO
ELSE
	ld d, PAL_REDMON
ENDC
	ld e, 0
	farcall LoadSGBPalette_Sprite

	; Start drawing the palette map

	; Pokemon logo
	ld hl, W2_TilesetPaletteMap
	ld a, 1
	ld b, 8
.logo2Loop
	ld c, 20
.logo2InnerLoop
	ld [hli], a
	dec c
	jr nz, .logo2InnerLoop
	dec b
	jr nz, .logo2Loop

	; "Red/Blue Version"
	ld bc, 20
	ld a, 2
	call FillMemory

	; Set the text at the bottom to grey
	ld hl, W2_TilesetPaletteMap + 17 * 20
	ld bc, 20
	ld a, 3
	call FillMemory

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	xor a
	ld [W2_TileBasedPalettes], a

	ld a, 1
	ld [W2_ForceBGPUpdate], a ; Palettes must be redrawn

	;ld a, 1
	ldh [rWBK], a

	; This fixes the text at the bottom being the wrong color for a second or so.
	; It's a real hack, but the game's using two vram maps at once, and the color code
	; will only update one of them.
	; I'm not sure why this didn't used to be a problem...
	di
	ld a, 1
	ldh [rVBK], a
.vblankWait
	ldh a, [rLY]
	cp $90
	jr nz, .vblankWait

	ld hl, $9c00 + 9 * 32
	ld bc, 20
	ld a, 3
	call FillMemory

	xor a
	ldh [rVBK], a
	ei

	; Execute custom command 0e after titlescreen to clear colors.
	ld a, SET_PAL_OAK_INTRO
	ld [wDefaultPaletteCommand], a
	ret

; Called during the intro
SetPal_NidorinoIntro:
	ld a, 2
	ldh [rWBK], a

IF GEN_2_GRAPHICS
	ld d, PAL_INTRO_NIDORINO
ELSE
	ld d, PAL_PURPLEMON
ENDC
	ld e, 0
	farcall LoadSGBPalette_Sprite

	ld d, PAL_PURPLEMON
	ld e, 0
	farcall LoadSGBPalette

	ld a, 1
	ld [W2_ForceOBPUpdate], a
	ld [W2_ForceBGPUpdate], a ; Palettes must be redrawn

	xor a
	ldh [rWBK], a
	ret

; used mostly for menus and the Oak intro, pokedex screen
SetPal_Generic:
	ld a, 2
	ldh [rWBK], a

	ld d, PAL_REDBAR ; Red lifebar color (for pokeballs)
	ld e, 0
	push de
	farcall LoadSGBPalette
	pop de
	inc e
	farcall LoadSGBPalette ; Load it into the second slot as well. Prevents a minor glitch.

	ld bc, 20 * 18
	ld hl, W2_TilesetPaletteMap
	xor a
	call FillMemory

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	xor a
	ld [W2_TileBasedPalettes], a

	ld a, 1
	ld [W2_ForceBGPUpdate], a

	;xor a
	ldh [rWBK], a
	ret

; Loading a map. Called when first loading, and when transitioning between maps.
SetPal_Overworld:
	ld a, 2
	ldh [rWBK], a
	dec a ; ld a, 1
	ld [W2_TileBasedPalettes], a

	; Clear sprite palette map, except for exclamation marks above people's heads
	CALL_INDIRECT ClearSpritePaletteMap
	; Make exclamation mark bubble black & white. (Note: it's possible that other
	; sprites may use these tiles for different purposes...)
	ld a, 5
	ld hl, W2_SpritePaletteMap + $f8
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a

	; Pokecenter uses OBP1 when healing pokemons; also cut animation
	ld a, 1
	ld [W2_UseOBP1], a

	CALL_INDIRECT LoadOverworldSpritePalettes

	xor a
	ldh [rWBK], a

	CALL_INDIRECT LoadTilesetPalette

	; Wait 2 frames before updating palettes (if LCD is on)
	ldh a, [rLCDC]
	and LCDC_ON
	jr z, .doneDelay
	ld c, 2
	rst _DelayFrames
.doneDelay:

	ld a, 2
	ldh [rWBK], a

	; Signal to refresh palettes
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld [W2_ForceOBPUpdate], a

	xor a
	ldh [rWBK], a

	ld a, SET_PAL_OVERWORLD
	ld [wDefaultPaletteCommand], a
	ret

; Open pokemon menu
SetPal_PartyMenu:
	ld a, 2
	ldh [rWBK], a

	CALL_INDIRECT LoadOverworldSpritePalettes

	ld d, PAL_GREENBAR ; Filler for palette 0 (technically, green)
	ld e, 0
	farcall LoadSGBPalette
	ld d, PAL_GREENBAR
	ld e, 1
	farcall LoadSGBPalette
	ld d, PAL_YELLOWBAR
	ld e, 2
	farcall LoadSGBPalette
	ld d, PAL_REDBAR
	ld e, 3
	farcall LoadSGBPalette
	; Gender and shiny indicator palettes.
	ld d, PAL_GENDER_MALE
	ld e, 4
	farcall LoadSGBPalette

	ld d, PAL_GENDER_FEMALE
	ld e, 5
	farcall LoadSGBPalette

	ld d, PAL_SHINY_SYMBOL
	ld e, 6
	farcall LoadSGBPalette

	ld b, 9 ; there are only 6 pokemon but iterate 9 times to fill the whole screen
	ld hl, wPartyMenuHPBarColors
	ld de, W2_TilesetPaletteMap
.loop
	ld a, [hli]
	and 3
	inc a

	ld c, 40
.loop2
	ld [de], a
	inc de
	dec c
	jr nz, .loop2

	dec b
	jr nz, .loop

	call SetPartyIndicatorPalettes

	CALL_INDIRECT ClearSpritePaletteMap

IF USE_CUSTOM_PARTY_ICONS
	; Return to WRAM bank 1 before reading party data.
	xor a
	ldh [rWBK], a

	call LoadPartyIconPalettes

	; Resume the original palette handler in bank 2.
	ld a, 2
	ldh [rWBK], a
ENDC

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	xor a
	ld [W2_TileBasedPalettes], a
	ldh [rWBK], a
	ret

; Refresh party menu gender and shiny indicator palettes.
; Ordinary text and borders retain their HP row palette.
; Enters and returns in WRAM bank 1.
RefreshPartyIndicatorPalettes::
	push bc
	push de
	push hl

	ld a, 2
	ldh [rWBK], a

	call SetPartyIndicatorPalettes

	xor a
	ldh [rWBK], a

	pop hl
	pop de
	pop bc
	ret

; Enters and returns in WRAM bank 2.
SetPartyIndicatorPalettes:
	hlcoord 16, 0
	ld b, PARTY_LENGTH

.loop
	push bc

	; Restore the ordinary palette at the gender position.
	push hl
	ld bc, W2_TilesetPaletteMap - wTileMap
	add hl, bc
	dec hl
	ld a, [hli]
	ld [hl], a
	pop hl

	; Check the actual displayed character.
	ld a, [hl]
	cp '♂'
	jr z, .male
	cp '♀'
	jr z, .female
	jr .checkShiny

.male
	ld a, 4
	jr .setGender

.female
	ld a, 5

.setGender
	call .setTilePalette

.checkShiny
	ld bc, SCREEN_WIDTH - 13
	add hl, bc

	; Restore the ordinary palette at the shiny position.
	push hl
	ld bc, W2_TilesetPaletteMap - wTileMap
	add hl, bc
	inc hl
	ld a, [hld]
	ld [hl], a
	pop hl

	; Only colour the tile if it contains the shiny symbol.
	ld a, [hl]
	cp '[SHINY]'
	jr nz, .nextMon

	ld a, 6
	call .setTilePalette

.nextMon
	ld bc, SCREEN_WIDTH + 13
	add hl, bc

	pop bc
	dec b
	jr nz, .loop

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ret

.setTilePalette
	push hl
	ld bc, W2_TilesetPaletteMap - wTileMap
	add hl, bc
	ld [hl], a
	pop hl
	ret

IF USE_CUSTOM_PARTY_ICONS


; Load individual normal or shiny palettes for party icons.
; Enters and returns in WRAM bank 1.
LoadPartyIconPalettes:
	ld c, 0

.loop
	; Stop after the last party Pokemon.
	ld a, [wPartyCount]
	cp c
	jr z, .done

	push bc

	; Get the Pokemon's internal species ID.
	ld hl, wPartySpecies
	ld b, 0
	add hl, bc
	ld a, [hl]

	; Convert species ID to Pokedex number.
	ld [wPokedexNum], a
	predef IndexToPokedex

	; Preserve the Pokedex number.
	ld a, [wPokedexNum]
	push af

	; Locate this party Pokemon's DVs.
	pop af
	pop bc
	push bc
	push af

	ld a, c
	ld hl, wPartyMon1DVs
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes

	ld d, h
	ld e, l
	farcall CheckShininess

	; Restore the Pokedex number and party index.
	; POP instructions do not modify carry unless popping AF.
	jr c, .shiny

.normal
	pop af
	ld d, a
	pop bc
	push bc
	ld e, c

	ld a, 2
	ldh [rWBK], a
	farcall LoadPokemonSpritePalette
	jr .paletteLoaded

.shiny
	pop af
	ld d, a
	pop bc
	push bc
	ld e, c

	ld a, 2
	ldh [rWBK], a
	farcall LoadShinyPokemonSpritePalette

.paletteLoaded
	xor a
	ldh [rWBK], a
	pop bc

	; Preserve the current party index in B.
	ld b, c

	; Assign both icon animation frames to this palette.
	ld a, 2
	ldh [rWBK], a

	ld a, b
	add a
	add a
	add CUSTOM_PARTY_ICON_BASE_TILE

	ld hl, W2_SpritePaletteMap
	add l
	ld l, a

	ld a, b

	; First animation frame.
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a

	; Second animation frame.
	ld a, l
	add ICONOFFSET - 3
	ld l, a
	ld a, b

	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a

	xor a
	ldh [rWBK], a

	inc c
	jp .loop

.done
	ld a, 2
	ldh [rWBK], a

	; All party icon palettes use OBP0.
	xor a
	ld [W2_UseOBP1], a

	; Force the hardware sprite palettes to refresh.
	inc a
	ld [W2_ForceOBPUpdate], a

	xor a
	ldh [rWBK], a
	ret

ENDC


; used when a Pokemon is the only thing on the screen
; such as evolution, trading and the Hall of Fame
; Evolution / Hall of Fame
;
; Takes parameter 'c' from 0-2.
; 0: calculate palette based on loaded pokemon
; 1: make palettes black
; 2: previously used during trades, now unused.
SetPal_PokemonWholeScreen:
	; c = 3 means a Hall of Fame Pokemon.
	ld a, c
	cp 3
	jr z, .hallOfFamePokemon

	; c = 1 means black palette.
	dec a
	ld a, PAL_BLACK
	jr z, .loadPalette

	; c = 2 means generic palette.
	ld a, c
	cp 2
	ld a, PAL_MEWMON
	jr z, .loadPalette

	; Normal whole-screen Pokemon palette.
	call .getPokedexNumber
	and a
	jr z, .playerPalette

	ld d, a
	jr .loadNormalPokemon

.hallOfFamePokemon
	; Get the Pokemon's Pokedex number.
	call .getPokedexNumber
	and a
	jr z, .playerPalette

	ld d, a
	push de

	; Find the current party Pokemon's DVs.
	ld a, [wHoFPartyMonIndex]
	ld hl, wPartyMon1DVs
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes

	; Check whether the Pokemon is shiny.
	ld d, h
	ld e, l
	farcall CheckShininess

	pop de
	jr nc, .loadNormalPokemon

	; Load independent shiny Pokemon palette.
	ld e, 0
	ld a, 2
	ldh [rWBK], a
	farcall LoadShinyPokemonPalette
	jr .remainingPalettes

.loadNormalPokemon
	; Load independent normal Pokemon palette.
	ld e, 0
	ld a, 2
	ldh [rWBK], a
	farcall LoadPokemonPalette
	jr .remainingPalettes

.playerPalette
	call GetPlayerPaletteID

.loadPalette
	; Load a generic or player palette.
	ld d, a
	ld a, 2
	ldh [rWBK], a

	ld e, 0
	farcall LoadSGBPalette

.remainingPalettes
	ld d, PAL_MEWMON
	ld e, 1
	push de
.loop
	farcall LoadSGBPalette
	pop de
	ld a, e
	inc a
	ld e, a
	push de
	cp 8
	jr nz, .loop
	pop de

	ld d, PAL_MEWMON
	ld e, 0
	push de
.loop_sprites
	farcall LoadSGBPalette_Sprite
	pop de
	ld a, e
	inc a
	ld e, a
	push de
	cp 8
	jr nz, .loop_sprites
	pop de

	xor a
	ld [W2_TileBasedPalettes], a
	ld hl, W2_TilesetPaletteMap
	ld bc, 20 * 18
	call FillMemory

	inc a ; ld a, 1
	ld [W2_ForceBGPUpdate], a ; Refresh palettes
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	xor a
	ldh [rWBK], a
	ret

.getPokedexNumber
	ld a, [wWholeScreenPaletteMonSpecies]
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	ret


; Called as the game starts up
SetPal_GameFreakIntro:
	ld a, $02
	ldh [rWBK], a

	; Load "INTRO_GRAY" palette from map_palettes.asm
	ld hl, MapPalettes + INTRO_GRAY * 4
	ld a, BANK(MapPalettes)
	ld de, W2_BgPaletteData
	ld bc, $08
	call FarCopyData

	; Palette 0 used by logo; palettes 4-7 used by sparkles
	ld d, PAL_GAMEFREAK
	ld e, 0
	farcall LoadSGBPalette_Sprite

	ld d, PAL_REDMON
	ld e, 4
	farcall LoadSGBPalette_Sprite

	ld d, PAL_BLUEMON
	ld e, 5
	farcall LoadSGBPalette_Sprite

	ld d, PAL_GAMEFREAK
	ld e, 6
	farcall LoadSGBPalette_Sprite

	ld d, PAL_VIRIDIAN ; PAL_GREENMON
	ld e, 7
	farcall LoadSGBPalette_Sprite

	; Set the star to use palette 6
	ld a, 6
	ld hl, W2_SpritePaletteMap + $a0
	ld [hli], a
	ld [hli], a
	; Set the sparkles underneath the logo to all use different palettes (4-7)
	ld [hl], 10

	; Everything else will use palette 0 by default

	; Use OBP1 just for the shooting star
	ld a, 1
	ld [W2_UseOBP1], a

	xor a
	ldh [rWBK], a
	ret

; Trainer card
SetPal_TrainerCard:
	ld a, 2
	ldh [rWBK], a

	ld d, PAL_MEWMON
	ld e, 0
	farcall LoadSGBPalette
	ld d, PAL_BADGE
	ld e, 1
	farcall LoadSGBPalette
	ld d, PAL_REDMON
	ld e, 2
	farcall LoadSGBPalette
	ld d, PAL_YELLOWMON
	ld e, 3
	farcall LoadSGBPalette

	; Red's palette
	call GetPlayerPaletteID
	ld d, a
	ld e, 4
	farcall LoadSGBPalette

	; Palette for border tiles
IF DEF(_BLUE)
	ld d, PAL_BLUEMON
ELSE ; _RED
	ld d, PAL_REDMON
ENDC
	ld e, 5
	farcall LoadSGBPalette

	; Load palette map
	ld hl, BadgePalettes
	ld a, BANK(BadgePalettes)
	ld de, W2_TilesetPaletteMap
	ld bc, $60
	call FarCopyData
	; Set everything else to be red or blue (depending on game)
	push de
	pop hl
	ld bc, $a0
	ld a, 5
	call FillMemory


	; Wait 2 frames before updating palettes
	ld c, 2
	rst _DelayFrames

	ld a, 1
	ld [W2_ForceBGPUpdate], a ; Signal to update palettes
	ldh [rWBK], a
	ret


; Clear colors after titlescreen
SetPal_OakIntro:
	ld a, 2
	ldh [rWBK], a

	ld bc, 20 * 18
	ld hl, W2_TilesetPaletteMap
	ld d, 0
.palLoop
	ld [hl], d
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .palLoop

	xor a
	ld [W2_TileBasedPalettes], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	xor a
	ldh [rWBK], a
	ret

; Name entry
; Deals with sprites for the pokemon naming screen
SetPal_NameEntry:
	ld a, 2
	ldh [rWBK], a

	CALL_INDIRECT LoadOverworldSpritePalettes

	CALL_INDIRECT ClearSpritePaletteMap

	xor a
	ldh [rWBK], a
	ret


; Code for the pokemon in the titlescreen.
; There's no particular reason it needs to be in this bank.
LoadTitleMonTilesAndPalettes:
	push de
	ld b, SET_PAL_TITLE_SCREEN
	call RunPaletteCommand
	pop de
	farcall TitleScroll ; removed from caller to make space for hook
	ret


; Everything else goes in bank $2C (unused by original game)
SECTION "bank2C", ROMX

INCLUDE "color/init.asm"
INCLUDE "color/refreshmaps.asm"
INCLUDE "color/loadpalettes.asm"

INCLUDE "color/vblank.asm"
INCLUDE "color/tile_animations.asm"
INCLUDE "color/sprites.asm"
INCLUDE "color/ssanne.asm"
INCLUDE "color/boulder.asm"
INCLUDE "color/super_palettes.asm"
INCLUDE "color/gender_preview.asm"

INCLUDE "color/data/badgepalettemap.asm"

INCLUDE "color/dmg.asm"

; Graphics for the shiny Pokemon sparkle animation.
ShinySparkleGFX::
    INCBIN "gfx/battle/shiny_sparkle.2bpp"
ShinySparkleGFXEnd::

; Load four shiny sparkle tiles into sprite VRAM.
LoadShinySparkleGFX::
	ld de, ShinySparkleGFX
	ld hl, vSprites tile $31
	load_vram_bank9 ShinySparkleGFX, 4
	jp CopyVideoData9

; Load a yellow GBC sprite palette for shiny sparkles.
LoadShinySparklePalette::
	ld a, 2
	ldh [rWBK], a

	ld d, PAL_YELLOWMON
	ld e, 4
	farcall LoadSGBPalette_Sprite

	ld a, 1
	ld [W2_ForceOBPUpdate], a

	xor a
	ldh [rWBK], a
	ret

ShinySparkle::
    ; Clear our four sparkle sprites.
	xor a
	ld hl, wShadowOAMSprite36
	ld b, OBJ_SIZE * 4

.clearInitial
	ld [hli], a
	dec b
	jr nz, .clearInitial

	; Sparkle 1 - upper left
	ld hl, wShadowOAMSprite36
	ld a, 76
	ld [hli], a       ; Y
	ld a, 30
	ld [hli], a       ; X
	ld a, $31
	ld [hli], a       ; Tile ID
	ld a, 4
	ld [hl], a        ; Yellow palette

	ld c, 10
	rst _DelayFrames

	; Sparkle 2 - upper right
	ld hl, wShadowOAMSprite37
	ld a, 65
	ld [hli], a
	ld a, 56
	ld [hli], a
	ld a, $32
	ld [hli], a
	ld a, 4
	ld [hl], a

	ld c, 10
	rst _DelayFrames

	; Sparkle 3 - lower left
	ld hl, wShadowOAMSprite38
	ld a, 104
	ld [hli], a
	ld a, 22
	ld [hli], a
	ld a, $33
	ld [hli], a
	ld a, 4
	ld [hl], a

	ld c, 10
	rst _DelayFrames

	; Sparkle 4 - lower right
	ld hl, wShadowOAMSprite39
	ld a, 104
	ld [hli], a
	ld a, 70
	ld [hli], a
	ld a, $34
	ld [hli], a
	ld a, 4
	ld [hl], a

	; Hold the final frame for six frames.
	ld c, 10
	rst _DelayFrames

	; Clear only our four sparkle sprites.
	xor a
	ld hl, wShadowOAMSprite36
	ld b, OBJ_SIZE * 4

.clearFinal
	ld [hli], a
	dec b
	jr nz, .clearFinal

	; Update hardware OAM.
	call DelayFrame
	ret

DarkenShinyBattleScreen::
	; Save current WRAM bank and switch to bank 2.
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc

	; Back up all 8 background palettes (64 bytes).
	ld hl, W2_BgPaletteData
	ld de, W2_ShinyPaletteBackup
	ld bc, $40
	rst _CopyData

	; Darken all 32 RGB555 colours to approximately
	; half their original brightness.
	ld hl, W2_BgPaletteData
	ld b, 32

.darkLoop
	; Each GBC colour consists of two bytes.
	; Clear the lowest bit of each colour component,
	; then divide the 15-bit colour value by 2.

	ld a, [hli]
	and $de
	ld e, a

	ld a, [hl]
	and $7b
	srl a
	ld [hl], a

	dec hl
	rr e
	ld a, e
	ld [hli], a

	inc hl
	dec b
	jr nz, .darkLoop

	; Request a background palette refresh.
	ld a, 1
	ld [W2_ForceBGPUpdate], a

	; Restore original WRAM bank.
	pop bc
	ld a, b
	ldh [rWBK], a
	ret


RestoreShinyBattleScreen::
	; Save current WRAM bank and switch to bank 2.
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc

	; Restore the original 64 palette bytes.
	ld hl, W2_ShinyPaletteBackup
	ld de, W2_BgPaletteData
	ld bc, $40
	rst _CopyData

	; Request a background palette refresh.
	ld a, 1
	ld [W2_ForceBGPUpdate], a

	; Restore original WRAM bank.
	pop bc
	ld a, b
	ldh [rWBK], a
	ret

EnemyShinySparkle::
	; Clear four sparkle sprites.
	xor a
	ld hl, wShadowOAMSprite36
	ld b, OBJ_SIZE * 4

.clearInitial
	ld [hli], a
	dec b
	jr nz, .clearInitial

	; Sparkle 1 - upper left
	ld hl, wShadowOAMSprite36
	ld a, 28              ; Y
	ld [hli], a
	ld a, 100             ; X
	ld [hli], a
	ld a, $31
	ld [hli], a
	ld a, 4
	ld [hl], a

	ld c, 10
	rst _DelayFrames

	; Sparkle 2 - upper right
	ld hl, wShadowOAMSprite37
	ld a, 35              ; Y
	ld [hli], a
	ld a, 145             ; X
	ld [hli], a
	ld a, $32
	ld [hli], a
	ld a, 4
	ld [hl], a

	ld c, 10
	rst _DelayFrames

	; Sparkle 3 - lower left
	ld hl, wShadowOAMSprite38
	ld a, 65              ; Y
	ld [hli], a
	ld a, 95              ; X
	ld [hli], a
	ld a, $33
	ld [hli], a
	ld a, 4
	ld [hl], a

	ld c, 10
	rst _DelayFrames

	; Sparkle 4 - lower right
	ld hl, wShadowOAMSprite39
	ld a, 70              ; Y
	ld [hli], a
	ld a, 150             ; X
	ld [hli], a
	ld a, $34
	ld [hli], a
	ld a, 4
	ld [hl], a

	; Hold final frame.
	ld c, 10
	rst _DelayFrames

	; Clear sparkle sprites.
	xor a
	ld hl, wShadowOAMSprite36
	ld b, OBJ_SIZE * 4

.clearFinal
	ld [hli], a
	dec b
	jr nz, .clearFinal

	call DelayFrame
	ret

INCLUDE "color/pokemon_palettes.asm"

; Copy of sound engine used by dmg-mode to play jingle
SECTION "bank31", ROMX
INCBIN "color/data/bank31.bin", $0000, $c8000 - $c4000

