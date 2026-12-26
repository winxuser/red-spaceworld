FarCopyData2::
; Identical to FarCopyData, but uses hROMBankTemp
; as temp space instead of wBuffer.
	ldh [hROMBankTemp], a
	mbc5_push_bank
	ldh a, [hROMBankTemp]
	call SetRomBank
FarCopyDataRestore::
	rst _CopyData
	mbc5_pop_bank
	ret

FarCopyData3::
; Copy bc bytes from a:de to hl, preserving both pointers.
	push hl
	push de
	push hl
	ld h, d
	ld l, e
	pop de
	call FarCopyData2
	pop de
	pop hl
	ret

FarCopyDataDouble::
; Legacy low-bank entry. Save original flags before clearing the high bit.
	ldh [hROMBankTemp], a
	mbc5_push_bank
	and a
	jr FarCopyDataDoubleSelectBank

FarCopyDataDouble9::
; Carry = bank bit 8, A = bank low, HL = source, DE = destination.
; Expand BC nonzero bytes of 1bpp to 2bpp with the LCD off.
	ldh [hROMBankTemp], a
	mbc5_push_bank
FarCopyDataDoubleSelectBank:
	ldh a, [hROMBankTemp]
	push bc
	ld b, 0
	rl b
	call SetRomBank9
	pop bc
.loop
	ld a, [hli]
	ld [de], a
	inc de
	ld [de], a
	inc de
	dec bc
	ld a, c
	or b
	jr nz, .loop
	mbc5_pop_bank
	ret

CopyVideoData::
; Wait for the next VBlank, then copy c 2bpp
; tiles from b:de to hl, 8 tiles at a time.
; This takes c/8 frames.

	ldh a, [hAutoBGTransferEnabled]
	push af
	xor a ; disable auto-transfer while copying
	ldh [hAutoBGTransferEnabled], a

	mbc5_push_bank
	ldh [hROMBankTemp], a ; keep the legacy scratch value

	ld a, b
	call SetRomBank

; Both entry points have saved auto-transfer state and the caller bank.
CopyVideoDataBankReady::
	ld a, e
	ldh [hVBlankCopySource], a
	ld a, d
	ldh [hVBlankCopySource + 1], a

	ld a, l
	ldh [hVBlankCopyDest], a
	ld a, h
	ldh [hVBlankCopyDest + 1], a

.loop
	ld a, c
	cp 8
	jr nc, .keepgoing

.done
	ldh [hVBlankCopySize], a
.finish
	call DelayFrame
	mbc5_pop_bank
	pop af
	ldh [hAutoBGTransferEnabled], a
	ret

.keepgoing
	ld a, 8
	ldh [hVBlankCopySize], a
	call DelayFrame
	ld a, c
	sub 8
	ld c, a
	jr .loop

CopyVideoDataDouble::
; Legacy low-bank entry. Preserve the original auto-transfer flags.
	ldh a, [hAutoBGTransferEnabled]
	push af
	xor a
	jr CopyVideoDataDoubleSelectBank

CopyVideoDataDouble9::
; Carry = bank bit 8; B = bank low; C = 1bpp tiles.
; DE = source, HL = destination. Transfer eight tiles per VBlank.
	ldh a, [hAutoBGTransferEnabled]
	push af
	ld a, 0 ; preserve incoming carry
CopyVideoDataDoubleSelectBank:
	ldh [hAutoBGTransferEnabled], a
	mbc5_push_bank
	ldh [hROMBankTemp], a
	ld a, b
	ld b, 0
	rl b
	call SetRomBank9
	ld b, a

	ld a, e
	ldh [hVBlankCopyDoubleSource], a
	ld a, d
	ldh [hVBlankCopyDoubleSource + 1], a

	ld a, l
	ldh [hVBlankCopyDoubleDest], a
	ld a, h
	ldh [hVBlankCopyDoubleDest + 1], a

.loop
	ld a, c
	cp 8
	jr nc, .keepgoing

.done
	ldh [hVBlankCopyDoubleSize], a
	jp CopyVideoDataBankReady.finish

.keepgoing
	ld a, 8
	ldh [hVBlankCopyDoubleSize], a
	call DelayFrame
	ld a, c
	sub 8
	ld c, a
	jr .loop

ClearScreenArea::
; Clear tilemap area cxb at hl.
	ld a, ' '
	ld de, SCREEN_WIDTH
.loopRows
	push hl
	push bc
.loopTiles
	ld [hli], a
	dec c
	jr nz, .loopTiles
	pop bc
	pop hl
	add hl, de
	dec b
	jr nz, .loopRows
	ret

CopyScreenTileBufferToVRAM::
; Copy wTileMap to the BG Map starting at b * $100.
; This is done in thirds of 6 rows, so it takes 3 frames.

	ld c, SCREEN_HEIGHT / 3

	lb hl, 0, 0
	decoord 0, 6 * 0
	call .setup
	call DelayFrame

	lb hl, SCREEN_HEIGHT / 3, 0
	decoord 0, 6 * 1
	call .setup
	call DelayFrame

	lb hl, 2 * SCREEN_HEIGHT / 3, 0
	decoord 0, 6 * 2
	call .setup
	jp DelayFrame

.setup
	ld a, d
	ldh [hVBlankCopyBGSource+1], a
	call GetRowColAddressBgMap
	ld a, l
	ldh [hVBlankCopyBGDest], a
	ld a, h
	ldh [hVBlankCopyBGDest+1], a
	ld a, c
	ldh [hVBlankCopyBGNumRows], a
	ld a, e
	ldh [hVBlankCopyBGSource], a
	ret

ClearScreen::
; Clear wTileMap, then wait
; for the bg map to update.
	ld bc, SCREEN_AREA
	inc b
	hlcoord 0, 0
	ld a, ' '
.loop
	ld [hli], a
	dec c
	jr nz, .loop
	dec b
	jr nz, .loop
	jp Delay3

; Copy ROM data into WRAM bank 4.
;
; INPUT:
;   a = source ROM bank
;   hl = source ROM address
;   de = destination WRAM4 address
;   bc = number of bytes (nonzero)
;
; Requires WRAM bank 1 on entry.
; Restores ROM bank and interrupt enable mask.
; Clobbers AF, BC, DE and HL.

CopyROMToAttributeRAM::
    push af
    ldh a, [hLoadedROMBank]
    push af

    ldh a, [rIE]
    push af

    ; Disable interrupts before changing WRAM.
    xor a
    ldh [rIE], a

    ; Retrieve source ROM bank from the stack.
    ld hl, sp + 5
    ld a, [hl]

    ; Source pointer must be preserved separately.
