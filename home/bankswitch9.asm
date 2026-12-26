; Keep this routine in the reserved ROM0 padding slot in home/overworld.asm.
; The slot is fixed at $17 bytes, so subsequent code addresses do not move.

; BC = ROM bank ($000-$1ff), HL = routine address.
; The interrupt wrapper and SetRomBank9 preserve both bank registers.
; Use only audited bank-aware routines from upper banks. The noirq
; alias is retained for callers that mask interrupt sources themselves.
; Preserve both bank bytes and callee result flags.
Bankswitch9::
Bankswitch9NoIRQ::
	ldh a, [hLoadedROMBankHigh]
	push af
	ldh a, [hLoadedROMBank]
	push af
	ld a, c
	call SetRomBank9
	ld bc, .Return
	push bc
	jp hl
.Return
	pop bc ; previous low byte in B, leave callee flags intact
	ld a, b
	pop bc ; previous high bit in B
	jp SetRomBank9

ASSERT @ - Bankswitch9NoIRQ == $15
