; Resolve the picture pointer and its full nine-bit ROM bank.
; HL = offset in wMonHeader; returns DE = record address, BC = bank.
GetMonSpriteSource::
	ld bc, wMonHeader
	add hl, bc
	ld a, [hli]
	ld e, a
	ld d, [hl]

	; Fossils and ghosts have synthetic headers; use their actual banks.
	ld a, [wMonHIndex]
	cp FOSSIL_KABUTOPS
	jr z, .kabutops
	cp FOSSIL_AERODACTYL
	jr z, .aerodactyl
	cp MON_GHOST
	jr z, .ghost

	ld a, l
	cp LOW(wMonHBackSprite + 1)
	jr z, .back
	ld a, [wMonHPicBank]
	ld c, a
	ld a, [wMonHPicBankHighBits]
	and 1
	ld b, a
	ret
.back
	ld a, [wMonHBackPicBank]
	ld c, a
	ld a, [wMonHPicBankHighBits]
	srl a
	and 1
	ld b, a
	ret
.kabutops
	ld bc, BANK(FossilKabutopsPic)
	ret
.aerodactyl
	ld bc, BANK(FossilAerodactylPic)
	ret
.ghost
	ld bc, BANK(GhostPic)
	ret

; Back and front pictures share the same bank/pointer lookup.
; DE = VRAM destination.
LoadCenteredMonFrontSprite::
	push de
	ld hl, wMonHFrontSprite - wMonHeader
	call GetMonSpriteSource
	pop hl
	jp CopyPreparedPicture9

SECTION "LoadMonFrontSprite", ROM0

; Keep the fixed entry point and existing callers.
LoadMonFrontSprite::
	jp LoadCenteredMonFrontSprite

IF !GEN_2_GRAPHICS
; combines the (7*7 tiles, 1bpp) sprite chunks in buffer 0 and 1 into a 2bpp sprite located in buffer 1 through 2
; in the resulting sprite, the rows of the two source sprites are interlaced
; de: output address
InterlaceMergeSpriteBuffers::
	xor a
	ld [rRAMB], a
	push de
	ld hl, sSpriteBuffer2 + (SPRITEBUFFERSIZE - 1) ; destination: end of buffer 2
	ld de, sSpriteBuffer1 + (SPRITEBUFFERSIZE - 1) ; source 2: end of buffer 1
	ld bc, sSpriteBuffer0 + (SPRITEBUFFERSIZE - 1) ; source 1: end of buffer 0
	ld a, SPRITEBUFFERSIZE / 2
	ldh [hSpriteInterlaceCounter], a
.interlaceLoop
	ld a, [de]
	dec de
	ld [hld], a   ; write byte of source 2
	ld a, [bc]
	dec bc
	ld [hld], a   ; write byte of source 1
	ld a, [de]
	dec de
	ld [hld], a   ; write byte of source 2
	ld a, [bc]
	dec bc
	ld [hld], a   ; write byte of source 1
	ldh a, [hSpriteInterlaceCounter]
	dec a
	ldh [hSpriteInterlaceCounter], a
	jr nz, .interlaceLoop
	ld a, [wSpriteFlipped]
	and a
	call nz, SwapClassicPictureNibbles
	pop hl ; hl = output address

; HL = VRAM destination, final 49 tiles in SRAM buffers 1 and 2.
UploadClassicPicture::
	ld de, sSpriteBuffer1
	ld c, PIC_SIZE ; tiles
	ldh a, [hLoadedROMBank]
	ld b, a
	jp CopyVideoData

SwapClassicPictureNibbles::
	ld bc, 2 * SPRITEBUFFERSIZE
	ld hl, sSpriteBuffer1
.swapLoop
	swap [hl]
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .swapLoop
	ret
ENDC
