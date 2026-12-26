; Opt-in boot test. Normal builds never include these sections.
; LCD and the real interrupt handlers are already running when entered.
MBC5Diagnostic:
	ldh a, [hLoadedROMBank]
	push af
	farcall9 MBC5DiagnosticBank100
	pop bc
	jr nc, .fail
	ldh a, [hLoadedROMBank]
	cp b
	jr nz, .fail
	ldh a, [hLoadedROMBankHigh]
	and a
	jr nz, .fail
	ld de, $03e0 ; green: pass
	jr .show
.fail
	ld de, $001f ; red: fail
.show
	; Keep the result renderer in a low test bank to save ROM0 space.
	farjp MBC5DiagnosticShow

; Called through Bankswitch9 because SwitchToMapRomBank changes the
; selected ROMX bank. Return its selected bank and a byte at $4100.
; E = test map ID; returns DE = bank, L = mapped byte.
PUSHS
SECTION "MBC5 Diagnostic Map Helper", ROM0
MBC5DiagnosticMapBank:
	ld a, e
	call SwitchToMapRomBank
	ld e, a
	ldh a, [hLoadedROMBankHigh]
	ld d, a
	ld a, [$4100]
	ld l, a
	ret
POPS

PUSHS
SECTION "MBC5 Diagnostic FF", ROMX[$4000], BANK[$ff]
MBC5DiagnosticBankFF:
	ldh a, [hLoadedROMBank]
	cp $ff
	jr nz, .fail
	ldh a, [hLoadedROMBankHigh]
	and a
	jr nz, .fail
	scf
	ret
.fail
	xor a
	ret

MBC5DiagnosticShow:
	di
	call DisableLCD
	; All BG palette entries get the same color. No font, map or save needed.
	ld a, $80
	ldh [$ff68], a ; BG palette index, auto-increment
	ld c, 32
.palette
	ld a, e
	ldh [$ff69], a
	ld a, d
	ldh [$ff69], a
	dec c
	jr nz, .palette
	ld a, $91 ; LCD on, BG only
	ldh [rLCDC], a
.hold
	jr .hold

; Same ROMX address in each bank, with distinct contents.
	ds $100 - (@ - MBC5DiagnosticBankFF), 0
MBC5DiagnosticDataFF:
	db $5a, $96, $3c, $e1

MBC5DiagnosticLowText:
	text_asm
	ldh a, [hLoadedROMBankHigh]
	and a
	jr nz, .fail
	ldh a, [hLoadedROMBank]
	cp $ff
	jr nz, .fail
	ld hl, wNPCMovementScriptFunctionNum
	inc [hl]
	jr .done
.fail
	ld a, $80
	ld [wNPCMovementScriptFunctionNum], a
.done
	ld hl, .end
	ret
.end
	text_end

SECTION "MBC5 Diagnostic 100", ROMX[$4000], BANK[$100]
MBC5DiagnosticBank100:
	call .checkBank
	ret nc
	; Exercise both nested nine-bit and legacy eight-bit calls.
	farcall9 MBC5DiagnosticBank1FF
	ret nc
	call .checkBank
	ret nc
	farcall MBC5DiagnosticBankFF
	ret nc
	call .checkBank
	ret nc
	call .testData
	ret nc
	call MBC5DiagnosticMapBankTests
	ret nc
	call MBC5DiagnosticScriptTests
	ret nc
	call MBC5DiagnosticIconTests
	ret nc
	call .checkBank
	ret nc
	; Tail-call path must also restore the original ROM0 caller bank.
	farjp9 MBC5DiagnosticBank1FF
