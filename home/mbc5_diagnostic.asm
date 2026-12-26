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
	jp .checkBank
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
POPS
