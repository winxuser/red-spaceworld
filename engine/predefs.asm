GetPredefPointer::
; Back up the contents of the registers (hl, de, bc).
; Return A = bank low, B = bank bit 8, HL = target address.
; wPredefBank still holds the low byte for legacy name-list users.

	ld a, h
	ld [wPredefHL], a
	ld a, l
	ld [wPredefHL + 1], a

	ld hl, wPredefDE
	ld a, d
	ld [hli], a
	ld a, e
	ld [hli], a

	ASSERT wPredefDE + 2 == wPredefBC
	ld a, b
	ld [hli], a
	ld [hl], c

	ld hl, PredefPointers
	ld de, 0

	ld a, [wPredefID]
	ld e, a
	add a
	add e
	ld e, a
	jr nc, .nocarry
	inc d

.nocarry
	add hl, de
	ld d, h
	ld e, l

	; get bank of predef routine
	ld a, [de]
	ld [wPredefBank], a

	; get pointer
	inc de
	ld a, [de]
	ld l, a
	inc de
	ld a, [de]
	ld h, a

	; Decode bank bit 8 from the high address byte. Preserve the
	; lookup flags and strip the marker before jumping to the target.
	push af
	ld b, 0
	rlca
	rl b
	res 7, h
	pop af
	ld a, [wPredefBank]
	ret

INCLUDE "data/predef_pointers.asm"
