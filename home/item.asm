; uses an item
; UseItem is used with dummy items to perform certain other functions as well
; INPUT:
; [wCurItem] = item ID
; OUTPUT:
; [wActionResultOrTookBattleTurn] = success
; 00: unsuccessful
; 01: successful
; 02: not able to be used right now, no extra menu displayed (only certain items use this)
UseItem::
	farjp UseItem_

; confirms the item toss and then tosses the item
; INPUT:
; hl = address of inventory (either wNumBagItems or wNumBoxItems)
; [wCurItem] = item ID
; [wWhichPokemon] = index of item within inventory
; [wItemQuantity] = quantity to toss
; OUTPUT:
; clears carry flag if the item is tossed, sets carry flag if not
TossItem::
	mbc5_push_bank
	ASSERT BANK(TossItem_) < $100, "Legacy item routine needs a low bank"
	ld a, BANK(TossItem_)
	call SetRomBank
	call TossItem_
	; The caller needs the callee's carry flag. DE is already scratch
	; in the original ABI, so use it to hold the returned AF briefly.
	push af
	pop de
	call RestoreStackedROMBank
	push de
	pop af
	pop de ; original low bank and flags, matching the legacy ABI
	ld a, d
	inc sp
	inc sp ; discard saved high AF without changing flags
	ret

; checks if an item is a key item
; INPUT:
; [wCurItem] = item ID
; OUTPUT:
; [wIsKeyItem] = result
; 00: item is not key item
; 01: item is key item
IsKeyItem::
	push hl
	push de
	push bc
	farcall IsKeyItem_
	pop bc
	pop de
	pop hl
	ret
