; Far calls to another bank

; There is no difference between `farcall` and `callfar`, except the arbitrary
; order in which they set `b` and `hl` before calling `FarCall`.
; We use the more natural name "farcall" for the more common order.
; The same goes for `farjp` and `jpfar`.

MACRO farcall
	ASSERT BANK(\1) < $100, "Legacy far call requires a bank below $100"
	ld b, BANK(\1)
	ld hl, \1
	rst _Bankswitch
ENDM

MACRO callfar
	ASSERT BANK(\1) < $100, "Legacy far call requires a bank below $100"
	ld hl, \1
	ld b, BANK(\1)
	rst _Bankswitch
ENDM

MACRO farjp
	ASSERT BANK(\1) < $100, "Legacy far call requires a bank below $100"
	ld b, BANK(\1)
	ld hl, \1
	jp Bankswitch
ENDM

MACRO jpfar
	ASSERT BANK(\1) < $100, "Legacy far call requires a bank below $100"
	ld hl, \1
	ld b, BANK(\1)
	jp Bankswitch
ENDM

MACRO homecall
	ASSERT BANK(\1) < $100, "Legacy far call requires a bank below $100"
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(\1)
	call SetRomBank
	call \1
	pop af
	call SetRomBank
ENDM

MACRO homecall_sf ; homecall but save flags by popping into bc instead of af
	ASSERT BANK(\1) < $100, "Legacy far call requires a bank below $100"
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(\1)
	call SetRomBank
	call \1
	pop bc
	ld a, b
	call SetRomBank
ENDM

; For short routines that require no interrupts or legacy bank calls.
; Normal interrupt-safe nine-bit far calls will be added separately.
MACRO farcall9_noirq
	ASSERT BANK(\1) < $200, "MBC5 bank out of range"
	; Keep the interrupt-mask handling at the call site to save ROM0.
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
	ld bc, BANK(\1)
	ld hl, \1
	call Bankswitch9NoIRQ
	pop bc ; original interrupt mask; preserve callee flags
	ld a, b
	ldh [rIE], a
	ldh a, [hLoadedROMBank]
	ld b, a
ENDM

; Save both ROM bank bytes. A becomes the low byte; flags and other
; registers are unchanged. Use on a normal stack; nestable.
MACRO mbc5_push_bank
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	push af
ENDM

; Restore both bank bytes and saved flags, preserving BC, DE and HL.
; Use from ROM0 on the same normal stack as mbc5_push_bank.
MACRO mbc5_pop_bank
	call RestoreStackedROMBank
	inc sp
	inc sp
	inc sp
	inc sp
ENDM
