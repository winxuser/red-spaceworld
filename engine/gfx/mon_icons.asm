AnimatePartyMon_ForceSpeed1:
	xor a
	ld [wCurrentMenuItem], a
	ld b, a
	inc a
	jr GetAnimationSpeed

; wPartyMenuHPBarColors contains the party mon's health bar colors
; 0: green
; 1: yellow
; 2: red
AnimatePartyMon::
	ld hl, wPartyMenuHPBarColors
	ld a, [wCurrentMenuItem]
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]

GetAnimationSpeed:
	ld c, a
	ld hl, PartyMonSpeeds
	add hl, bc
	ld a, [wOnSGB]
	xor $1
	add [hl]
	ld c, a
	add a
	ld b, a
	ld a, [wAnimCounter]
	and a
	jr z, .resetSprites
	cp c
	jr z, .animateSprite
.incTimer
	inc a
	cp b
	jr nz, .skipResetTimer
	xor a ; reset timer
.skipResetTimer
	ld [wAnimCounter], a
	jp DelayFrame
.resetSprites
	push bc
	ld hl, wMonPartySpritesSavedOAM
	ld de, wShadowOAM
	ld bc, OBJ_SIZE * 4 * PARTY_LENGTH
	rst _CopyData
	pop bc
	xor a
	jr .incTimer
.animateSprite
	push bc
	ld hl, wShadowOAMSprite00TileID
	ld bc, OBJ_SIZE * 4
	ld a, [wCurrentMenuItem]
	call AddNTimes
        ld c, ICONOFFSET

IF USE_CUSTOM_PARTY_ICONS
	; Dynamic party icons use slot-based tile IDs.
	; Custom icons always use two-frame animation.
	; Original Ball and Helix fallbacks shake vertically.

	ld a, [wPartyMenuAnimMonEnabled]
	and a
	jr z, .originalIconAnimation

	; Preserve animation registers.
	push hl
	push bc

	; Get selected Pokemon species.
	ld a, [wCurrentMenuItem]
	ld hl, wPartySpecies
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]

	; Preserve species for original fallback lookup.
	push af

	; Check whether this Pokemon has custom artwork.
	ld e, a
	farcall FindCustomPartyIconGfx

	; E is nonzero if custom artwork exists (1 low bank, 3 upper).
	ld a, e
	and a
	jr z, .checkFallback

	; Custom artwork: use two-frame animation.
	pop af
	pop bc
	pop hl
	jr .editTileIDS

.checkFallback
	; Restore species and get its original icon.
	pop af
	call GetPartyMonSpriteID

	; Restore animation registers.
	pop bc
	pop hl

	; Original Ball and Helix icons shake.
	cp ICON_BALL << 2
	jr z, .editCoords

	cp ICON_HELIX << 2
	jr z, .editCoords

	; Other fallback icons use two frames.
	jr .editTileIDS

.originalIconAnimation
ENDC
	; Original Gen 1 animation behaviour.
	ld a, [hl]
	cp ICON_BALL << 2
	jr z, .editCoords
	cp ICON_HELIX << 2
	jr nz, .editTileIDS
; ICON_BALL and ICON_HELIX only shake up and down
.editCoords
	dec hl
	dec hl ; dec hl to the OAM y coord
	ld c, $1 ; amount to increase the y coord by
; otherwise, load a second sprite frame
.editTileIDS
	ld b, 4
	ld de, OBJ_SIZE
.loop
	ld a, [hl]
	add c
	ld [hl], a
	add hl, de
	dec b
	jr nz, .loop
	pop bc
	ld a, c
	jr .incTimer

; Party mon animations cycle between 2 frames.
; The members of the PartyMonSpeeds array specify the number of V-blanks
; that each frame lasts for green HP, yellow HP, and red HP in order.
; On the naming screen, the yellow HP speed is always used.
PartyMonSpeeds:
	db 5, 16, 32

LoadMonPartySpriteGfx:
	ld hl, MonPartySpritePointers
	ld a, NUM_MON_PARTY_SPRITE_DESCRIPTORS

