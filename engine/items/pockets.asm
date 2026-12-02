GetItemPocket::
	and a
	jr z, .invalid

	cp HM01
	jr c, .ordinaryItem

	cp HM01 + NUM_TM_HM
	jr nc, .invalid

	ld a, POCKET_TM_HM
	scf
	ret

.ordinaryItem
	cp NUM_ITEMS + 1
	jr nc, .invalid

	push hl
	push bc

	ld c, a
	ld b, 0
	ld hl, ItemPocketTable
	add hl, bc
	ld a, [hl]

	pop bc
	pop hl

	scf
	ret

.invalid
	ld a, $ff
	and a
	ret

INCLUDE "data/items/pockets.asm"
