; Far calls to another bank

; There is no difference between `farcall` and `callfar`, except the arbitrary
; order in which they set `b` and `hl` before calling `FarCall`.
; We use the more natural name "farcall" for the more common order.
; The same goes for `farjp` and `jpfar`.

MACRO farcall
	ASSERT BANK(\1) < $100, "Use a 9-bit bank interface for ROM banks $100-$1ff"
	ld b, BANK(\1)
	ld hl, \1
	rst _Bankswitch
ENDM

MACRO callfar
	ASSERT BANK(\1) < $100, "Use a 9-bit bank interface for ROM banks $100-$1ff"
	ld hl, \1
	ld b, BANK(\1)
	rst _Bankswitch
ENDM

MACRO farjp
	ASSERT BANK(\1) < $100, "Use a 9-bit bank interface for ROM banks $100-$1ff"
	ld b, BANK(\1)
	ld hl, \1
	jp Bankswitch
ENDM

MACRO jpfar
	ASSERT BANK(\1) < $100, "Use a 9-bit bank interface for ROM banks $100-$1ff"
	ld hl, \1
	ld b, BANK(\1)
	jp Bankswitch
ENDM

MACRO homecall
	ASSERT BANK(\1) < $100, "Use a 9-bit bank interface for ROM banks $100-$1ff"
	; Preserve both MBC5 bank bytes across the home-bank call.
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(\1)
	call SetRomBank
	call \1
	pop af
	ld c, a
	pop af
	ld b, a
	ld a, c
	call SetRomBank9
ENDM

MACRO homecall_sf ; preserve callee AF while restoring all nine ROM bank bits
	ASSERT BANK(\1) < $100, "Use a 9-bit bank interface for ROM banks $100-$1ff"
	push de
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(\1)
	call SetRomBank
	call \1
	push af
	pop de ; save callee AF in DE
	pop bc ; saved low bank in B
	pop af ; saved high bank in A
	push hl
	ld h, a
	ld a, b
	ld b, h
	call SetRomBank9
	pop hl
	push de
	pop af ; restore callee A and flags
	pop de ; restore DE
ENDM

; Explicit 9-bit MBC5 far call. Use for new content in banks $100-$1ff.
; The existing 8-bit farcall remains unchanged for legacy content.
MACRO farcall9
	ld bc, BANK(\1)
	ld hl, \1
	call Bankswitch9
ENDM

; Alternate argument order, matching the legacy callfar macro.
MACRO callfar9
	ld hl, \1
	ld bc, BANK(\1)
	call Bankswitch9
ENDM

; Tail-call variants: Bankswitch9 restores the caller bank before returning.
MACRO farjp9
	ld bc, BANK(\1)
	ld hl, \1
	jp Bankswitch9
ENDM

MACRO jpfar9
	ld hl, \1
	ld bc, BANK(\1)
	jp Bankswitch9
ENDM
