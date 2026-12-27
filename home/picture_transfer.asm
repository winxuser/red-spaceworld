; Direct transfer of one prepared 7x7 picture.
; BC = nine-bit source bank, DE = record (dimensions byte first),
; HL = VRAM destination. No SRAM or scratch buffer is touched.
CopyPreparedPicture9::
	inc de ; skip dimensions
	ld a, [wSpriteFlipped]
	and a
	jr z, .ready
	push hl
	ld hl, 2 * SPRITEBUFFERSIZE
	add hl, de ; mirrored payload follows normal payload
	ld d, h
	ld e, l
	pop hl
.ready
	srl b ; carry = bank bit 8
	ld b, c
	ld c, PIC_SIZE
	jp CopyVideoData9

IF !GEN_2_GRAPHICS
; Classic back sprites still use the original two-plane scaling path.
; BC = source bank; DE = planar record address.
LoadClassicBackPicture9::
	mbc5_push_bank
	ld a, c
	call SetRomBank9
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	xor a
	ld [rRAMB], a
	ld h, d
	ld l, e
	inc hl ; skip dimensions
	ld de, sSpriteBuffer1
	ld bc, 2 * SPRITEBUFFERSIZE
	rst _CopyData
	mbc5_pop_bank
	ld a, [wSpriteFlipped]
	and a
	ret z
	; fall through
ReversePictureNibbles::
	; The old decoder reversed the bits within each nibble. The later
	; InterlaceMergeSpriteBuffers swaps nibbles for the final mirror.
	ld hl, sSpriteBuffer1
	ld de, 2 * SPRITEBUFFERSIZE
.flip
	ld a, [hl]
	ld b, a
	and $55
	add a
	ld c, a
	ld a, b
	and $aa
	srl a
	or c
	ld b, a
	and $33
	add a
	add a
	ld c, a
	ld a, b
	and $cc
	srl a
	srl a
	or c
	ld [hli], a
	dec de
	ld a, d
	or e
	jr nz, .flip
	ret
ENDC
