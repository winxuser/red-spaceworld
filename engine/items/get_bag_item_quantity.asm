GetQuantityOfItemInBag:
; In: b = item ID
; Out: b = total quantity in the PACK (maximum 255)

	call GetPredefRegisters

	push hl
	push de
	push bc

	; Pass the item ID through E because
	; farcall overwrites BC and HL.
	ld e, b
	farcall GetPackItemQuantity8

	pop bc
	ld b, e
	pop de
	pop hl
	ret
