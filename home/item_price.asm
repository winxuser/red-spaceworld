GetItemPrice::
; Stores item's price as BCD at hItemPrice (3 bytes)
; Input: [wCurItem] = item id
	mbc5_push_bank
	ld a, [wListMenuID]
	cp MOVESLISTMENU
	ASSERT BANK(ItemPrices) < $200
	ld bc, BANK(ItemPrices)
	jr nz, .ok
	ld bc, $f ; legacy MOVESLISTMENU bank
.ok
	ld a, c
	call SetRomBank9
	ld hl, wItemPrices
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wCurItem]
	cp HM01
	jr nc, .getTMPrice
	ld bc, $3
.loop
	add hl, bc
	dec a
	jr nz, .loop
	dec hl
	ld a, [hld]
	ldh [hItemPrice + 2], a
	ld a, [hld]
	ldh [hItemPrice + 1], a
	ld a, [hl]
	ldh [hItemPrice], a
	jr .done
.getTMPrice
	ASSERT BANK(GetMachinePrice) < $200
	ld bc, BANK(GetMachinePrice)
	ld a, c
	call SetRomBank9
	call GetMachinePrice
.done
	ld de, hItemPrice
	mbc5_pop_bank
	ret