.testData
	; Read another upper bank, a lower bank with the same low byte,
	; and the current upper bank. Verify the actual data, not just shadows.
	ld bc, BANK(MBC5DiagnosticData1FF)
	ld hl, MBC5DiagnosticData1FF
	scf
	call FarReadByte9
	jp nc, .fail
	cp $a5
	jp nz, .fail
	ld bc, BANK(MBC5DiagnosticDataFF)
	ld hl, MBC5DiagnosticDataFF
	call FarReadByte9
	cp $5a
	jp nz, .fail
	ld bc, BANK(MBC5DiagnosticData100)
	ld hl, MBC5DiagnosticData100
	call FarReadByte9
	cp $c3
	jp nz, .fail

	; Copy to a four-byte stack buffer; no save or game state is touched.
	push bc
	push bc
	ld hl, sp + 0
	ld d, h
	ld e, l
	ld hl, .upperPointer
	ld bc, 4
	call FarCopyData9
	pop hl
	pop de
	ld a, l
	cp $a5
	jp nz, .fail
	ld a, h
	cp $69
	jp nz, .fail
	ld a, e
	cp $c3
	jp nz, .fail
	ld a, d
	cp $1e
	jp nz, .fail

	; Zero-length copies must not touch the destination.
	ld bc, $5aa5
	push bc
	ld hl, sp + 0
	ld d, h
	ld e, l
	ld hl, .upperPointer
	ld bc, 0
	call FarCopyData9
	pop hl
	ld a, l
	cp $a5
	jp nz, .fail
	ld a, h
	cp $5a
	jp nz, .fail
	scf
	ret
.upperPointer
	mbc5_farptr MBC5DiagnosticData1FF
.checkBank
	ldh a, [hLoadedROMBank]
	and a
	jr nz, .fail
	ldh a, [hLoadedROMBankHigh]
	cp 1
	jr nz, .fail
	scf
	ret
.fail
	xor a
	ret

	ds $100 - (@ - MBC5DiagnosticBank100), 0
MBC5DiagnosticData100:
	db $c3, $81, $42, $7e

MBC5DiagnosticMapBankTests:
	ld a, MAPGROUP_NIHON
	ld [wCurMapGroup], a
	; These unused map IDs point at synthetic data only in the diagnostic.
	ld e, UNUSED_MAP_EE
	farcall9 MBC5DiagnosticMapBank
	ld a, d
	cp 1
	jr nz, .fail
	ld a, e
	cp $ff
	jr nz, .fail
	ld a, l
	cp $a5
	jr nz, .fail

	ld e, UNUSED_MAP_F1
	farcall9 MBC5DiagnosticMapBank
	ld a, d
	cp 1
	jr nz, .fail
	ld a, e
	and a
	jr nz, .fail
	ld a, l
	cp $c3
	jr nz, .fail

	; An unchanged low-bank entry must still return a zero high bit.
	ld e, UNUSED_MAP_F2
	farcall9 MBC5DiagnosticMapBank
	ld a, d
	and a
	jr nz, .fail
	ld a, e
	cp $11
	jr nz, .fail
	scf
	ret
.fail
	xor a
	ret

MBC5DiagnosticScriptTests:
	; Exercise the actual NPC movement table dispatcher.
	ld a, 4
	ld [wNPCMovementScriptPointerTableNum], a
	xor a
	ld [wNPCMovementScriptFunctionNum], a
	ld [wMovementFlags], a
	call RunNPCMovementScript
	xor a
	ld [wNPCMovementScriptPointerTableNum], a
	ld a, [wNPCMovementScriptFunctionNum]
	cp $5a
	jr nz, .fail

	; Test upper text, nested legacy lower text, and the new macro
	; targeting a lower bank. No display or user input is needed.
	xor a
	ld [wNPCMovementScriptFunctionNum], a
	ld hl, .textCommands
	ld bc, wTileMap
	call TextCommandProcessor
	ld a, [wNPCMovementScriptFunctionNum]
	cp 3
	jr nz, .fail
	xor a
	ld [wNPCMovementScriptFunctionNum], a
	scf
	ret
.fail
	xor a
	ret
.textCommands
	text_far9 MBC5DiagnosticUpperText
	text_far9 MBC5DiagnosticLowText
	text_end