LoadAnimSpriteGfx:
; HL = graphics descriptors, A = record count. Transfers during VBlank.
	and a
	ret z
.loop
	push af
	push hl
	read_anim_gfx9
	call CopyVideoData9
	pop hl
	ld bc, ANIM_GFX_DESC_SIZE
	add hl, bc
	pop af
	dec a
	jr nz, .loop
	ret

LoadMonPartySpriteGfxWithLCDDisabled:
	call DisableLCD
	ld hl, MonPartySpritePointers
	ld a, NUM_MON_PARTY_SPRITE_DESCRIPTORS
	call LoadAnimSpriteGfxLCDOff
	jp EnableLCD

LoadAnimSpriteGfxLCDOff:
; Same descriptors, immediate transfer. LCD must already be disabled.
	and a
	ret z
.loop
	push af
	push hl
	ld bc, 4
	add hl, bc
	ld a, [hli]
	ld c, a
	ld b, 0
	REPT 4
		sla c
		rl b
	ENDR
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	push hl
	call FarCopyData9
	pop hl
	ld bc, ANIM_GFX_DESC_SIZE
	add hl, bc
	pop af
	dec a
	jr nz, .loop
	ret

IF DEF(_MBC5_TEST)
MBC5DiagnosticLoadAnimVBlank::
	ld hl, .table
	ld a, 2
	jp LoadAnimSpriteGfx
.table
	anim_gfx9 MBC5DiagnosticIconUpper, 0, 1, vSprites tile $18
	anim_gfx9 MBC5DiagnosticIconUpper, 4, 1, vSprites tile $19

MBC5DiagnosticLoadAnimLCDOff::
	ld hl, .table
	ld a, 2
	jp LoadAnimSpriteGfxLCDOff
.table
	anim_gfx9 MBC5DiagnosticIconUpper, 0, 1, vSprites tile $1a
	anim_gfx9 MBC5DiagnosticIconUpper, 4, 1, vSprites tile $1b
ENDC

INCLUDE "data/icon_pointers.asm"

WriteMonPartySpriteOAMByPartyIndex:
; Write the party icon for the Pokemon at hPartyMonIndex.

	push hl
	push de
	push bc

IF USE_CUSTOM_PARTY_ICONS
	; Dynamic mode:
	; Each party position has its own four-tile icon.

	ldh a, [hPartyMonIndex]

	; Multiply party index by four.
	add a
	add a

	add CUSTOM_PARTY_ICON_BASE_TILE
	ld [wOAMBaseTile], a

	; Draw four independent tiles.
	call WriteDynamicPartySpriteOAM

ELSE
	; Original Gen 1 icon system.
	ldh a, [hPartyMonIndex]
	ld hl, wPartySpecies
	ld e, a
	ld d, 0
	add hl, de

	ld a, [hl]
	call GetPartyMonSpriteID
	ld [wOAMBaseTile], a
	call WriteMonPartySpriteOAM
ENDC
	pop bc
	pop de
	pop hl
	ret

WriteMonPartySpriteOAMBySpecies:
; Write OAM blocks for the party sprite of the species in
; [wMonPartySpriteSpecies].
	xor a
	ldh [hPartyMonIndex], a
	ld a, [wMonPartySpriteSpecies]
	call GetPartyMonSpriteID
	ld [wOAMBaseTile], a
	jr WriteMonPartySpriteOAM

UnusedPartyMonSpriteFunction:
; This function is unused and doesn't appear to do anything useful. It looks
; like it may have been intended to load the tile patterns and OAM data for
; the mon party sprite associated with the species in [wCurPartySpecies].
; However, its calculations are off and it loads garbage data.
	ld a, [wCurPartySpecies]
	call GetPartyMonSpriteID
	push af
	ld hl, vSprites tile $00
	call .LoadTilePatterns
	pop af
	add $54
	ld hl, vSprites tile $04
	call .LoadTilePatterns
	xor a
	ld [wMonPartySpriteSpecies], a
	jr WriteMonPartySpriteOAMBySpecies

