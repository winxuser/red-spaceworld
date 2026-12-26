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

; These macros run in ROM0 and preserve the argument registers.
MACRO homecall
	ASSERT BANK(\1) < $100, "Legacy far call requires a bank below $100"
	mbc5_push_bank
	ld a, BANK(\1)
	call SetRomBank
	call \1
	mbc5_pop_bank
ENDM

; Preserve callee flags; BC receives the original low AF word as before.
MACRO homecall_sf
	ASSERT BANK(\1) < $100, "Legacy far call requires a bank below $100"
	mbc5_push_bank
	ld a, BANK(\1)
	call SetRomBank
	call \1
	call RestoreStackedROMBankSF
	inc sp
	inc sp
	inc sp
	inc sp
ENDM

; Full nine-bit target bank. Interrupts remain in their current state.
; The callee must use audited banking paths when placed above $ff.
; Return A = original bank low byte, B = original bank high bit,
; C = saved caller flags, F = callee flags, DE/HL = callee results.
MACRO farcall9
	ASSERT BANK(\1) < $200, "MBC5 bank out of range"
	ld bc, BANK(\1)
	ld hl, \1
	call Bankswitch9
ENDM

MACRO farjp9
	ASSERT BANK(\1) < $200, "MBC5 bank out of range"
	ld bc, BANK(\1)
	ld hl, \1
	jp Bankswitch9
ENDM

; For isolated routines that must run with interrupt sources masked.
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

; Four-byte descriptor for FarCopyData9. Existing eight-bit tables are unchanged.
MACRO mbc5_farptr
	ASSERT BANK(\1) < $200, "MBC5 bank out of range"
	ASSERT \1 >= $4000 && \1 < $8000, "MBC5 far pointer must address ROMX"
	dw BANK(\1), \1
ENDM