; Exercise the actual generated icon table and both animation-frame loads.
; The test-only NO_MON entry resolves to bank $1ff, not its low-bank mirror.
MBC5DiagnosticIconTests:
	ld e, NO_MON
	farcall FindCustomPartyIconGfx
	ld a, d
	cp $ff
	jr nz, .fail
	ld a, e
	cp 3
	jr nz, .fail
	ld bc, MBC5DiagnosticIconUpper
	ld a, h
	cp b
	jr nz, .fail
	ld a, l
	cp c
	jr nz, .fail

	; The loader must also report a missing descriptor at the terminator.
	ld e, $ff
	farcall FindCustomPartyIconGfx
	ld a, e
	and a
	jr nz, .fail

	; Real VBlank transfers of both 4-tile icon frames into slot 0.
	xor a
	ldh [rVBK], a
	ldh [hPartyMonIndex], a
	ld e, NO_MON
	farcall LoadCustomPartyIconGfxIntoSlot

	; Check the actual VRAM bytes with the LCD off, then restore it.
	call DisableLCD
	ld hl, vSprites tile 0
	ld b, 4 tiles
	ld c, $a5
	call .checkFrame
	jr nc, .resumeLCD
	ld hl, vSprites tile ICONOFFSET
	ld b, 4 tiles
	ld c, $3c
	call .checkFrame
.resumeLCD
	push af
	call EnableLCD
	pop af
	ret nc
	jp MBC5DiagnosticAnimationTests

.checkFrame
	ld a, [hli]
	cp c
	jr nz, .fail
	dec b
	jr nz, .checkFrame
	scf
	ret
.fail
	and a
	ret

MBC5DiagnosticAnimationTests:
	; Copy two distinct tiles from bank $1ff through the shared loaders.
	xor a
	ldh [rVBK], a
	farcall MBC5DiagnosticLoadAnimVBlank
	call DisableLCD
	ld hl, vSprites tile $18
	ld c, $a5
	call .checkTile
	jr nc, .resumeLCD
	ld hl, vSprites tile $19
	ld c, $3c
	call .checkTile
	jr nc, .resumeLCD
	farcall MBC5DiagnosticLoadAnimLCDOff
	ld hl, vSprites tile $1a
	ld c, $a5
	call .checkTile
	jr nc, .resumeLCD
	ld hl, vSprites tile $1b
	ld c, $3c
	call .checkTile
.resumeLCD
	push af
	call EnableLCD
	pop af
	ret
.checkTile
	ld b, 1 tiles
.loop
	ld a, [hli]
	cp c
	jr nz, .fail
	dec b
	jr nz, .loop
	scf
	ret
.fail
	and a
	ret

SECTION "MBC5 Diagnostic 1FF", ROMX[$4000], BANK[$1ff]
MBC5DiagnosticBank1FF:
	call .checkBank
	ret nc
	; Wait for two real VBlanks, then exercise the sprite/frame hook.
	ld a, 2
	ldh [hFrameCounter], a
.wait
	halt
	ldh a, [hFrameCounter]
	and a
	jr nz, .wait
	call .checkBank
	ret nc
	call DelayFrame
	jp .checkBank
.checkBank
	ldh a, [hLoadedROMBank]
	cp $ff
	jr nz, .fail
	ldh a, [hLoadedROMBankHigh]
	cp 1
	jr nz, .fail
	scf
	ret
.fail
	xor a
	ret
	ds $100 - (@ - MBC5DiagnosticBank1FF), 0
MBC5DiagnosticData1FF:
	db $a5, $69, $c3, $1e

MBC5DiagnosticNPCMovementTable:
	dw MBC5DiagnosticNPCMovement
MBC5DiagnosticNPCMovement:
	ldh a, [hLoadedROMBankHigh]
	cp 1
	ret nz
	ldh a, [hLoadedROMBank]
	cp $ff
	ret nz
	ld a, $5a
	ld [wNPCMovementScriptFunctionNum], a
	ret

MBC5DiagnosticUpperText:
	text_far MBC5DiagnosticLowText
	text_asm
	ldh a, [hLoadedROMBankHigh]
	cp 1
	jr nz, .fail
	ldh a, [hLoadedROMBank]
	cp $ff
	jr nz, .fail
	ld hl, wNPCMovementScriptFunctionNum
	inc [hl]
	jr .done
.fail
	ld a, $80
	ld [wNPCMovementScriptFunctionNum], a
.done
	ld hl, .end
	ret
.end
	text_end

MBC5DiagnosticIconUpper::
	ds 4 tiles, $a5
	ds 4 tiles, $3c
POPS