.LoadTilePatterns
	; The original index arithmetic is unreliable; never read past the table.
	add a
	ret c
	cp NUM_MON_PARTY_SPRITE_DESCRIPTORS
	ret nc
	push hl
	ld e, a
	ld d, 0
	ld hl, MonPartySpritePointers
	REPT ANIM_GFX_DESC_SIZE
		add hl, de
	ENDR
	read_anim_gfx9
	pop hl
	jp CopyVideoData9

WriteMonPartySpriteOAM:
; Write the OAM blocks for the first animation frame into the OAM buffer and
; make a copy at wMonPartySpritesSavedOAM.
	push af
	ld c, $10
	ld h, HIGH(wShadowOAM)
	ldh a, [hPartyMonIndex]
	swap a
	ld l, a
	add $10
	ld b, a
	pop af

IF USE_CUSTOM_PARTY_ICONS
	cp $28 ; Custom Ponyta
	jr z, .helix
ENDC

	cp ICON_HELIX << 2
	jr z, .helix
	call WriteSymmetricMonPartySpriteOAM
	jr .makeCopy
.helix
	call WriteAsymmetricMonPartySpriteOAM
; Make a copy of the OAM buffer with the first animation frame written so that
; we can flip back to it from the second frame by copying it back.
.makeCopy
	ld hl, wShadowOAM
	ld de, wMonPartySpritesSavedOAM
	ld bc, OBJ_SIZE * 4 * PARTY_LENGTH
	jp CopyData

WriteDynamicPartySpriteOAM::
	; Locate this party member's four OAM entries.
	ld c, $10
	ld h, HIGH(wShadowOAM)

	ldh a, [hPartyMonIndex]
	swap a
	ld l, a

	; Set the sprite's screen position.
	add $10
	ld b, a

	; Draw all four tiles independently.
	call WriteAsymmetricMonPartySpriteOAM

	; Save the first-frame OAM arrangement.
	; The animation routine uses this to restore frame 1.
	ld hl, wShadowOAM
	ld de, wMonPartySpritesSavedOAM
	ld bc, OBJ_SIZE * 4 * PARTY_LENGTH
	jp CopyData

GetPartyMonSpriteID:
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	ld c, a
	dec a
	srl a
	ld hl, MonPartyData
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	bit 0, c ; even or odd?
	jr nz, .skipSwap
	swap a ; use lower nybble if pokedex num is even
.skipSwap
	and $f0
	srl a ; value == ICON constant << 2
	srl a
	ret

GetOriginalPartyIconCategory::
	ld a, e
	call GetPartyMonSpriteID
	; Convert tile ID (ICON_* << 2)
	; back into the original icon category.
	srl a
	srl a
	ld e, a
	ret

INCLUDE "data/pokemon/menu_icons.asm"

DEF INC_FRAME_1 EQUS "0, $20"
DEF INC_FRAME_2 EQUS "$20, $20"

BugIconFrame1:       INCBIN "gfx/icons/bug.2bpp",       INC_FRAME_1
PlantIconFrame1:     INCBIN "gfx/icons/plant.2bpp",     INC_FRAME_1
BugIconFrame2:       INCBIN "gfx/icons/bug.2bpp",       INC_FRAME_2
PlantIconFrame2:     INCBIN "gfx/icons/plant.2bpp",     INC_FRAME_2
SnakeIconFrame1:     INCBIN "gfx/icons/snake.2bpp",     INC_FRAME_1
QuadrupedIconFrame1: INCBIN "gfx/icons/quadruped.2bpp", INC_FRAME_1
SnakeIconFrame2:     INCBIN "gfx/icons/snake.2bpp",     INC_FRAME_2
QuadrupedIconFrame2: INCBIN "gfx/icons/quadruped.2bpp", INC_FRAME_2

TradeBubbleIconGFX:  INCBIN "gfx/trade/bubble.2bpp"
